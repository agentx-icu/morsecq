import 'dart:async';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:morsecq/training/local_learning_store.dart';

class FailingMediaDelete implements Directory {
  const FailingMediaDelete(this.inner);
  final Directory inner;

  @override
  String get path => inner.path;
  @override
  Future<bool> exists() => inner.exists();

  @override
  Future<FileSystemEntity> delete({bool recursive = false}) async {
    throw const FileSystemException('synthetic transient deletion failure');
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  test(
    'an interrupted clear never opens half the old profile and resumes on reopen',
    () async {
      final testDir = await Directory.systemTemp.createTemp(
        'morse-partial-clear-',
      );
      addTearDown(() => testDir.delete(recursive: true));
      final root = Directory('${testDir.path}/guest');
      final store = LocalLearningStore(root: () async => root.path);
      final first = await store.openController();
      await first.setDailyGoal(99);
      await first.flush();
      first.dispose();
      final recording = File('${root.path}/media/recordings/synthetic.wav');
      await recording.parent.create(recursive: true);
      await recording.writeAsBytes([82, 73, 70, 70]);
      final initial = await store.openController();
      expect(initial.progress.dailyGoalChars, 99);
      initial.dispose();
      final parent = Zone.current;
      await expectLater(
        IOOverrides.runZoned(
          store.clear,
          createDirectory: (path) {
            final real = parent.run(() => Directory(path));
            return path == '${root.path}/media' ||
                    path == '${root.path}.pending-clear'
                ? FailingMediaDelete(real)
                : real;
          },
        ),
        throwsA(isA<FileSystemException>()),
      );
      final parked = Directory('${root.path}.pending-clear');
      final reopen = LocalLearningStore(root: () async => root.path);
      expect(await parked.exists(), isTrue);
      expect(await Directory('${parked.path}/training').exists(), isTrue);
      expect(
        await File('${parked.path}/media/recordings/synthetic.wav').exists(),
        isTrue,
      );
      final reopened = await reopen.openController();
      addTearDown(reopened.dispose);
      final mediaPresent = await recording.exists();
      final trainingPresent = await Directory('${root.path}/training').exists();
      expect(reopened.progress.dailyGoalChars, isNot(99));
      expect(trainingPresent, isFalse);
      expect(mediaPresent, isFalse);
      expect(await parked.exists(), isFalse);
    },
  );
}
