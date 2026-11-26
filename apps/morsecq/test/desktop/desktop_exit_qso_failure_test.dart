import 'dart:io';
import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:morse_session/morse_session.dart';
import 'package:morse_trainer/morse_trainer.dart';
import 'package:morsecq/desktop/desktop_shell_controller.dart';
import 'package:morsecq/desktop/desktop_platform.dart';
import 'package:morsecq/desktop/testing/testing.dart' as test_api;
import 'package:morsecq/di/app_services.dart';
import 'package:morsecq/i18n/key_value_store.dart';
import 'package:morsecq/i18n/locale_controller.dart';
import 'package:morsecq/training/training_controller.dart';

final class RefusingDraftStore implements TrainingDocStore {
  final inner = InMemoryTrainingDocStore();
  bool allowWrite = false;
  @override
  Future<Map<String, Object?>?> read(String name) => inner.read(name);
  @override
  Future<void> delete(String name) => inner.delete(name);
  @override
  Future<List<String>> names() => inner.names();
  @override
  Future<void> write(String name, Map<String, Object?> json) async {
    if (!allowWrite) throw const FileSystemException('synthetic disk failure');
    await inner.write(name, json);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test(
    'desktop quit retries a previously failed QSO draft when storage recovers',
    () async {
      final draftStore = RefusingDraftStore();
      final controller = TrainingController(
        progressStore: InMemoryTrainerStore(),
        settingsStore: InMemoryTrainingSettingsStore(),
        docs: draftStore,
      );
      await controller.load();
      addTearDown(controller.dispose);
      final window = test_api.FakeWindowApi();
      final desktop = DesktopShellController(
        config: DesktopShellConfig(
          store: test_api.InMemoryKeyValueStore(),
          platform: TargetPlatform.macOS,
          closeToTray: false,
        ),
        window: window,
        tray: test_api.FakeTrayApi(),
        screen: test_api.FakeScreenApi([const Rect.fromLTWH(0, 0, 1920, 1040)]),
      );
      await desktop.initialize();
      addTearDown(desktop.dispose);
      final locale = LocaleController(InMemoryKeyValueStore());
      var notices = 0;
      final services = AppServices(
        locale: locale,
        flush: controller.flush,
        desktopShell: desktop,
        onExitSaveFailure: () => notices++,
      );
      services.start();
      addTearDown(() {
        services.dispose();
        locale.dispose();
      });
      final session = QsoSession.start(
        scenario: QsoScenario.shortExchange,
        seed: 88,
        local: const QsoStation(callsign: 'BD1XYZ', name: 'LI', qth: 'PARIS'),
        characterWpm: 20,
        effectiveWpm: 20,
      );
      await expectLater(
        controller.saveQsoDraft(session, pendingText: 'synthetic'),
        throwsA(isA<FileSystemException>()),
      );
      expect(await services.didRequestAppExit(), AppExitResponse.cancel);
      await desktop.handleCloseRequested();
      expect(window.destroyed, isFalse);
      expect(notices, 2);
      draftStore.allowWrite = true;
      await controller.setDailyGoal(123);
      expect(await services.didRequestAppExit(), AppExitResponse.exit);
      expect((await controller.loadQsoDraft())?.pendingText, 'synthetic');
      await desktop.handleCloseRequested();
      expect(window.destroyed, isTrue);
    },
  );

  test(
    'an exit flush cannot revive a rejected draft after clear has begun',
    () async {
      final drafts = RefusingDraftStore();
      final controller = TrainingController(
        progressStore: InMemoryTrainerStore(),
        settingsStore: InMemoryTrainingSettingsStore(),
        docs: drafts,
      );
      final session = QsoSession.start(
        scenario: QsoScenario.shortExchange,
        seed: 88,
        local: const QsoStation(callsign: 'BD1XYZ', name: 'LI', qth: 'PARIS'),
        characterWpm: 20,
        effectiveWpm: 20,
      );
      await expectLater(
        controller.saveQsoDraft(session, pendingText: 'protected'),
        throwsA(isA<FileSystemException>()),
      );
      drafts.allowWrite = true;
      final closing = controller.close();
      await expectLater(
        controller.flush(),
        throwsA(isA<FileSystemException>()),
      );
      await closing;
      expect(await drafts.names(), isEmpty);
    },
  );
}
