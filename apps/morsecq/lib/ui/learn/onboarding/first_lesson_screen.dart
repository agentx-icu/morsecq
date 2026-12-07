import 'dart:async';

import 'package:flutter/material.dart';
import 'package:morse_core/morse_core.dart';
import 'package:morse_io/morse_io.dart';
import 'package:morse_session/morse_session.dart';
import 'package:morse_trainer/morse_trainer.dart';

import '../../../diagnostics/local_diagnostics.dart';
import '../../../i18n/l10n_extension.dart';
import '../../../training/training_controller.dart';
import '../../common/app_bar_title.dart';
import '../../responsive.dart';
import '../drill_session_guard.dart';
import '../learn_platform.dart';
import '../learn_playback.dart';
import '../progress_save_snack.dart';
import '../receive/receive_drill_screen.dart';
import '../receive/receive_widgets.dart';
import '../send/send_practice_screen.dart';
import '../signal_activity.dart';
import 'first_lesson_steps.dart';
import 'first_lesson_trial_view.dart';

part 'first_lesson_views.dart';

enum _Step { hear, sounds, worked, trials, next }

enum _TrialPlayback { normal, slow }

/// The guided first lesson (pedagogy review, stage 0): can you hear it,
/// short and long, a worked answer, K-or-M trials, and what to do next.
/// About three minutes, nothing graded, replayable; the trials are a real
/// practice session so the daily plan's intro step completes through it.
class FirstLessonScreen extends StatefulWidget {
  const FirstLessonScreen({
    super.key,
    required this.controller,
    required this.playback,
    this.trialSession,
  });

  final TrainingController controller;
  final LearnPlaybackFactory playback;

  /// The trials session; defaults to `controller.startOnboardingSession()`
  /// (which binds today's pending intro plan step, if any).
  final ReceiveSession? trialSession;

  static const int stepCount = 5;

  /// Effective speed of the beginner pace offered during the trials.
  static const double beginnerEffectiveWpm = 6;

  @override
  State<FirstLessonScreen> createState() => _FirstLessonScreenState();
}

