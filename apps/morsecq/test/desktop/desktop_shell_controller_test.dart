import 'dart:async';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:morsecq/desktop/desktop.dart';
import 'package:morsecq/desktop/testing/testing.dart';
import 'package:morsecq/l10n/generated/s.dart';

/// Every label assertion is written against English; the harness pins it so
/// the test host's locale never leaks in.
final S en = lookupS(const Locale('en'));

/// Builds a controller on fakes. [platform] defaults to Linux so the tray
/// tooltip path is exercised without the macOS badge title.
({
  DesktopShellController controller,
  FakeWindowApi window,
  FakeTrayApi tray,
  FakeScreenApi screen,
  InMemoryKeyValueStore store,
  List<String> log,
})
_harness({
  TargetPlatform platform = TargetPlatform.linux,
  Map<String, String>? stored,
  List<Rect> areas = const [Rect.fromLTWH(0, 0, 1920, 1040)],
  bool closeToTray = true,
  FakeTrayApi? tray,
  FakeWindowApi? window,
  Future<void> Function()? onBeforeQuit,
  void Function(bool enabled)? onToggleSound,
  S? strings,
  Future<bool> Function()? trayHostAvailable,
  Future<bool> Function()? trayIconAvailable,
}) {
  final store = InMemoryKeyValueStore(stored);
  final log = <String>[];
  final w = window ?? FakeWindowApi();
  final t = tray ?? FakeTrayApi();
  final s = FakeScreenApi(areas);
  final controller = DesktopShellController(
    config: DesktopShellConfig(
      store: store,
      platform: platform,
      closeToTray: closeToTray,
      onBeforeQuit: onBeforeQuit,
      onToggleSound: onToggleSound,
      trayHostAvailable: trayHostAvailable,
      trayIconAvailable: trayIconAvailable,
      persistDebounce: Duration.zero,
      log: log.add,
    ),
    window: w,
    tray: t,
    screen: s,
    strings: strings ?? en,
  );
  return (
    controller: controller,
    window: w,
    tray: t,
    screen: s,
    store: store,
    log: log,
  );
}

Future<void> _drain() => Future<void>.delayed(Duration.zero);

final class _RetryWindow extends FakeWindowApi {
  bool failNextDestroy = true;

  @override
  Future<void> destroy() async {
    if (failNextDestroy) {
      failNextDestroy = false;
      throw StateError('native close failed');
    }
    await super.destroy();
  }
}

final class _FailingStartupWindow extends FakeWindowApi {
  _FailingStartupWindow({required this.failDetach});

  bool failDetach;
  final startupError = StateError('native window startup failed');
  bool failNextFocus = true;

  @override
  Future<void> focus() async {
    if (failNextFocus) {
      failNextFocus = false;
      expect(preventClose, isTrue);
      expect(handler, isNotNull);
      throw startupError;
    }
    await super.focus();
  }

  @override
  void setEventHandler(WindowEventHandler? handler) {
    super.setEventHandler(handler);
    if (handler == null && failDetach) {
      failDetach = false;
      throw StateError('native listener cleanup failed');
    }
  }
}

final class _GatedShowWindow extends FakeWindowApi {
  Completer<void>? gate;

  @override
  Future<void> show() async {
    await gate?.future;
    await super.show();
  }
}

final class _GatedHideWindow extends FakeWindowApi {
  final hideStarted = Completer<void>();
  final finishHide = Completer<void>();
  final destroyStarted = Completer<void>();
  final finishDestroy = Completer<void>();

  @override
  Future<void> hide() async {
    hideStarted.complete();
    await finishHide.future;
    await super.hide();
  }

  @override
  Future<void> destroy() async {
    destroyStarted.complete();
    await finishDestroy.future;
    throw StateError('native close failed');
  }
}

