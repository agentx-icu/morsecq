import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:morse_session/morse_session.dart';
import 'package:morse_trainer/morse_trainer.dart';
import 'package:morsecq/training/training_controller.dart';
import 'package:morsecq/ui/learn/onboarding/first_lesson_screen.dart';

import 'helpers/fake_playback.dart';
import 'helpers/l10n.dart';

void main() {
  testWidgets('the first lesson record and completion use one write', (
    tester,
  ) async {
    final store = _ProgressStore();
    await _finishFirstLesson(tester, store);

    expect(store.attempts, [true]);
    final saved = (await store.load())!;
    expect(saved.firstLessonDone, isTrue);
    expect(saved.history, hasLength(1));
  });

  testWidgets('retry saves the completed first lesson without a duplicate', (
    tester,
  ) async {
    final store = _ProgressStore()..failNext = true;
    await _finishFirstLesson(tester, store);

    expect(store.attempts, [true]);
    expect(await store.load(), isNull);
    expect(find.text(en.learnProgressSaveFailed), findsOneWidget);
    await tester.tap(find.text(en.actionRetry));
    await tester.pumpAndSettle();

    expect(store.attempts, [true, true]);
    final saved = (await store.load())!;
    expect(saved.firstLessonDone, isTrue);
    expect(saved.history, hasLength(1));
  });
}

Future<void> _finishFirstLesson(WidgetTester tester, TrainerStore store) async {
  final controller = TrainingController(
    progressStore: store,
    settingsStore: InMemoryTrainingSettingsStore(),
  );
  await controller.load();
  addTearDown(controller.dispose);
  tester.view.physicalSize = const Size(390, 1400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final trials = controller.startOnboardingSession();
  final playback = FakeLearnPlaybackFactory();
  await tester.pumpWidget(
    l10nApp(
      home: FirstLessonScreen(
        controller: controller,
        playback: playback,
        trialSession: trials,
      ),
    ),
  );
  await tester.pumpAndSettle();
  await _tap(tester, 'first-lesson-heard');
  await _tap(tester, 'first-lesson-continue-worked');
  await _tap(tester, 'first-lesson-continue-trials');
  for (var i = 0; i < 6; i++) {
    playback.clock.advance(const Duration(seconds: 10));
    await tester.pumpAndSettle();
    await _tap(tester, 'trial-${trials.currentDrill.text}');
    await _tap(tester, 'trial-next');
  }
  expect(find.text(en.firstLessonNextTitle), findsOneWidget);
}

Future<void> _tap(WidgetTester tester, String key) async {
  final control = find.byKey(ValueKey(key));
  await tester.ensureVisible(control);
  await tester.pumpAndSettle();
  await tester.tap(control);
  await tester.pumpAndSettle();
}

final class _ProgressStore implements TrainerStore {
  final _committed = InMemoryTrainerStore();
  final attempts = <bool>[];
  bool failNext = false;

  @override
  Future<TrainerProgress?> load() => _committed.load();

  @override
  Future<void> save(TrainerProgress progress) async {
    attempts.add(progress.firstLessonDone);
    if (failNext) {
      failNext = false;
      throw const FileSystemException('Injected write failure');
    }
    await _committed.save(progress);
  }

  @override
  Future<void> clear() => _committed.clear();
}
