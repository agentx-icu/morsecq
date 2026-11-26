import 'dart:io';
import 'package:path/path.dart' as p;
import '../lifecycle/application_support_directory.dart';
import '../ui/learn/learn_scope.dart';
import 'backup/learning_replacement.dart';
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
  Future<String> directory() async {
    final dir = await _root();
    await Directory(dir).create(recursive: true);
    return dir;
  }

  Future<TrainingController> openController() async =>
      LearnScope.controllerForDirectory(await directory(), profileKey: 'guest');
  Future<void> clear() async {
    final dir = await directory();
    // Leftovers of an interrupted restore go first: startup recovery would
    // otherwise bring a previous directory back once `training/` is gone.
    await deleteLeftovers(dir);
    for (final name in ['training', 'media']) {
      final folder = Directory(p.join(dir, name));
      if (await folder.exists()) await folder.delete(recursive: true);
    }
  }
}
