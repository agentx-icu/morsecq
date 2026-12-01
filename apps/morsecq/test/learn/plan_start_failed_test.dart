import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:morse_session/morse_session.dart';
import 'package:morse_trainer/morse_trainer.dart';
import 'package:morsecq/l10n/generated/s.dart';
import 'package:morsecq/training/training_controller.dart';
import 'package:morsecq/ui/learn/onboarding/first_lesson_screen.dart';
import 'package:morsecq/ui/learn/plan/today_plan_card.dart';
import 'helpers/fake_playback.dart';

final class ProgressWithFailure implements TrainerStore {
  final inner = InMemoryTrainerStore();
  FileSystemException? nextFailure;
  Completer<void>? gate;
  @override
  Future<TrainerProgress?> load() => inner.load();
  @override
  Future<void> clear() => inner.clear();
  @override
  Future<void> save(TrainerProgress progress) async {
    if (nextFailure case final error?) {
      nextFailure = null;
      throw error;
    }
    final blocked = gate;
    if (blocked != null) await blocked.future;
    await inner.save(progress);
  }
}

void main() {
  test('concurrent progress changes retain a newly committed step', () async {
    final store = ProgressWithFailure();
    final controller = TrainingController(
      progressStore: store,
      settingsStore: InMemoryTrainingSettingsStore(),
    );
    await controller.load();
    addTearDown(controller.dispose);
    final step = (await controller.ensureTodayPlan()).steps.first;
    store.gate = Completer<void>();
    final start = controller.startPlanIntroStep(step);
    final changeGoal = controller.setDailyGoal(201);
    expect(
      controller.todayPlan!.stepById(step.id)!.state,
      PlanStepState.pending,
    );
    store.gate!.complete();
    await start;
    await changeGoal;
    final saved = (await store.load())!;
    expect(saved.dailyPlan!.stepById(step.id)!.state, PlanStepState.active);
    expect(saved.dailyGoalChars, 201);
  });

  test('a rejected plan start preserves an earlier unsaved change', () async {
    final store = ProgressWithFailure();
    final controller = TrainingController(
      progressStore: store,
      settingsStore: InMemoryTrainingSettingsStore(),
    );
    await controller.load();
    addTearDown(controller.dispose);
    final step = (await controller.ensureTodayPlan()).steps.first;

    const goalFailure = FileSystemException('failed to save the changed goal');
    store.nextFailure = goalFailure;
    await expectLater(controller.setDailyGoal(201), throwsA(same(goalFailure)));

    const planFailure = FileSystemException('failed to start the plan step');
    store.nextFailure = planFailure;
    await expectLater(
      controller.startPlanIntroStep(step),
      throwsA(same(planFailure)),
    );

    await expectLater(controller.flush(), throwsA(same(goalFailure)));
    expect(controller.dailyGoal, 201);
    expect(
      controller.todayPlan!.stepById(step.id)!.state,
      PlanStepState.pending,
    );
  });

  testWidgets('failed plan launch stays pending, reports error and can retry', (
    tester,
  ) async {
    final store = ProgressWithFailure();
    final c = TrainingController(
      progressStore: store,
      settingsStore: InMemoryTrainingSettingsStore(),
    );
    await c.load();
    final plan = await c.ensureTodayPlan();
    final step = plan.steps.first;
    expect(step.kind, PlanStepKind.intro);
    expect(step.state, PlanStepState.pending);
    addTearDown(c.dispose);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: S.localizationsDelegates,
        supportedLocales: S.supportedLocales,
        locale: const Locale('en'),
        home: Scaffold(
          body: ListenableBuilder(
            listenable: c,
            builder: (context, _) => TodayPlanCard(
              controller: c,
              playback: FakeLearnPlaybackFactory(),
              compact: true,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    store.nextFailure = const FileSystemException('synthetic write failure');
    await tester.tap(find.byKey(const ValueKey('plan-start')));
    await tester.pumpAndSettle();
    final disk = (await store.load())!.dailyPlan!.stepById(step.id)!.state;
    final memory = c.todayPlan!.stepById(step.id)!.state;
    final routeFound = find.byType(FirstLessonScreen).evaluate().isNotEmpty;
    final snackShown = find.byType(SnackBar).evaluate().isNotEmpty;
    expect(disk, PlanStepState.pending);
    expect(memory, PlanStepState.pending);
    expect(routeFound, isFalse);
    expect(snackShown, isTrue);
    // Normal quit flushes training writes. A rejected plan start did not
    // change the durable state and does not have to be retried before quit.
    await c.flush();
    expect(c.todayPlan!.stepById(step.id)!.state, PlanStepState.pending);
    await tester.tap(find.byKey(const ValueKey('plan-start')));
    await tester.pumpAndSettle();
    expect(find.byType(FirstLessonScreen), findsOneWidget);
    expect(
      (await store.load())!.dailyPlan!.stepById(step.id)!.state,
      PlanStepState.active,
    );
  });
}
