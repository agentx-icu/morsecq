import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:morsecq/main.dart' as app;
import 'package:morsecq/ui/shell/app_shell.dart';
import 'package:morsecq/ui/learn/learn_home.dart';
import 'package:morse_trainer/morse_trainer.dart';
import 'package:morsecq/ui/learn/receive/receive_drill_screen.dart';
import 'package:morsecq/ui/reference/translator_screen.dart';
import 'package:morsecq/ui/stats/stats_screen.dart';
import 'package:morsecq/l10n/generated/s.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

import 'support/app_walk.dart';
import 'support/scene_walk.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('installation opens learning, drills, statistics and reference', (
    tester,
  ) async {
    final scratch = await Directory.systemTemp.createTemp('morsecq_startup_');
    final original = PathProviderPlatform.instance;
    PathProviderPlatform.instance = _ScratchSupport(scratch.path);
    addTearDown(() async {
      PathProviderPlatform.instance = original;
      await scratch.delete(recursive: true);
    });
    await app.launchMorseCq(
      onDesktopInstance: (instance) => addTearDown(instance.close),
    );
    final learn = find.byType(LearnHome);
    await waitFor(
      tester,
      () =>
          learn.evaluate().length == 1 &&
          tester.widget<LearnHome>(learn).controller.isLoaded,
      'a fresh installation opens Learn',
    );
    expect(find.byType(AppShell), findsOneWidget);
    final context = tester.element(find.byType(AppShell));
    final s = S.of(context);
    final home = tester.widget<LearnHome>(find.byType(LearnHome));
    expect(home.controller.learnerStage, LearnerStage.firstUse);
    expect(find.byKey(const ValueKey('start-here')), findsOneWidget);
    await tapHittable(
      tester,
      find.byKey(const ValueKey('placement-skip-intro')),
      'explicit lesson challenge',
    );
    expect(find.byType(ReceiveDrillScreen), findsOneWidget);
    await popIfCan(tester);
    await tapTooltip(tester, s.learnStatistics);
    expect(find.byType(StatsScreen), findsOneWidget);
    await popIfCan(tester);
    await selectTab(tester, ShellTab.reference);
    await tapTooltip(tester, s.referenceTranslatorTitle);
    expect(find.byType(TranslatorScreen), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    expect(tester.takeException(), isNull);
  });
}

final class _ScratchSupport extends PathProviderPlatform {
  _ScratchSupport(this.path);
  final String path;

  @override
  Future<String> getApplicationSupportPath() async => path;

  @override
  Future<String> getTemporaryPath() async => (await Directory(
    '$path${Platform.pathSeparator}tmp',
  ).create(recursive: true)).path;
}
