import 'package:morse_trainer/morse_trainer.dart';
import 'package:morse_core/morse_core.dart';

import 'drill_catalog.dart';
import 'exercise_outcome.dart';
import 'send_session.dart';
import 'training_core.dart';
import 'guided_send.dart';

export 'guided_send.dart';

/// Free send practice targets (re-exported by `training_controller.dart`).
extension SendPracticeStart on TrainingCore {
  /// One short target (a word if the learned set allows, else a group).
  SendSession startSendSession() {
    if (GuidedSending.needed(progress.history)) return startGuidedSendSession();
    return startFreeSendSession();
  }

  /// Resume the next unpassed guide stage, or start at K after completion.
  /// [restart] explicitly revisits K; [stage] lets a guide repeat a failure.
  SendSession startGuidedSendSession({
    GuidedSendStage? stage,
    bool restart = false,
    String? planStepId,
    MorseTiming? timing,
  }) {
    final selected =
        stage ??
        (restart
            ? GuidedSendStage.k
            : GuidedSending.nextStage(progress.history)) ??
        GuidedSendStage.k;
    return SendSession(
      target: selected.target,
      timing: timing ?? trainerSettings.toTiming(),
      now: now,
      lesson: currentLesson,
      drillKind: selected.drillKind,
      planStepId: planStepId,
    );
  }

  /// Explicit free practice, also used after completing the guide.
  SendSession startFreeSendSession() {
    final chars = learnedChars;
    final words = WordDrill.commonWords(
      allowedChars: chars.toSet(),
      wordCount: 1,
    );
    final generator = words.hasCandidates
        ? words
        : RandomGroupsDrill(
            chars: chars,
            groupCount: 1,
            groupSize: TrainingCore.sendTargetChars,
            weights: DrillCatalog(
              course: course,
              progress: progress,
              settings: trainerSettings,
            ).weights(),
          );
    return SendSession(
      target: generator.generate(random).text,
      timing: trainerSettings.toTiming(),
      now: now,
      lesson: currentLesson,
    );
  }

  /// Credits a finished send session to history, streak and the daily goal.
  ///
  /// Sending accuracy is a different skill from copying, so the per-symbol
  /// receive statistics, SRS boxes and confusion matrix are left untouched;
  /// only the history entry (and the streak derived from it) is added.
  Future<SendOutcome> recordSendSession(
    SendSession session, {
    String? detailRef,
  }) async {
    final score = session.scoreForHistory();
    final outcome = await recordExercise(
      score: score,
      id: session.id,
      source: ExerciseSource.send,
      assistance: const <Assistance>{},
      answered: session.hasInput,
      lesson: session.lesson,
      timing: session.nominalTiming,
      active: session.activeElapsed,
      planStepId: session.planStepId,
      detailRef: detailRef,
    );
    return SendOutcome(score: score, saved: outcome.saved);
  }
}
