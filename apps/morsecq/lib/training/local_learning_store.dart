import 'dart:io';
import 'package:path/path.dart' as p;
import '../lifecycle/application_support_directory.dart';
import '../ui/learn/learn_scope.dart';
import 'training_controller.dart';

/// Device-local learning storage, independent of any account.
class LocalLearningStore {
  LocalLearningStore({Future<String> Function()? root})
    : _root = root ?? _defaultRoot;
  LocalLearningStore.inApplicationSupportDirectory(Directory supportDirectory)
    : this(root: () async => _underSupport(supportDirectory));

  final Future<String> Function() _root;
  static Future<String> _defaultRoot() async =>
      _underSupport(await getMorseCqApplicationSupportDirectory());

  static String _underSupport(Directory directory) =>
      p.join(directory.path, 'morsecq', 'guest');
  Future<void> _operations = Future<void>.value();

  Future<T> _serialize<T>(Future<T> Function() operation) {
    final result = _operations.then((_) => operation());
    _operations = result.then<void>((_) {}, onError: (Object _) {});
    return result;
  }

  Directory _pendingClear(String root) => Directory('$root.pending-clear');

  Future<void> _finishClear(Directory pending) async {
    if (await pending.exists()) await pending.delete(recursive: true);
  }

  Future<String> directory() => _serialize(() async {
    final root = await _root();
    await _finishClear(_pendingClear(root));
    await Directory(root).create(recursive: true);
    return root;
  });

  Future<TrainingController> openController() async =>
      LearnScope.controllerForDirectory(await directory(), profileKey: 'guest');

  Future<void> clear() => _serialize(() async {
    final root = await _root();
    final pending = _pendingClear(root);
    // A failed or interrupted delete keeps only this inactive directory.
    // The rename commits the clear for both training and media together.
    await _finishClear(pending);
    final profile = Directory(root);
    if (await profile.exists()) {
      await profile.rename(pending.path);
      await _finishClear(pending);
    }
    await profile.create(recursive: true);
  });
}
