import 'dart:async';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:morsecq/ui/listen/workbench/recording_files.dart';
import 'package:morsecq/ui/listen/workbench/workbench_controller.dart';
import 'workbench_support.dart';

final class FailOpenOnce implements File {
  FailOpenOnce(this.inner, this.refuse);
  final File inner;
  final bool Function() refuse;
  @override
  Future<bool> exists() => inner.exists();
  @override
  Future<File> rename(String path) => inner.rename(path);
  @override
  String get path => inner.path;
  @override
  Directory get parent => inner.parent;
  @override
  Future<RandomAccessFile> open({FileMode mode = FileMode.read}) async {
    if (refuse()) {
      throw const FileSystemException(
        'synthetic open failure after replacement',
      );
    }
    return inner.open(mode: mode);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  test(
    'failed attachment reopen leaves the previous waveform and working WAV',
    () async {
      final root = await Directory.systemTemp.createTemp('morse-replace-wav-');
      addTearDown(() => root.delete(recursive: true));
      final player = FakeClipPlayer();
      final lib = RecordingLibrary(root.path);
      final c = WorkbenchController(library: lib, player: player);
      addTearDown(() async {
        c.dispose();
        await player.dispose();
      });
      final a = cwWav('E', sampleRate: 8000);
      final b = cwWav('SOS SOS', sampleRate: 48000);
      expect(
        await c.importRecording(PickedRecording(name: 'A.wav', bytes: a)),
        isTrue,
      );
      c.setSelection(0, 100);
      final beforeKey = c.recordingKey;
      final active = lib.fileFor(RecordingLibrary.workingFile);
      final parent = Zone.current;
      var tries = 0;
      final accepted = await IOOverrides.runZoned(
        () => c.importRecording(PickedRecording(name: 'B.wav', bytes: b)),
        createFile: (path) {
          final real = parent.run(() => File(path));
          return path == active.path
              ? FailOpenOnce(real, () => tries++ == 0)
              : real;
        },
      );
      final current = await active.readAsBytes();
      expect(accepted, isFalse);
      expect(c.name, 'A.wav');
      expect(c.info!.sampleRate, 8000);
      expect(c.end, 100);
      expect(beforeKey, c.recordingKey);
      expect(current, a);
    },
  );
}
