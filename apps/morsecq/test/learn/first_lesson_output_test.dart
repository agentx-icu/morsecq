import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:morse_io/morse_io.dart';
import 'package:morse_io/testing.dart';
import 'package:morse_session/morse_session.dart';
import 'package:morse_trainer/morse_trainer.dart';
import 'package:morsecq/l10n/generated/s.dart';
import 'package:morsecq/training/training_controller.dart';
import 'package:morsecq/ui/learn/learn_playback.dart';
import 'package:morsecq/ui/learn/onboarding/first_lesson_screen.dart';

final class FailedOutput implements MorseSink {
  bool fail = true;
  bool failDisposalOnce = false;
  @override
  Future<void> prepare() async {}
  @override
  void on() {
    if (fail) throw StateError('Synthetic output route unavailable');
  }

  @override
  void off() {}
  @override
  Future<void> dispose() async {
    if (failDisposalOnce) {
      failDisposalOnce = false;
      throw StateError('Synthetic device release failed');
    }
  }
}

final class FailedOutputFactory implements LearnPlaybackFactory {
  final sink = FailedOutput();
  final clock = FakeClock();
  @override
  Future<LearnPlayback> create(TrainingSettings settings) async =>
      LearnPlayback(
        sink: sink,
        clock: clock,
        flash: null,
        dispose: sink.dispose,
      );
}

Future<void> tap(WidgetTester tester, String key) async {
  final control = find.byKey(ValueKey(key));
  await tester.ensureVisible(control);
  await tester.pumpAndSettle();
  await tester.tap(control);
  await tester.pumpAndSettle();
}

Future<ReceiveSession> _openTrials(
  WidgetTester tester,
  InMemoryTrainerStore store,
  FailedOutputFactory factory,
) async {
  final controller = TrainingController(
    progressStore: store,
    settingsStore: InMemoryTrainingSettingsStore(),
  );
  await controller.load();
  addTearDown(controller.dispose);
  tester.view.physicalSize = const Size(390, 1400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final session = controller.startOnboardingSession();
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: S.localizationsDelegates,
      supportedLocales: S.supportedLocales,
      locale: const Locale('en'),
      home: FirstLessonScreen(
        controller: controller,
        playback: factory,
        trialSession: session,
      ),
    ),
  );
  await tester.pumpAndSettle();
  await tap(tester, 'first-lesson-play');
  await tap(tester, 'first-lesson-heard');
  await tap(tester, 'first-lesson-continue-worked');
  await tap(tester, 'first-lesson-continue-trials');
  return session;
}

void main() {
  testWidgets(
    'first lesson waits for a successful replay before allowing answers',
    (tester) async {
      final store = InMemoryTrainerStore();
      final factory = FailedOutputFactory();
      final session = await _openTrials(tester, store, factory);
      for (var attempt = 0; attempt < 2; attempt++) {
        await tap(tester, 'trial-replay');
        await tap(tester, 'trial-${session.currentDrill.text}');
        expect(session.roundCount, 0);
      }
      expect(await store.load(), isNull);
      factory.sink.fail = false;
      factory.sink.failDisposalOnce = true;
      await tap(tester, 'trial-replay');
      expect(tester.takeException(), isNull);
      for (var i = 0; i < 6; i++) {
        factory.clock.advance(const Duration(seconds: 10));
        await tester.pumpAndSettle();
        await tap(tester, 'trial-${session.currentDrill.text}');
        await tap(tester, 'trial-next');
      }
      final saved = (await store.load())!;
      expect(saved.history, hasLength(1));
      expect(saved.firstLessonDone, isTrue);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'failed slow playback cannot mark a subsequent normal trial as assisted',
    (tester) async {
      final store = InMemoryTrainerStore();
      final factory = FailedOutputFactory();
      final session = await _openTrials(tester, store, factory);
      await tap(tester, 'trial-slow-replay');
      expect(session.roundCount, 0);
      expect(session.assistance, isNot(contains(Assistance.replay)));

      factory.sink.fail = false;
      await tap(tester, 'trial-replay');
      final answer = 'trial-${session.currentDrill.text}';
      await tap(tester, answer);
      expect(
        session.roundCount,
        0,
        reason: 'the active signal is not finished',
      );
      factory.clock.advance(const Duration(seconds: 10));
      await tester.pumpAndSettle();
      await tap(tester, answer);
      expect(session.roundCount, 1);
      expect(session.assistance, isNot(contains(Assistance.replay)));
    },
  );
}
