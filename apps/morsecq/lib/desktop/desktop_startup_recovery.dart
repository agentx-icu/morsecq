import 'package:flutter/material.dart';

import '../diagnostics/local_diagnostics.dart';
import '../i18n/l10n_extension.dart';
import '../i18n/locale_controller.dart';

/// Retryable startup screen shown before the app has access to its storage.
class DesktopStartupRecovery extends StatefulWidget {
  const DesktopStartupRecovery({
    super.key,
    required this.open,
    required this.onSecondary,
  });

  final Future<Widget?> Function() open;
  final VoidCallback onSecondary;

  @override
  State<DesktopStartupRecovery> createState() => _DesktopStartupRecoveryState();
}

class _DesktopStartupRecoveryState extends State<DesktopStartupRecovery> {
  Widget? _ready;
  bool _opening = false;

  Future<void> _retry() async {
    if (_opening) return;
    setState(() => _opening = true);
    try {
      final app = await widget.open();
      if (!mounted) return;
      if (app == null) {
        widget.onSecondary();
      } else {
        setState(() => _ready = app);
      }
    } on Object catch (error, stack) {
      LocalDiagnostics.capture(DiagnosticContext.desktopRead, error, stack);
      if (mounted) setState(() => _opening = false);
    }
  }

  @override
  Widget build(BuildContext context) =>
      _ready ??
      MaterialApp(
        debugShowCheckedModeBanner: false,
        localizationsDelegates: S.localizationsDelegates,
        supportedLocales: S.supportedLocales,
        localeListResolutionCallback: LocaleController.resolve,
        home: Scaffold(
          body: SafeArea(
            child: Center(
              child: _opening
                  ? const CircularProgressIndicator()
                  : Builder(
                      builder: (context) => SingleChildScrollView(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(context.s.learnStorageUnavailable),
                            const SizedBox(height: 16),
                            FilledButton(
                              onPressed: _retry,
                              child: Text(context.s.actionRetry),
                            ),
                          ],
                        ),
                      ),
                    ),
            ),
          ),
        ),
      );
}
