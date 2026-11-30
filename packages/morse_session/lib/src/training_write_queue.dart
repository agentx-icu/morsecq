/// Orders writes across the progress, settings, and document stores.
final class TrainingWriteQueue {
  Future<void> _tail = Future<void>.value();
  final _errors = <Object, (Object, StackTrace)>{};
  final _retries = <Object, Future<void> Function()>{};
  Future<void>? _publication;

  Future<void> get settled => _tail;
  bool get publicationPending => _publication != null;

  Future<void> waitForPublication() async {
    var pending = _publication;
    while (pending != null) {
      await pending;
      pending = _publication;
    }
  }

  /// Waits to publish a change until its snapshot is on disk. Mutations
  /// that derive a new progress snapshot wait on this same barrier.
  /// A rejected change leaves any earlier unsaved state and its error intact.
  Future<void> saveAndPublish(
    Object store,
    Future<void> Function() save,
    void Function() publish,
  ) async {
    final written = _tail.then((_) async {
      await save();
      _errors.remove(store);
      _retries.remove(store);
      publish();
    });
    late final Future<void> barrier;
    barrier = written.then<void>((_) {}, onError: (Object _) {}).whenComplete(
      () {
        if (identical(_publication, barrier)) _publication = null;
      },
    );
    _publication = _tail = barrier;
    await written;
    await barrier;
  }

  bool failed(Object store) => _errors.containsKey(store);

  void throwIfFailed() {
    if (_errors.isEmpty) return;
    final (error, stack) = _errors.values.first;
    Error.throwWithStackTrace(error, stack);
  }

  Future<void> retryFailures() {
    if (_retries.isEmpty) return Future<void>.value();
    final pending = Map.of(_retries);
    return _tail = _tail.then((_) async {
      for (final MapEntry(key: store, value: operation) in pending.entries) {
        // A newer write or deletion can supersede the operation.
        if (!identical(_retries[store], operation)) continue;
        try {
          await operation();
          _retries.remove(store);
          _errors.remove(store);
        } on Object catch (error, stack) {
          _errors[store] = (error, stack);
        }
      }
    });
  }

  Future<void> add(
    Object store,
    Future<void> Function() operation, {
    bool retryOnFlush = false,
  }) {
    final result = _tail.then((_) => operation());
    _tail = result.then<void>(
      (_) {
        _errors.remove(store);
        _retries.remove(store);
      },
      onError: (Object error, StackTrace stack) {
        _errors[store] = (error, stack);
        if (retryOnFlush) {
          _retries[store] = operation;
        } else {
          _retries.remove(store);
        }
      },
    );
    return result;
  }
}