void main() {
  test('activation restores a minimized window', () async {
    final h = _harness();
    await h.controller.initialize();
    h.window.minimized = true;
    await h.controller.showWindow();
    expect(h.window.minimized, isFalse);
    expect(h.window.focused, isTrue);
  });

  test('missing tray host makes close exit instead of hiding', () async {
    final h = _harness(trayHostAvailable: () async => false);
    await h.controller.initialize();
    expect(h.controller.isTrayAvailable, isFalse);
    await h.controller.handleCloseRequested();
    expect(h.window.destroyed, isTrue);
    expect(h.window.calls, isNot(contains('hide')));
  });

  test('closing can use a tray host that appeared after startup', () async {
    var hostAvailable = false;
    final h = _harness(trayHostAvailable: () async => hostAvailable);
    addTearDown(h.controller.dispose);
    await h.controller.initialize();
    expect(h.controller.isTrayAvailable, isFalse);

    hostAvailable = true;
    await h.controller.handleCloseRequested();

    expect(h.controller.isTrayAvailable, isTrue);
    expect(h.window.visible, isFalse);
    expect(h.window.destroyed, isFalse);
    h.tray.simulateClick();
    await _drain();
    expect(h.window.visible, isTrue);
  });

  test('Linux keeps its window reachable when the tray menu fails', () async {
    final tray = FakeTrayApi(unsupported: {'setMenu'});
    final h = _harness(tray: tray, trayHostAvailable: () async => true);
    addTearDown(h.controller.dispose);
    await h.controller.initialize();

    expect(h.controller.isTrayAvailable, isFalse);
    await h.controller.handleCloseRequested();
    expect(h.window.calls, isNot(contains('hide')));
    expect(h.window.destroyed, isTrue);
  });

  test('an unregistered Windows icon cannot strand a window', () async {
    var registered = false;
    final h = _harness(
      platform: TargetPlatform.windows,
      trayIconAvailable: () async => registered,
    );
    addTearDown(h.controller.dispose);
    await h.controller.initialize();

    expect(h.tray.iconAsset, TrayIconAssets.windowsIco);
    expect(h.tray.calls, isNot(contains('destroy')));
    expect(h.controller.isTrayAvailable, isFalse);
    await h.controller.hideToTray();
    expect(h.window.visible, isTrue);

    registered = true;
    await h.controller.hideToTray();
    expect(h.window.visible, isFalse);
    expect(h.tray.calls, contains('destroy'));
    await h.controller.showWindow();
  });

  testWidgets('Windows shows a hidden window after the icon is lost', (
    tester,
  ) async {
    var registered = true;
    final h = _harness(
      platform: TargetPlatform.windows,
      trayIconAvailable: () async => registered,
    );
    addTearDown(h.controller.dispose);
    await h.controller.initialize();
    await h.controller.handleCloseRequested();
    expect(h.window.visible, isFalse);

    registered = false;
    await tester.pump(const Duration(seconds: 4));
    expect(h.window.visible, isTrue);
    expect(h.controller.isTrayAvailable, isFalse);
  });

  testWidgets('losing the tray host while hidden brings back the window', (
    tester,
  ) async {
    var hostAvailable = true;
    final h = _harness(trayHostAvailable: () async => hostAvailable);
    await h.controller.initialize();
    addTearDown(h.controller.dispose);
    try {
      await h.controller.handleCloseRequested();
      expect(h.window.visible, isFalse);

      hostAvailable = false;
      await tester.pump(const Duration(seconds: 5));
      expect(h.window.visible, isTrue);
      expect(h.controller.isTrayAvailable, isFalse);
      expect(h.window.destroyed, isFalse);

      hostAvailable = true;
      await h.controller.handleCloseRequested();
      expect(h.controller.isTrayAvailable, isTrue);
      expect(h.window.visible, isFalse);
      await h.controller.showWindow();
    } finally {
      // Cancel the hidden-window probe even if an assertion fails.
      await h.controller.showWindow();
    }
  });

  testWidgets('disposing during a tray recovery drops the late show result', (
    tester,
  ) async {
    var hostAvailable = true;
    final window = _GatedShowWindow();
    final h = _harness(
      trayHostAvailable: () async => hostAvailable,
      window: window,
    );
    await h.controller.initialize();
    await h.controller.hideToTray();

    window.gate = Completer<void>();
    hostAvailable = false;
    await tester.pump(const Duration(seconds: 5));
    h.controller.dispose();
    window.gate!.complete();
    await tester.pump();

    expect(h.controller.isWindowVisible, isFalse);
    expect(h.log, isEmpty);
  });

  test('a quit failure reveals a window hidden during quit', () async {
    var hostAvailable = true;
    final window = _GatedHideWindow();
    final h = _harness(
      trayHostAvailable: () async => hostAvailable,
      window: window,
    );
    addTearDown(h.controller.dispose);
    await h.controller.initialize();

    final hiding = h.controller.hideToTray();
    await window.hideStarted.future;
    final quitting = h.controller.quit();
    await window.destroyStarted.future;

    hostAvailable = false;
    window.finishHide.complete();
    await hiding;
    window.finishDestroy.complete();
    await quitting;

    expect(window.visible, isTrue);
    expect(h.controller.isWindowVisible, isTrue);
  });

  test('full-screen and minimized dimensions do not replace normal bounds', () async {
    final h = _harness();
    await h.controller.initialize();
    final normal = h.window.bounds;
    h.window.fullScreen = true;
    h.window.bounds = const Rect.fromLTWH(0, 0, 1920, 1080);
    await h.controller.persistWindowState();
    expect(WindowBounds.decode(h.store.values[DesktopShellController.boundsKey])?.rect, normal);
    h.window.fullScreen = false;
    h.window.minimized = true;
    h.window.bounds = const Rect.fromLTWH(-32000, -32000, 160, 20);
    await h.controller.persistWindowState();
    expect(WindowBounds.decode(h.store.values[DesktopShellController.boundsKey])?.rect, normal);
  });

  test('tray sound is absent without an audio owner', () async {
    final h = _harness();
    await h.controller.initialize();
    expect(
      h.controller.trayMenu.map((e) => e.key),
      isNot(contains(TrayMenuKeys.sound)),
    );
  });

  test('tray sound choice survives controller recreation', () async {
    final h = _harness();
    await h.controller.initialize();
    await h.controller.setSoundEnabled(false);
    final again = _harness(stored: h.store.values);
    await again.controller.initialize();
    expect(again.controller.soundEnabled, isFalse);
    h.controller.dispose();
    again.controller.dispose();
  });
  group('startup and bounds restore', () {
    test(
      'first launch: centred default size, minimum 360×640, shown',
      () async {
        final h = _harness();
        await h.controller.initialize();

        expect(h.controller.isActive, isTrue);
        expect(h.window.initialized, isTrue);
        expect(h.window.preventClose, isTrue);
        expect(h.window.minimumSize, const Size(360, 640));
        expect(h.window.bounds, const Rect.fromLTWH(410, 140, 1100, 760));
        expect(h.window.visible, isTrue);
        expect(h.window.focused, isTrue);
        expect(h.window.maximized, isFalse);
        expect(h.window.title, 'MorseCQ');
        expect(h.controller.isWindowVisible, isTrue);
      },
    );

    test('restores persisted bounds and re-maximises', () async {
      final saved = const WindowBounds(
        rect: Rect.fromLTWH(300, 120, 900, 700),
        maximized: true,
      ).encode();
      final h = _harness(stored: {DesktopShellController.boundsKey: saved});
      await h.controller.initialize();

      expect(h.window.bounds, const Rect.fromLTWH(300, 120, 900, 700));
      expect(h.window.calls, contains('maximize'));
      expect(h.window.maximized, isTrue);
    });

    test('clamps persisted bounds that are off today\'s display', () async {
      final saved = const WindowBounds(
        rect: Rect.fromLTWH(-4000, -500, 3000, 2000),
      ).encode();
      final h = _harness(stored: {DesktopShellController.boundsKey: saved});
      await h.controller.initialize();

      expect(h.window.bounds, const Rect.fromLTWH(0, 0, 1920, 1040));
    });

    test('corrupt persisted bounds degrade to first launch', () async {
      final h = _harness(stored: {DesktopShellController.boundsKey: '{oops'});
      await h.controller.initialize();
      expect(h.window.bounds, const Rect.fromLTWH(410, 140, 1100, 760));
    });

    test('display lookup failure skips clamping but still shows', () async {
      final h = _harness();
      h.screen.error = StateError('headless');
      await h.controller.initialize();
      expect(h.window.visible, isTrue);
      expect(h.log.single, contains('display lookup failed'));
    });

    test('initialize is idempotent', () async {
      final h = _harness();
      await h.controller.initialize();
      final calls = h.window.calls.length;
      await h.controller.initialize();
      expect(h.window.calls.length, calls);
    });
  });

  group('bounds persistence', () {
    test('maximized persistence retains the last normal rectangle', () async {
      final h = _harness();
      await h.controller.initialize();
      h.window.bounds = const Rect.fromLTWH(50, 60, 800, 700);
      await h.controller.persistWindowState();
      h.window.bounds = const Rect.fromLTWH(0, 0, 1920, 1040);
      h.window.maximized = true;
      await h.controller.persistWindowState();
      final saved = WindowBounds.decode(
        h.store.values[DesktopShellController.boundsKey],
      );
      expect(saved?.rect, const Rect.fromLTWH(50, 60, 800, 700));
      expect(saved?.maximized, isTrue);
    });

    test('persists bounds and maximised flag on close', () async {
      final h = _harness(closeToTray: false);
      await h.controller.initialize();
      h.window.bounds = const Rect.fromLTWH(50, 60, 800, 700);
      await h.controller.persistWindowState();
      h.window.maximized = true;

      await h.controller.handleCloseRequested();

      final stored = WindowBounds.decode(
        h.store.values[DesktopShellController.boundsKey],
      );
      expect(
        stored,
        const WindowBounds(
          rect: Rect.fromLTWH(50, 60, 800, 700),
          maximized: true,
        ),
      );
    });

    test('persists after a move/resize once the debounce elapses', () async {
      final h = _harness();
      await h.controller.initialize();

      h.window.simulateBoundsChanged(const Rect.fromLTWH(10, 20, 700, 900));
      expect(h.store.values, isNot(contains(DesktopShellController.boundsKey)));
      await _drain();
      await _drain();

      final stored = WindowBounds.decode(
        h.store.values[DesktopShellController.boundsKey],
      );
      expect(stored?.rect, const Rect.fromLTWH(10, 20, 700, 900));
    });

    test('persists before hiding to the tray', () async {
      final h = _harness();
      await h.controller.initialize();
      h.window.bounds = const Rect.fromLTWH(5, 5, 640, 900);

      await h.controller.hideToTray();

      expect(
        WindowBounds.decode(
          h.store.values[DesktopShellController.boundsKey],
        )?.rect,
        const Rect.fromLTWH(5, 5, 640, 900),
      );
    });
  });

  group('close-to-tray', () {
    test('close hides instead of quitting when the setting is on', () async {
      var quitHooks = 0;
      final h = _harness(onBeforeQuit: () async => quitHooks++);
      await h.controller.initialize();

      h.window.simulateCloseRequested();
      await _drain();

      expect(h.window.visible, isFalse);
      expect(h.window.destroyed, isFalse);
      expect(quitHooks, 0);
      expect(h.controller.isWindowVisible, isFalse);
      await h.controller.flushTrayUpdates();
      expect(h.tray.menu.first.label, 'Show MorseCQ');
    });

    test('close quits when the setting is off', () async {
      var quitHooks = 0;
      final h = _harness(
        closeToTray: false,
        onBeforeQuit: () async => quitHooks++,
      );
      await h.controller.initialize();

      h.window.simulateCloseRequested();
      await _drain();

      expect(h.window.destroyed, isTrue);
      expect(h.tray.destroyed, isTrue);
      expect(quitHooks, 1);
    });

    test('close quits when the tray is unavailable, even if on', () async {
      final h = _harness(tray: FakeTrayApi(failing: true));
      await h.controller.initialize();
      expect(h.controller.isTrayAvailable, isFalse);
      expect(h.log.single, contains('tray unavailable'));

      h.window.simulateCloseRequested();
      await _drain();

      expect(h.window.destroyed, isTrue);
      expect(
        h.window.calls,
        isNot(contains('hide')),
        reason: 'never hidden without a tray',
      );
    });

    test('persisted closeToTray=false overrides the config default', () async {
      final h = _harness(
        stored: {DesktopShellController.closeToTrayKey: 'false'},
      );
      await h.controller.initialize();
      expect(h.controller.closeToTray, isFalse);

      h.window.simulateCloseRequested();
      await _drain();
      expect(h.window.destroyed, isTrue);
    });

    test('setCloseToTray persists and notifies', () async {
      final h = _harness();
      await h.controller.initialize();
      var notified = 0;
      h.controller.addListener(() => notified++);

      await h.controller.setCloseToTray(false);

      expect(h.store.values[DesktopShellController.closeToTrayKey], 'false');
      expect(notified, 1);
    });

    test('Quit from the tray menu exits even with close-to-tray on', () async {
      var quitHooks = 0;
      final h = _harness(onBeforeQuit: () async => quitHooks++);
      await h.controller.initialize();

      h.tray.simulateMenuItem(TrayMenuKeys.quit);
      await _drain();

      expect(h.window.destroyed, isTrue);
      expect(quitHooks, 1);
      // A second close request after quit is ignored.
      h.window.simulateCloseRequested();
      await _drain();
      expect(h.window.calls.where((c) => c == 'destroy').length, 1);
    });

    test('a failing onBeforeQuit still destroys the window', () async {
      final h = _harness(
        closeToTray: false,
        onBeforeQuit: () async => throw StateError('teardown'),
      );
      await h.controller.initialize();
      await h.controller.quit();
      expect(h.window.destroyed, isTrue);
      expect(h.log.single, contains('onBeforeQuit failed'));
    });

    test('native quit failure restores the tray and allows another quit', () async {
      final h = _harness(window: _RetryWindow());
      addTearDown(h.controller.dispose);
      await h.controller.initialize();
      await h.controller.hideToTray();

      await h.controller.quit();
      expect(h.window.destroyed, isFalse);
      expect(h.controller.isTrayAvailable, isTrue);
      expect(h.tray.calls.where((call) => call == 'setIcon'), hasLength(2));
      expect(h.log.single, contains('destroy window failed'));

      h.tray.simulateClick();
      await _drain();
      expect(h.controller.isWindowVisible, isTrue);

      await h.controller.quit();
      expect(h.window.destroyed, isTrue);
    });
  });

  group('tray', () {
    test('uses the platform icon and initial tooltip / menu', () async {
      final h = _harness(onToggleSound: (_) {});
      await h.controller.initialize();

      expect(h.tray.iconAsset, TrayIconAssets.linuxPng);
      expect(h.tray.isTemplate, isFalse);
      expect(h.tray.tooltip, 'MorseCQ');
      expect(h.tray.menu.map((e) => e.key), [
        TrayMenuKeys.showHide,
        TrayMenuKeys.sound,
        '',
        TrayMenuKeys.quit,
      ]);
      expect(h.tray.menu.first.label, 'Hide MorseCQ');
      expect(h.tray.menu[1].checked, isTrue);
    });

    test('macOS gets a template icon; Windows the .ico', () async {
      final mac = _harness(platform: TargetPlatform.macOS);
      await mac.controller.initialize();
      expect(mac.tray.iconAsset, TrayIconAssets.macTemplate);
      expect(mac.tray.isTemplate, isTrue);

      final win = _harness(platform: TargetPlatform.windows);
      await win.controller.initialize();
      expect(win.tray.iconAsset, TrayIconAssets.windowsIco);
    });

    test('left click toggles the window', () async {
      final h = _harness();
      await h.controller.initialize();

      h.tray.simulateClick();
      await _drain();
      expect(h.window.visible, isFalse);

      h.tray.simulateClick();
      await _drain();
      expect(h.window.visible, isTrue);
      expect(h.window.focused, isTrue);
    });

    test('Show/Hide menu row toggles and relabels', () async {
      final h = _harness();
      await h.controller.initialize();

      h.tray.simulateMenuItem(TrayMenuKeys.showHide);
      await _drain();
      await h.controller.flushTrayUpdates();
      expect(h.window.visible, isFalse);
      expect(h.tray.menu.first.label, 'Show MorseCQ');
    });

    test('Sound row flips the checkbox and calls the placeholder', () async {
      final toggles = <bool>[];
      final h = _harness(onToggleSound: toggles.add);
      await h.controller.initialize();

      h.tray.simulateMenuItem(TrayMenuKeys.sound);
      await _drain();
      await h.controller.flushTrayUpdates();

      expect(toggles, [false]);
      expect(h.controller.soundEnabled, isFalse);
      expect(h.tray.menu[1].label, 'Sound off');
      expect(h.tray.menu[1].checked, isFalse);
    });

    test(
      'a per-platform gap (no tooltip) is tolerated and logged once',
      () async {
        final h = _harness(tray: FakeTrayApi(unsupported: {'setToolTip'}));
        await h.controller.initialize();
        expect(h.controller.isTrayAvailable, isTrue);
        expect(h.tray.menu, isNotEmpty);

        await h.controller.flushTrayUpdates();

        expect(h.log.where((m) => m.contains('setToolTip')).length, 1);
      },
    );
  });

  // Language switching (updateStrings) is covered in
  // desktop_shell_strings_test.dart.

  group('mobile platforms are inert', () {
    for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
      test('$platform: initialize, show/hide, close never reach '
          'the plugins or the store', () async {
        final h = _harness(platform: platform);
        await h.controller.initialize();

        await h.controller.showWindow();
        await h.controller.hideToTray();
        await h.controller.toggleWindow();
        await h.controller.persistWindowState();
        await h.controller.handleCloseRequested();
        await h.controller.quit();
        await h.controller.setCloseToTray(false);
        await h.controller.flushTrayUpdates();

        expect(h.controller.isActive, isFalse);
        expect(h.controller.isTrayAvailable, isFalse);
        expect(h.window.calls, isEmpty);
        expect(h.tray.calls, isEmpty);
        expect(h.screen.lookups, 0);
        expect(h.store.values, isEmpty);
        // State is still tracked so callers need no platform branches.
        expect(h.controller.windowTitle, 'MorseCQ');
        expect(h.controller.closeToTray, isFalse);
      });
    }

    test('DesktopShellConfig.isDesktop follows the platform', () {
      final store = InMemoryKeyValueStore();
      for (final p in TargetPlatform.values) {
        final config = DesktopShellConfig(store: store, platform: p);
        expect(config.isDesktop, isDesktopTarget(p));
      }
      expect(isDesktopTarget(TargetPlatform.macOS), isTrue);
      expect(isDesktopTarget(TargetPlatform.windows), isTrue);
      expect(isDesktopTarget(TargetPlatform.linux), isTrue);
      expect(isDesktopTarget(TargetPlatform.android), isFalse);
      expect(isDesktopTarget(TargetPlatform.iOS), isFalse);
      expect(isDesktopTarget(TargetPlatform.fuchsia), isFalse);
    });
  });

  test('initDesktopShell accepts injected APIs and runs startup', () async {
    final store = InMemoryKeyValueStore();
    final window = FakeWindowApi();
    final controller = await initDesktopShell(
      DesktopShellConfig(store: store, platform: TargetPlatform.linux),
      window: window,
      tray: FakeTrayApi(),
      screen: FakeScreenApi(),
    );
    expect(controller.isActive, isTrue);
    expect(window.visible, isTrue);
    controller.dispose();
    expect(window.handler, isNull);
  });
  for (final failDetach in [false, true]) {
    test(
      'window startup restores native close after failure (detach failure: $failDetach)',
      () async {
        final config = DesktopShellConfig(
          store: InMemoryKeyValueStore(),
          platform: TargetPlatform.linux,
        );
        final window = _FailingStartupWindow(failDetach: failDetach);
        Future<DesktopShellController> open() => initDesktopShell(
          config,
          window: window,
          tray: FakeTrayApi(),
          screen: FakeScreenApi(),
        );

        await expectLater(open(), throwsA(same(window.startupError)));
        expect(window.handler, isNull);
        expect(window.preventClose, isFalse);
        final recovered = await open();
        addTearDown(recovered.dispose);
        expect(recovered.isActive, isTrue);
        expect(window.handler, same(recovered));
        expect(window.preventClose, isTrue);
      },
    );
  }
}
