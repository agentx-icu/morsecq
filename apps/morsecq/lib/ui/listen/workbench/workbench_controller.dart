import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:morse_dsp/morse_dsp.dart';
import 'package:morse_io/morse_io.dart';
import 'package:morse_session/morse_session.dart';

import '../../../training/kept_recordings.dart';
import '../../../training/training_controller.dart';
import 'recording_files.dart';

/// Why an import or open failed; the UI localises each.
enum WorkbenchFailure { format, missingFile, mismatch, io }

final class _RecordingMismatch implements Exception {
  const _RecordingMismatch();
}

/// State of the recorded-audio workbench (functional spec §11): one open
/// recording, its waveform, a selection, tuning, decoding and playback.
///
/// Positions are frames on the recording's own sample clock. Changing the
/// selection or the tuning invalidates the decode result and cancels a
/// decode in flight, so no stale text is ever shown for a new selection.
class WorkbenchController extends ChangeNotifier {
  WorkbenchController({required this.library, required this.player}) {
    _playerSub = player.playing.listen((on) {
      if (_disposed) return;
      _playing = on;
      notifyListeners();
    });
  }

  static const int waveformBuckets = 400;

  /// Longest selection played at once (memory bound for the clip).
  static const Duration maxPlay = Duration(minutes: 5);

  final RecordingLibrary library;
  final ClipPlayer player;
  StreamSubscription<bool>? _playerSub;

  WavPcmReader? _reader;
  String? _name;
  String? _originalName;
  String _file = RecordingLibrary.workingFile;
  int _workingRevision = 0;
  WaveformEnvelope? _waveform;
  int _waveGen = 0;
  int _start = 0;
  int _end = 0;
  bool _autoTune = true;
  double _manualHz = 700;
  DecodeCancelToken? _token;
  double? _progress;
  SegmentDecodeResult? _result;
  bool _playing = false;
  bool _preparingPlayback = false;
  bool _loop = false;
  bool _busy = false;
  bool _disposed = false;
  WorkbenchFailure? _failure;
  WavError? _wavError;

  WavPcmReader? get reader => _reader;
  WavInfo? get info => _reader?.info;
  String? get name => _name;
  String? get originalName => _originalName;

  /// Managed media path of the open recording (relative to the profile).
  String get file => _file;

  /// Saved files keep their identity when reopened. Each successful import
  /// replaces the working slot with a new recording, even at the same length.
  String get recordingKey => _file == RecordingLibrary.workingFile
      ? '$_file@$_workingRevision'
      : _file;
  WaveformEnvelope? get waveform => _waveform;
  int get start => _start;
  int get end => _end;
  bool get autoTune => _autoTune;
  double get manualHz => _manualHz;
  bool get decoding => _token != null;
  double? get progress => _progress;
  SegmentDecodeResult? get result => _result;
  bool get playing => _playing;
  bool get preparingPlayback => _preparingPlayback;
  bool get loop => _loop;
  bool get busy => _busy;
  WorkbenchFailure? get failure => _failure;
  WavError? get wavError => _wavError;

  Duration positionOf(int frame) =>
      info == null ? Duration.zero : info!.durationOf(frame);

  /// Imports [picked]; on failure the open recording stays as it was.
  Future<bool> importRecording(PickedRecording picked) => _guard(() async {
    final previous = _reader;
    final previousFile = _file;
    final WavPcmReader reader;
    try {
      reader = await library.importTo(
        picked,
        beforeReplace: () async {
          if (_disposed) throw StateError('workbench closed');
          await stopPlayback();
          if (_disposed) throw StateError('workbench closed');
          _cancelDecode();
          if (previousFile == RecordingLibrary.workingFile) {
            _waveGen++;
            await closeReader(previous);
            _reader = null;
          }
          if (_disposed) throw StateError('workbench closed');
        },
      );
    } on RecordingRollbackFailure {
      // The working path may now refer to the replacement. Drop its stale
      // selection and waveform rather than showing it as the old recording.
      if (_reader == null) {
        _name = null;
        _waveform = null;
        _result = null;
      }
      rethrow;
    } on Object {
      if (!_disposed && previous != null && _reader == null) {
        try {
          final reopened = await library.open(previousFile);
          if (_disposed) {
            await closeReader(reopened);
          } else {
            _reader = reopened;
            if (_waveform == null) unawaited(_buildWaveform(reopened));
          }
        } on Object {
          // The existing file could no longer be opened either.
        }
      }
      rethrow;
    }
    if (_disposed) {
      await closeReader(reader);
      return;
    }
    _waveGen++;
    await closeReader(_reader);
    if (_disposed) {
      await closeReader(reader);
      return;
    }
    _workingRevision++;
    _install(reader, picked.name, RecordingLibrary.workingFile);
  });

