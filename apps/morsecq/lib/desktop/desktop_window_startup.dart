import 'dart:ui' show Size;

import 'window_api.dart';
import 'window_bounds.dart';

Future<void> openDesktopWindow(
  WindowApi window, {
  required WindowEventHandler handler,
  required String title,
  required Size minimumSize,
  required WindowBounds bounds,
}) async {
  try {
    window.setEventHandler(handler);
    // Intercept close so the desktop shell can persist its state before exit.
    await window.setPreventClose(true);
    await window.waitUntilReadyToShow(
      title: title,
      minimumSize: minimumSize,
      size: bounds.rect.size,
    );
    await window.setBounds(bounds.rect);
    await window.show();
    await window.focus();
    if (bounds.maximized) await window.maximize();
  } on Object {
    // Both operations are attempted so the startup recovery page can close.
    // Cleanup errors must not replace the error that prevented startup.
    try {
      window.setEventHandler(null);
    } on Object {
      // Still restore the native close behavior.
    }
    try {
      await window.setPreventClose(false);
    } on Object {
      // Keep the original startup exception.
    }
    rethrow;
  }
}
