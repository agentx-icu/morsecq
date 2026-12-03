import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:morse_session/morse_session.dart';
import 'package:morse_trainer/morse_trainer.dart';
import 'package:morsecq/training/training_controller.dart';
import 'package:morsecq/ui/learn/onboarding/first_lesson_screen.dart';

import 'helpers/fake_playback.dart';
import 'helpers/l10n.dart';
import 'helpers/test_controller.dart';

class _ControlledStore implements TrainingSettingsStore {
  final saveGate = Completer<void>();
  @override
  Future<TrainingSettings?> load() async => TrainingSettings.defaults;
  @override
  Future<void> save(TrainingSettings settings) => saveGate.future;
  @override
  Future<void> clear() async {}
}

Future<void> _trials(WidgetTester tester) async {
  for (final key in [
    'first-lesson-heard',
    'first-lesson-continue-worked',
    'first-lesson-continue-trials',
  ]) {
    await tester.ensureVisible(find.byKey(ValueKey(key)));
    await tester.tap(find.byKey(ValueKey(key)));
    await tester.pumpAndSettle();
  }
}

void main() {
  testWidgets('a pace save across backgrounding does not restart playback', (
    tester,
  ) async {
    final store = _ControlledStore();
    final playback = FakeLearnPlaybackFactory();
    final controller = TrainingController(
      progressStore: InMemoryTrainerStore(),
      settingsStore: store,
      now: () => kTestNow,
    );
    await controller.load();
    await controller.ensureTodayPlan();
    addTearDown(controller.dispose);
    final session = controller.startOnboardingSession();
    await tester.pumpWidget(
      l10nApp(
        home: FirstLessonScreen(
          controller: controller,
          playback: playback,
          trialSession: session,
        ),
      ),
    );
    await tester.pumpAndSettle();
    await _trials(tester);
    playback.clock.advance(const Duration(seconds: 10));
    await tester.pumpAndSettle();

    final pace = find.byKey(const ValueKey('beginner-pace'));
    await tester.ensureVisible(pace);
    await tester.tap(pace);
    await tester.pumpAndSettle();
    final binding = tester.binding;
    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    await tester.pump();
    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    playback.sink.clear();

    store.saveGate.complete();
    await tester.pumpAndSettle();
    expect(session.timing.farnsworthWpm, 6);
    expect(playback.sink.log.where((transition) => transition.$1), isEmpty);
    final answer = find.byKey(ValueKey('trial-${session.currentDrill.text}'));
    expect(tester.widget<FilledButton>(answer).onPressed, isNull);
  });

  for (final fail in [false, true]) {
    testWidgets(
      'pace save ${fail ? 'failure' : 'delay'} keeps playback and history comparable',
      (tester) async {
        final store = _ControlledStore();
        final c = TrainingController(
          progressStore: InMemoryTrainerStore(),
          settingsStore: store,
          now: () => kTestNow,
        );
        await c.load();
        addTearDown(c.dispose);
        await c.ensureTodayPlan();
        final session = c.startOnboardingSession();
        await tester.pumpWidget(
          l10nApp(
            home: FirstLessonScreen(
              controller: c,
              playback: FakeLearnPlaybackFactory(),
              trialSession: session,
            ),
          ),
        );
        await tester.pumpAndSettle();
        await _trials(tester);
        await tester.ensureVisible(find.byKey(const ValueKey('beginner-pace')));
        await tester.tap(find.byKey(const ValueKey('beginner-pace')));
        await tester.pumpAndSettle();
        final option = tester.widget<FilledButton>(
          find.byKey(const ValueKey('trial-K')),
        );
        expect(
          option.onPressed,
          isNull,
          reason: 'no answers while pace is being committed',
        );
        if (fail) {
          store.saveGate.completeError(StateError('disk'));
        } else {
          store.saveGate.complete();
        }
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(session.timing.farnsworthWpm, fail ? 8 : 6);
        expect(session.timing.farnsworthWpm, c.trainerSettings.farnsworthWpm);
        if (!fail) {
          final next = c.todayPlan!.steps.firstWhere(
            (s) => s.kind == PlanStepKind.recognition,
          );
          final recognition = await c.startPlanReceiveStep(next);
          expect(
            recognition.timing.farnsworthWpm,
            6,
            reason: 'the beginner pace continues into the next plan step',
          );
        }
      },
    );
  }
}
