import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:morsecq/lifecycle/background_task_api.dart';

/// Leave through the same transitions Flutter receives from the platform.
/// Restore foreground state even if the lifecycle barrier never completes.
Future<T> whileBackgrounded<T>(
  WidgetTester tester,
  Future<T> Function() observe,
) async {
  for (final state in [
    AppLifecycleState.inactive,
    AppLifecycleState.hidden,
    AppLifecycleState.paused,
  ]) {
    tester.binding.handleAppLifecycleStateChanged(state);
  }
  try {
    return await observe();
  } finally {
    for (final state in [
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
  }
}

typedef BackgroundRelease<T> = ({T snapshot, bool usedNativeToken});

/// Observe the release boundary after the app's background save. Platforms
/// without a native task receive a synthetic token to expose the same point.
final class ObservedBackgroundTask<T> implements BackgroundTaskApi {
  ObservedBackgroundTask(this._inner, this._readOnRelease);

  final BackgroundTaskApi _inner;
  final T Function() _readOnRelease;
  final _released = Completer<BackgroundRelease<T>>();
  static const _noNativeTask = -1;

  Future<BackgroundRelease<T>> released() =>
      _released.future.timeout(const Duration(seconds: 30));

  @override
  Future<int> begin() async => await _inner.begin() ?? _noNativeTask;

  @override
  Future<void> end(int token) async {
    if (_released.isCompleted) {
      await _endNativeTask(token);
      return;
    }
    _released.complete(_snapshotAndRelease(token));
  }

  Future<BackgroundRelease<T>> _snapshotAndRelease(int token) async {
    try {
      return (
        snapshot: _readOnRelease(),
        usedNativeToken: token != _noNativeTask,
      );
    } finally {
      await _endNativeTask(token);
    }
  }

  Future<void> _endNativeTask(int token) async {
    if (token != _noNativeTask) await _inner.end(token);
  }
}
