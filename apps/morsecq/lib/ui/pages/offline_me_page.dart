import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../i18n/l10n_extension.dart';
import '../../i18n/language_settings_tile.dart';
import '../../training/training_controller_host.dart';
import '../../desktop/desktop_shell_controller.dart';
import '../../diagnostics/local_diagnostics.dart';
import '../common/app_bar_title.dart';
import '../settings/settings_routes.dart';
import '../common/settings_body.dart';
import '../appearance/appearance_page.dart';
import '../common/feedback.dart';
import '../keying/key_setup_page.dart';
import '../legal/legal_pages.dart';

/// Me in the offline build (all platforms): settings for the local
/// learning profile. No identity, account, connection or chat entries exist.
class OfflineMePage extends StatelessWidget {
  const OfflineMePage({super.key});
  static String title(S s) => s.navMe;

  Future<void> _clear(BuildContext context) async {
    final S s = context.s;
    final TrainingControllerHost controller = context
        .read<TrainingControllerHost>();
    var clearing = false;
    var failed = false;
    final cleared = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) {
          final colors = Theme.of(context).colorScheme;
          return PopScope(
            canPop: !clearing,
            child: ScrollingAlertDialog(
              title: Text(failed ? s.offlineClearFailed : s.offlineClearData),
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (failed) ...[
                    Text(
                      s.offlineClearPartial,
                      style: TextStyle(color: colors.error),
                    ),
                    const SizedBox(height: 12),
                  ],
                  Text(s.offlineClearScope),
                  const SizedBox(height: 12),
                  Text(s.offlineClearKeeps),
                  if (clearing) ...[
                    const SizedBox(height: 16),
                    const LinearProgressIndicator(),
                  ],
                ],
              ),
              actions: [
                TextButton(
                  onPressed: clearing
                      ? null
                      : () => Navigator.of(dialogContext).pop(),
                  child: Text(s.actionCancel),
                ),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: colors.error,
                    foregroundColor: colors.onError,
                  ),
                  onPressed: clearing
                      ? null
                      : () async {
                          if (clearing) return;
                          setDialogState(() => clearing = true);
                          try {
                            await controller.clear();
                          } on Object {
                            if (dialogContext.mounted) {
                              setDialogState(() {
                                failed = true;
                                clearing = false;
                              });
                            }
                            return;
                          }
                          if (dialogContext.mounted) {
                            Navigator.of(dialogContext).pop(true);
                          }
                        },
                  child: Text(
                    failed ? s.offlineClearRetry : s.guestClearConfirm,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
    if (cleared == true && context.mounted) {
      showSnack(context, s.offlineCleared);
    }
  }

  @override
  Widget build(BuildContext context) {
    final S s = context.s;
    final ThemeData theme = Theme.of(context);
    final desktop = context.watch<DesktopShellController?>();
    Widget header(String label) => Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 4, left: 16),
      child: Text(
        label,
        style: theme.textTheme.titleSmall?.copyWith(
          color: theme.colorScheme.primary,
        ),
      ),
    );
    return Scaffold(
      appBar: AppBar(title: AppBarTitle(s.navMe)),
      body: SettingsBody(
        maxWidth: 640,
        children: [
          header(s.accountSectionTraining),
          ListTile(
            key: const ValueKey('offline-training-defaults'),
            leading: const Icon(Icons.tune),
            title: Text(s.accountTrainingDefaults),
            subtitle: Text(s.accountTrainingDefaultsSubtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () =>
                Navigator.of(context).pushNamed(kTrainingSettingsRoute),
          ),
          ListTile(
            key: const ValueKey('offline-keys'),
            leading: const Icon(Icons.keyboard_outlined),
            title: Text(s.keysTitle),
            subtitle: Text(s.keysMeSubtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => KeySetupPage.open(context),
          ),
          const LanguageSettingsTile(),
          if (desktop != null && desktop.isActive)
            SwitchListTile(
              key: const ValueKey('desktop-close-to-tray'),
              title: Text(s.desktopCloseToTray),
              subtitle: Text(s.desktopCloseToTrayDescription),
              secondary: const Icon(Icons.desktop_windows_outlined),
              value: desktop.closeToTray,
              onChanged: (value) => unawaited(desktop.setCloseToTray(value)),
            ),
          ListTile(
            leading: const Icon(Icons.palette_outlined),
            title: Text(s.appearanceTitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => AppearancePage.open(context),
          ),
          ListTile(
            key: const ValueKey('offline-clear'),
            leading: const Icon(Icons.delete_outline),
            title: Text(s.offlineClearData),
            subtitle: Text(s.offlineClearDataBody),
            onTap: () => unawaited(_clear(context)),
          ),
          header(s.accountSectionPrivacy),
          const LegalLinksSection(),
          header(s.accountSectionAbout),
          ListTile(
            leading: const Icon(Icons.bug_report_outlined),
            title: Text(s.diagnosticsCopy),
            onTap: () async {
              final text = await LocalDiagnostics.read();
              if (context.mounted) {
                await copyToClipboard(
                  context,
                  text,
                  confirmation: s.diagnosticsCopied,
                );
              }
            },
          ),
          ListTile(
            leading: const Icon(Icons.gavel_outlined),
            title: Text(s.accountAboutLicence),
            subtitle: Text(s.accountAboutLicenceValue),
          ),
          ListTile(
            leading: const Icon(Icons.code),
            title: Text(s.accountAboutSource),
            subtitle: const Text(kAboutSourceUrl),
            trailing: const Icon(Icons.copy, size: 18),
            onTap: () => copyToClipboard(
              context,
              kAboutSourceUrl,
              confirmation: s.accountAboutSourceCopied,
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