class _FirstLessonScreenState extends State<FirstLessonScreen>
    with WidgetsBindingObserver {
  _Step _step = _Step.hear;
  LearnPlayback? _playback;
  StreamSubscription<PlayerEvent>? _sub;
  int _generation = 0;
  String? _playingId;
  bool _heardNothing = false;
  bool _audioFailed = false;
  _TrialPlayback? _playingTrial;
  bool _trialHeard = false;
  bool _previousTrialPlaybackCompleted = false;
  final Set<String> _revealed = <String>{};
  late final ReceiveSession _trials;
  ReceiveRound? _lastRound;
  int _correct = 0;
  bool _recording = false;
  bool _changingPace = false;
  bool _backgrounded = false;
  int _playbackEpoch = 0;
  ReceiveOutcome? _outcome;

  TrainingController get _c => widget.controller;
  List<String> get _pair => _c.course.charsForLesson(_c.course.firstLesson);

  @override
  void initState() {
    super.initState();
    _trials = widget.trialSession ?? _c.startOnboardingSession();
    final binding = WidgetsBinding.instance;
    final lifecycle = binding.lifecycleState;
    _backgrounded = lifecycle != null && isDrillBackground(lifecycle);
    if (_backgrounded) _trials.pause();
    binding.addObserver(this);
    unawaited(_createPlayback());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (isDrillBackground(state)) {
      if (!_backgrounded) {
        setState(() => _backgrounded = true);
        _playbackEpoch++;
      }
      _playback?.player.stop();
      _trials.pause();
    } else if (state == AppLifecycleState.resumed) {
      if (_backgrounded) setState(() => _backgrounded = false);
      _trials.resume();
    }
  }

  /// Builds (or rebuilds, after a modality change) the playback bundle from
  /// the current settings: the bundle is a settings snapshot.
  Future<void> _createPlayback() async {
    final generation = ++_generation;
    final old = _playback;
    _playback = null;
    unawaited(_sub?.cancel());
    _sub = null;
    if (old != null) {
      old.player.stop();
      await _disposePlayback(old);
    }
    if (!mounted || generation != _generation) return;
    final LearnPlayback created;
    try {
      created = await widget.playback.create(_c.settings);
    } on Object {
      if (mounted && generation == _generation) {
        setState(() => _audioFailed = true);
      }
      return;
    }
    if (!mounted || generation != _generation) {
      await _disposePlayback(created);
      return;
    }
    _sub = created.player.events.listen((event) {
      if ((event is PlayerCompleted || event is PlayerStopped) && mounted) {
        setState(() {
          if (event is PlayerCompleted &&
              !_backgrounded &&
              _playingId != null) {
            _revealed.add(_playingId!);
            final trial = _playingTrial;
            if (trial != null) {
              if (_previousTrialPlaybackCompleted ||
                  trial == _TrialPlayback.slow) {
                _trials.markReplay();
              }
              _trialHeard = true;
              _previousTrialPlaybackCompleted = true;
            }
          }
          if (event is PlayerStopped && event.error != null) {
            _audioFailed = true;
          }
          _playingTrial = null;
          _playingId = null;
        });
      }
    });
    setState(() {
      _playback = created;
      _audioFailed = false;
    });
  }

  Future<void> _disposePlayback(LearnPlayback? playback) async {
    try {
      await playback?.dispose();
    } on Object catch (error, stack) {
      // The device may disappear while its old output is being released.
      // Playback recovery can still prepare a new output or fallback.
      LocalDiagnostics.capture(DiagnosticContext.runtime, error, stack);
    }
  }

  MorseTiming get _timing => _step == _Step.trials || _step == _Step.next
      ? _trials.timing
      : _c.trainerSettings.toTiming();

  void _play(String id, List<MorseElement> elements, {_TrialPlayback? trial}) {
    final p = _playback;
    if (p == null || _backgrounded) return;
    _playbackEpoch++;
    p.player.stop();
    setState(() {
      _playingId = id;
      _playingTrial = trial;
      if (trial != null) _trialHeard = false;
      _audioFailed = false;
    });
    p.player.play(elements);
  }

  void _playText(String text) =>
      _play(text, MorseEncoder.encode(text, _timing));

  void _playElement(MorseElementKind kind) => _play(kind.name, <MorseElement>[
    MorseElement(
      kind,
      kind == MorseElementKind.dah ? _timing.dah : _timing.dit,
    ),
  ]);

  Future<void> _setModality({bool? flash, bool? haptic}) async {
    final next = _c.settings.copyWith(
      flashEnabled: flash,
      hapticEnabled: haptic,
    );
    try {
      await _c.updateSettings(next);
    } on Object {
      // The in-memory setting applies; the save is retried later.
    }
    if (mounted) await _createPlayback();
  }

  Future<void> _setBeginnerPace(bool on) async {
    if (_trials.roundCount > 0 || _changingPace || _backgrounded) return;
    final playbackEpoch = ++_playbackEpoch;
    setState(() {
      _changingPace = true;
      _trialHeard = false;
    });
    _playback?.player.stop();
    final t = _c.trainerSettings;
    final next = on
        ? t.copyWith(farnsworthWpm: FirstLessonScreen.beginnerEffectiveWpm)
        : t.copyWith(farnsworthWpm: TrainerSettings.defaults.farnsworthWpm);
    try {
      await _c.updateSettings(_c.settings.copyWith(trainer: next));
      // Pending work follows the learner's chosen pace; already started
      // steps retain their snapshot. The intro explicitly offers this change.
      await _c.refreshPlan();
    } on Object {
      // updateSettings rolls back failed writes. Use the actual setting,
      // rather than the requested value, for this attempt and its playback.
    }
    _trials.setTimingBeforeAnswer(_c.trainerSettings.toTiming());
    if (mounted) {
      setState(() {
        _changingPace = false;
        _previousTrialPlaybackCompleted = false;
      });
      if (_step == _Step.trials && playbackEpoch == _playbackEpoch) {
        _playTrial();
      }
    }
  }

  bool get _beginnerPace =>
      (_trials.timing.farnsworthWpm ?? _trials.timing.wpm) <=
      FirstLessonScreen.beginnerEffectiveWpm;

  void _goTo(_Step step) {
    final playbackEpoch = ++_playbackEpoch;
    _playback?.player.stop();
    setState(() {
      _step = step;
      _playingId = null;
    });
    if (step == _Step.trials && _lastRound == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted &&
            playbackEpoch == _playbackEpoch &&
            _step == _Step.trials &&
            !_changingPace &&
            _trials.roundCount == 0) {
          _playTrial();
        }
      });
    }
  }

  void _playTrial({bool slow = false}) {
    final text = _trials.currentDrill.text;
    final timing = slow ? MorseTiming(wpm: _timing.wpm * .7) : _timing;
    _play(
      text,
      MorseEncoder.encode(text, timing),
      trial: slow ? _TrialPlayback.slow : _TrialPlayback.normal,
    );
  }

  /// Assistance is recorded only after a replay's output has completed.
  Future<void> _replayTrial({bool slow = false}) async {
    if (_changingPace) return;
    await _playAfterRecovery(() {
      if (_step == _Step.trials && _lastRound == null) _playTrial(slow: slow);
    });
  }

  Future<void> _playAfterRecovery(VoidCallback play) async {
    if (_backgrounded) return;
    final playbackEpoch = ++_playbackEpoch;
    if (_audioFailed || _playback == null) await _createPlayback();
    if (mounted && playbackEpoch == _playbackEpoch) play();
  }

  bool get _canAnswer =>
      _trialHeard && !_audioFailed && !_changingPace && !_backgrounded;

  void _answer(String answer) {
    if (_trials.isFinished || _lastRound != null || !_canAnswer) return;
    _playback?.player.stop();
    final round = _trials.submit(answer);
    setState(() {
      _lastRound = round;
      if (round.score.isPerfect) _correct++;
    });
  }

  Future<void> _nextTrial() async {
    if (_trials.isComplete) {
      await _finishTrials();
      return;
    }
    setState(() {
      _lastRound = null;
      _trialHeard = false;
      _previousTrialPlaybackCompleted = false;
    });
    _playTrial();
  }

  Future<void> _finishTrials() async {
    if (_recording) return;
    setState(() => _recording = true);
    final outcome = await _c.recordReceiveSession(
      _trials,
      completesFirstLesson: true,
    );
    if (!mounted) return;
    setState(() {
      _outcome = outcome;
      _recording = false;
      _step = _Step.next;
    });
    if (!outcome.saved) showProgressSaveFailed(context, _c);
  }

  Future<void> _replaceWith(Widget screen) => Navigator.of(
    context,
  ).pushReplacement(MaterialPageRoute<Object?>(builder: (_) => screen));

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_sub?.cancel());
    unawaited(_disposePlayback(_playback));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final flash = _playback?.flash;
    final step = switch (_step) {
      _Step.hear => _buildHear(s),
      _Step.sounds => _buildSounds(s),
      _Step.worked => _buildWorked(s),
      _Step.trials => _buildTrials(s),
      _Step.next => _buildNext(s),
    };
    final body = SafeArea(
      child: AdaptivePanelBody(
        breakpoint: kLearnTwoColumnMinWidth,
        leading: [step],
        trailing: [_progress(s)],
        showTrailingWhenCompact: false,
      ),
    );
    return DrillLeaveGuard(
      guard: _trials.roundCount > 0 && _outcome == null && !_recording,
      child: Scaffold(
        appBar: AppBar(title: AppBarTitle(s.firstLessonTitle)),
        body: flash == null ? body : FlashOverlay(isOn: flash, child: body),
        bottomNavigationBar: _stepActions(context, s),
      ),
    );
  }

  Widget _progress(S s) {
    final labels = [
      s.firstLessonHearTitle,
      s.firstLessonSoundsTitle,
      s.firstLessonWorkedTitle,
      s.firstLessonTrialsTitle,
      s.firstLessonNextTitle,
    ];
    return Card(
      margin: EdgeInsets.zero,
      child: Column(
        children: [
          for (final (index, label) in labels.indexed)
            Semantics(
              selected: index == _step.index,
              child: ListTile(
                leading: index < _step.index
                    ? const Icon(Icons.check_circle_outline)
                    : Text('${index + 1}'),
                title: Text(label),
                selected: index == _step.index,
              ),
            ),
        ],
      ),
    );
  }

  Widget? _stepActions(BuildContext context, S s) {
    if (_step == _Step.next ||
        (_step == _Step.trials && _trials.roundCount > 0)) {
      return null;
    }

    final previous = _step == _Step.hear
        ? null
        : OutlinedButton.icon(
            key: const ValueKey('first-lesson-previous'),
            onPressed: () => _goTo(_Step.values[_step.index - 1]),
            icon: const Icon(Icons.arrow_back),
            label: Text(MaterialLocalizations.of(context).backButtonTooltip),
          );
    final playedFirstSignal = _revealed.contains(_pair.first);
    final playButton = playedFirstSignal
        ? FilledButton.tonalIcon
        : FilledButton.icon;
    final confirmButton = playedFirstSignal
        ? FilledButton.new
        : OutlinedButton.new;
    final controls = switch (_step) {
      _Step.hear => [
        playButton(
          key: const ValueKey('first-lesson-play'),
          onPressed: _playback == null && !_audioFailed
              ? null
              : () => _playAfterRecovery(() {
                  if (_step == _Step.hear) _playText(_pair.first);
                }),
          icon: Icon(
            _playingId == _pair.first ? Icons.volume_up : Icons.play_arrow,
          ),
          label: Text(
            _heardNothing ? s.firstLessonPlayAgain : s.firstLessonPlay,
          ),
        ),
        confirmButton(
          key: const ValueKey('first-lesson-heard'),
          onPressed: () => _goTo(_Step.sounds),
          child: Text(
            _heardNothing ? s.firstLessonSignalReceived : s.firstLessonHeard,
          ),
        ),
      ],
      _Step.sounds => [previous!, _continue(s, _Step.worked)],
      _Step.worked => [previous!, _continue(s, _Step.trials)],
      _Step.trials => [previous!],
      _Step.next => const <Widget>[],
    };
    final theme = Theme.of(context);
    return Material(
      color: theme.colorScheme.surfaceContainerLow,
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.fromLTRB(16, 8, 16, 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 6,
              alignment: WrapAlignment.center,
              children: controls,
            ),
            if (_step == _Step.hear && !_heardNothing)
              TextButton(
                key: const ValueKey('first-lesson-not-heard'),
                onPressed: () => setState(() => _heardNothing = true),
                child: Text(s.firstLessonNotHeard),
              ),
          ],
        ),
      ),
    );
  }

  Widget _continue(S s, _Step next, {String? label}) => FilledButton(
    key: ValueKey<String>('first-lesson-continue-${next.name}'),
    onPressed: () => _goTo(next),
    style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
    child: Text(label ?? s.firstLessonContinue),
  );
}
