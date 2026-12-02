// Real-device rotation: an isolated app rotated portrait <-> landscape
// through the platform. Desktop has no rotation, so the E2E desktop run
// skips it; run it on an iOS simulator / Android emulator or a phone.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:morsecq/ui/learn/receive/receive_drill_screen.dart';
import 'package:morsecq/ui/reference/reference_screen.dart';

import 'support/app_walk.dart';
import 'support/scene_walk.dart';
import 'support/shot_harness.dart';

final bool _mobile = Platform.isIOS || Platform.isAndroid;

bool _landscape(WidgetTester tester) {
  final size = tester.view.physicalSize;
  return size.width > size.height;
}

/// Asks the platform for [orientation] and waits until the window really
/// turned (an orientation request is not a guarantee).
Future<void> _rotate(WidgetTester tester, {required bool landscape}) async {
  await SystemChrome.setPreferredOrientations(
    landscape
        ? const [DeviceOrientation.landscapeLeft]
        : const [DeviceOrientation.portraitUp],
  );
  final deadline = DateTime.now().add(const Duration(seconds: 15));
  while (_landscape(tester) != landscape && DateTime.now().isBefore(deadline)) {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    await tester.pump();
  }
  expect(
    _landscape(tester),
    landscape,
    reason:
        'the window did not rotate to ${landscape ? 'landscape' : 'portrait'}',
  );
  await settle(tester, extra: const Duration(milliseconds: 500));
  expect(tester.takeException(), isNull);
}

EditableText _field(WidgetTester tester, Finder field) =>
    tester.widget<EditableText>(
      find.descendant(of: field, matching: find.byType(EditableText)),
    );

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('rotation keeps the tab, typed text, focus and the drill', (
    tester,
  ) async {
    addTearDown(() => SystemChrome.setPreferredOrientations(const []));
    final app = await IsolatedApp.create(binding, 'morsecq_rotation_');
    await app.launch(tester, key: 'rotation');
    await _rotate(tester, landscape: false);

    // Reference tab with a search typed in.
    await selectTab(tester, ShellTab.reference);
    final search = find.byKey(ReferenceScreen.searchFieldKey);
    await typeInto(tester, search, 'CQ');
    for (final landscape in [true, false]) {
      await _rotate(tester, landscape: landscape);
      expect(find.byType(ReferenceScreen), findsOneWidget);
      expect(_field(tester, search).controller.text, 'CQ');
      expect(_field(tester, search).focusNode.hasPrimaryFocus, isTrue);
    }

    // A receive drill with an answer being typed.
    FocusManager.instance.primaryFocus?.unfocus();
    await selectTab(tester, ShellTab.learn);
    await tapHittable(
      tester,
      find.byKey(const ValueKey('placement-skip-intro')),
      'explicit lesson challenge',
    );
    expect(find.byType(ReceiveDrillScreen), findsOneWidget);
    final answer = find.descendant(
      of: find.byType(ReceiveDrillScreen),
      matching: find.byType(TextField),
    );
    await typeInto(tester, answer, 'KM');
    for (final landscape in [true, false]) {
      await _rotate(tester, landscape: landscape);
      expect(find.byType(ReceiveDrillScreen), findsOneWidget);
      expect(_field(tester, answer).controller.text, 'KM');
      expect(_field(tester, answer).focusNode.hasPrimaryFocus, isTrue);
    }
    await app.quit(tester);
  }, skip: !_mobile);
}