  /// Opens a saved recording; [selection] restores a saved range.
  Future<bool> openSaved(
    String file,
    String name, {
    (Duration, Duration)? selection,
    String? originalName,
  }) => _guard(() async {
    if (!await library.exists(file)) {
      throw const FileSystemException('missing');
    }
    final reader = await library.open(file);
    if (_disposed) {
      await closeReader(reader);
      return;
    }
    try {
      await stopPlayback();
      _cancelDecode();
      _waveGen++;
      await closeReader(_reader);
    } on Object {
      await closeReader(reader);
      rethrow;
    }
    if (_disposed) {
      await closeReader(reader);
      return;
    }
    _install(reader, name, file, originalName: originalName);
    if (selection != null) {
      // The stored time is rounded down to whole microseconds. Round back
      // to the nearest frame to recover the original selection boundary.
      final info = reader.info;
      int restoreFrame(Duration position) =>
          (position.inMicroseconds.clamp(0, info.duration.inMicroseconds) *
                  info.sampleRate /
                  Duration.microsecondsPerSecond)
              .round();
      setSelection(restoreFrame(selection.$1), restoreFrame(selection.$2));
    }
  });

  Future<bool> relinkRecording(
    PickedRecording picked,
    AudioMaterial material, {
    required TrainingController training,
  }) => _guard(() async {
    final selections = [
      material,
      for (final saved in await training.loadAudioMaterials())
        if (saved.file == material.file && saved.id != material.id) saved,
    ];
    final reader = await library.importTo(
      picked,
      relativePath: material.file,
      validateInfo: (info) {
        if (selections.any(
          (saved) =>
              info.duration < saved.end ||
              (saved.sampleRate > 0 && info.sampleRate != saved.sampleRate) ||
              (saved.channels > 0 && info.channels != saved.channels),
        )) {
          throw const _RecordingMismatch();
        }
      },
      beforeReplace: () async {
        if (_disposed) throw StateError('workbench closed');
      },
    );
    await closeReader(reader);
  });

  Future<bool> deleteSaved(
    TrainingController training,
    AudioMaterial material,
  ) => _guard(() async {
    final stillUsed = await training.deleteAudioMaterial(material.id);
    if (stillUsed) return;
    final file = material.file;
    await KeptRecordings(library.root).release(file);
    // An open recording remains usable. Keep its WAV rather than relying on
    // an incomplete material index to decide which files can be removed.
    if (file != _file && file != RecordingLibrary.workingFile) {
      await library.delete(file);
    }
  });

  Future<bool> _guard(Future<void> Function() body) async {
    if (_disposed || _busy) return false;
    _busy = true;
    _failure = null;
    _wavError = null;
    notifyListeners();
    try {
      await body();
      return !_disposed;
    } on WavFormatException catch (e) {
      _failure = WorkbenchFailure.format;
      _wavError = e.error;
      return false;
    } on _RecordingMismatch {
      _failure = WorkbenchFailure.mismatch;
      return false;
    } on FileSystemException {
      _failure = WorkbenchFailure.missingFile;
      return false;
    } on Object {
      _failure = WorkbenchFailure.io;
      return false;
    } finally {
      _busy = false;
      if (!_disposed) notifyListeners();
    }
  }

  void _install(
    WavPcmReader reader,
    String name,
    String file, {
    String? originalName,
  }) {
    _reader = reader;
    _name = name;
    _originalName = file == RecordingLibrary.workingFile ? name : originalName;
    _file = file;
    _start = 0;
    _end = reader.info.frameCount;
    _result = null;
    _waveform = null;
    unawaited(_buildWaveform(reader));
  }

  Future<void> _buildWaveform(WavPcmReader reader) async {
    final gen = ++_waveGen;
    final WaveformEnvelope? envelope;
    try {
      envelope = await WaveformEnvelope.build(
        reader,
        math.max(1, math.min(waveformBuckets, reader.info.frameCount)),
        isCancelled: () => _disposed || gen != _waveGen,
      );
    } on Object {
      if (!_disposed && gen == _waveGen) {
        _failure = WorkbenchFailure.io;
        notifyListeners();
      }
      return;
    }
    if (_disposed || gen != _waveGen || envelope == null) return;
    _waveform = envelope;
    notifyListeners();
  }

  /// Sets the selection (frames, clamped and ordered).
  void setSelection(int start, int end) {
    final total = info?.frameCount ?? 0;
    var a = start.clamp(0, total);
    var b = end.clamp(0, total);
    if (b < a) (a, b) = (b, a);
    if (a == _start && b == _end) return;
    _start = a;
    _end = b;
    _invalidate();
  }

