import 'dart:async';

/// Tells every list of a record type what happened to a record.
///
/// Whoever saves a record calls [notify]; each list listens to [stream] and
/// updates itself, so neither side knows the other.
abstract class Changes<T> {
  final _controller = StreamController<T>.broadcast();

  Stream<T> get stream => _controller.stream;

  void notify(T change) => _controller.add(change);
}

/// A change that rows can't be updated for in place: lists reload.
abstract interface class ListsOutdated {}
