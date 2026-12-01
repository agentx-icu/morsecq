import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:morsecq/desktop/desktop_startup_recovery.dart';
import 'package:morsecq/l10n/generated/s_en.dart';

void main() {
  testWidgets(
    'desktop startup retries until it can own its support directory',
    (tester) async {
      final en = SEn();
      const app = Text('opened app');
      final available = Completer<Widget>();
      var attempts = 0;
      await tester.pumpWidget(
        DesktopStartupRecovery(
          open: () async {
            attempts++;
            if (attempts == 1) throw const FileSystemException('unavailable');
            return available.future;
          },
          onSecondary: () => fail('this process should acquire ownership'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text(en.learnStorageUnavailable), findsOneWidget);
      expect(find.byWidget(app), findsNothing);

      await tester.tap(find.text(en.actionRetry));
      await tester.pumpAndSettle();
      expect(find.text(en.learnStorageUnavailable), findsOneWidget);
      expect(find.byWidget(app), findsNothing);

      await tester.tap(find.text(en.actionRetry));
      await tester.pump();
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.byWidget(app), findsNothing);
      available.complete(const MaterialApp(home: app));
      await tester.pumpAndSettle();
      expect(attempts, 2);
      expect(find.byWidget(app), findsOneWidget);
      expect(find.text(en.learnStorageUnavailable), findsNothing);
    },
  );
}