  void setTuning({bool? auto, double? hz}) {
    _autoTune = auto ?? _autoTune;
    _manualHz = hz ?? _manualHz;
    _invalidate();
  }

  void setLoop(bool loop) {
    _loop = loop;
    notifyListeners();
  }

  void _invalidate() {
    _cancelDecode();
    // Playback of the old selection or tuning is stale too.
    if (_playing || _preparingPlayback) unawaited(stopPlayback());
    _result = null;
    notifyListeners();
  }

  void _cancelDecode() {
    _token?.cancel();
    _token = null;
    _progress = null;
  }

  /// Decodes the selection. A cancel (or a selection/tuning change) stops
  /// every later update of this run.
  Future<bool> decode() async {
    final reader = _reader;
    if (_disposed || _busy || reader == null || _end <= _start) return true;
    _cancelDecode();
    final token = DecodeCancelToken();
    _token = token;
    _result = null;
    _failure = null;
    _progress = 0;
    notifyListeners();
    bool isCurrent() => !_disposed && identical(_token, token);
    try {
      final result = await decodeSegment(
        reader,
        startFrame: _start,
        endFrame: _end,
        autoTune: _autoTune,
        manualToneHz: _manualHz,
        cancel: token,
        onProgress: (p) {
          if (isCurrent()) {
            _progress = p;
            notifyListeners();
          }
        },
      );
      if (isCurrent()) _result = result;
      return true;
    } on Object {
      if (!isCurrent()) return true;
      _failure = WorkbenchFailure.io;
      return false;
    } finally {
      if (isCurrent()) {
        _token = null;
        _progress = null;
        notifyListeners();
      }
    }
  }

  void cancelDecode() {
    _cancelDecode();
    notifyListeners();
  }

  /// Bumped by every stop / background / selection or tuning change: a
  /// play request still reading PCM must not start sound afterwards.
  int _playGen = 0;

  Future<bool> togglePlay() async {
    if (_disposed || _busy) return true;
    if (_playing || _preparingPlayback) {
      await stopPlayback();
      return true;
    }
    final reader = _reader;
    if (reader == null || _end <= _start) return true;
    final gen = ++_playGen;
    final frames = math.min(_end - _start, reader.info.frameAt(maxPlay));
    bool isCurrent() => !_disposed && gen == _playGen;
    _preparingPlayback = true;
    notifyListeners();
    try {
      final mono = await reader.readMono(_start, frames);
      if (!isCurrent()) return true;
      await player.play(
        monoWav(mono, reader.info.sampleRate),
        length: reader.info.durationOf(mono.length),
        loop: _loop,
      );
      return true;
    } on Object {
      if (!isCurrent()) return true;
      await stopPlayback();
      return false;
    } finally {
      if (isCurrent()) {
        _preparingPlayback = false;
        _playing = player.isPlaying;
        notifyListeners();
      }
    }
  }

  /// Background / leaving: stop sound (also one still being prepared);
  /// resuming is up to the learner.
  Future<void> stopPlayback() async {
    _playGen++;
    _preparingPlayback = false;
    try {
      await player.stop();
    } on Object {
      // The backend may already be unavailable.
    }
    if (!_disposed) {
      _playing = player.isPlaying;
      notifyListeners();
    }
  }

  /// PCM16 mono WAV bytes of [samples] (-1..1) at [sampleRate].
  static Uint8List monoWav(Float64List samples, int sampleRate) {
    final data = samples.length * 2;
    final b = ByteData(44 + data);
    void tag(int at, String s) {
      for (var i = 0; i < 4; i++) {
        b.setUint8(at + i, s.codeUnitAt(i));
      }
    }

    tag(0, 'RIFF');
    b.setUint32(4, 36 + data, Endian.little);
    tag(8, 'WAVE');
    tag(12, 'fmt ');
    b.setUint32(16, 16, Endian.little);
    b.setUint16(20, 1, Endian.little);
    b.setUint16(22, 1, Endian.little);
    b.setUint32(24, sampleRate, Endian.little);
    b.setUint32(28, sampleRate * 2, Endian.little);
    b.setUint16(32, 2, Endian.little);
    b.setUint16(34, 16, Endian.little);
    tag(36, 'data');
    b.setUint32(40, data, Endian.little);
    for (var i = 0; i < samples.length; i++) {
      final v = (samples[i].clamp(-1.0, 1.0) * 32767).round();
      b.setInt16(44 + i * 2, v, Endian.little);
    }
    return b.buffer.asUint8List();
  }

  @override
  void dispose() {
    _disposed = true;
    _waveGen++;
    _playGen++;
    _cancelDecode();
    unawaited(_playerSub?.cancel());
    unawaited(stopPlayback());
    unawaited(closeReader(_reader));
    super.dispose();
  }
}
