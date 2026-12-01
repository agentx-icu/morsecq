import 'dart:async';
import 'dart:ui' show AppExitResponse;
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import '../desktop/desktop_shell_controller.dart';
import '../diagnostics/local_diagnostics.dart';
import '../i18n/locale_controller.dart';
import '../i18n/strings_resolver.dart';
import '../lifecycle/background_task_api.dart';

/// Saves local preferences and learning data when backgrounding or quitting.
final class AppServices with WidgetsBindingObserver {
  AppServices({
    required LocaleController locale,
    required this.flush,
    this.desktopShell,
    this.onExitSaveFailure,
    BackgroundTaskApi? backgroundTasks,
  }) : strings = StringsResolver(locale),
       _background = backgroundTasks ?? const NoopBackgroundTaskApi();
  final Future<void> Function() flush;
  final DesktopShellController? desktopShell;
  final VoidCallback? onExitSaveFailure;
  final StringsResolver strings;
  final BackgroundTaskApi _background;
  static const _activation = MethodChannel('morsecq/desktop_activation');
  bool _started = false;
  bool _flushing = false;
  bool _flushAgain = false;
  void start() {
    if (_started) return;
    _started = true;
    WidgetsBinding.instance.addObserver(this);
    strings.addListener(_onStringsChanged);
    desktopShell?.addBeforeQuitListener(_flushBeforeQuit);
    _onStringsChanged();
    if (desktopShell != null) {
      _activation.setMethodCallHandler((call) async {
        if (call.method == 'showWindow') await desktopShell!.showWindow();
      });
    }
  }

  void _onStringsChanged() => desktopShell?.updateStrings(strings.s);
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.hidden ||
        state == AppLifecycleState.paused) {
      unawaited(_flushInBackground());
    }
  }

  // A request arriving during a save may follow newer writes that the running
  // barrier does not cover, so it schedules one more barrier.
  Future<void> _flushInBackground() async {
    if (_flushing) {
      _flushAgain = true;
      return;
    }
    _flushing = true;
    int? token;
    try {
      token = await _background.begin();
      do {
        _flushAgain = false;
        try {
          await flush();
        } on Object catch (error) {
          LocalDiagnostics.report(DiagnosticContext.learningSave, error);
        }
      } while (_flushAgain);
    } finally {
      // The save barrier has drained. A new lifecycle event needs its own
      // grace period even if the platform is still acknowledging this end.
      _flushing = false;
      if (token != null) await _background.end(token);
    }
  }

  Future<void> _flushBeforeQuit() async {
    try {
      await flush().timeout(const Duration(seconds: 5));
    } on Object {
      onExitSaveFailure?.call();
      rethrow;
    }
  }

  @override
  Future<AppExitResponse> didRequestAppExit() async {
    try {
      await Future.wait([
        flush(),
        if (desktopShell != null) desktopShell!.persistWindowState(),
      ]).timeout(const Duration(seconds: 5));
      return AppExitResponse.exit;
    } on Object catch (error) {
      LocalDiagnostics.report(DiagnosticContext.applicationExitSave, error);
      onExitSaveFailure?.call();
      return AppExitResponse.cancel;
    }
  }

  void dispose() {
    if (desktopShell != null) _activation.setMethodCallHandler(null);
    WidgetsBinding.instance.removeObserver(this);
    desktopShell?.removeBeforeQuitListener(_flushBeforeQuit);
    strings.removeListener(_onStringsChanged);
    strings.dispose();
  }
}
