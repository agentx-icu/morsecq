import 'dart:ui' show PlatformDispatcher;

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

/// XCTest starts Dart before the simulator's viewDidAppear enables semantics.
/// Present a view first so widget tests record the real semantics handle count.
void runIosXCTest(void Function() registerTests) {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    runApp(const SizedBox.shrink());
    final clock = Stopwatch()..start();
    while (!PlatformDispatcher.instance.semanticsEnabled &&
        clock.elapsed < const Duration(seconds: 30)) {
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
    expect(
      PlatformDispatcher.instance.semanticsEnabled,
      isTrue,
      reason: 'iOS simulator accessibility must be ready before testing',
    );
  });
  registerTests();
}
