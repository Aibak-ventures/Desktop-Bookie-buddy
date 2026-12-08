import 'dart:async';

import 'package:bookie_buddy_web/core/common/changes/changes.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Keeps the rows a bloc or cubit lists up to date with [Changes]. [S] is its
/// state, [C] the change type.
///
/// Call [listenToChanges] in the constructor, pass each change to
/// [applyChange], and implement [stateAfter] and [reloadList].
/// Paginated lists also use [loadNextPage], and clear [havePagesShifted] when
/// they start again from page 1.
mixin ListChangesMixin<S, C> on BlocBase<S> {
  StreamSubscription<C>? _changesSubscription;

  /// Whether a record changed since the last page was loaded. Rows that left
  /// the list move later ones up a page, so the next page alone would skip
  /// some.
  @protected
  bool havePagesShifted = false;

  /// The state with its rows after [change], or `null` if no rows are loaded.
  @protected
  S? stateAfter(C change);

  /// Loads what is on screen again; does nothing if the list was never opened.
  @protected
  void reloadList();

  @protected
  void listenToChanges(Changes<C> changes, void Function(C change) onChange) =>
      _changesSubscription = changes.stream.listen(onChange);

  /// Updates the rows in place, or reloads them if that is not possible.
  @protected
  void applyChange(C change, void Function(S state) emit) {
    havePagesShifted = true;
    final updated = change is ListsOutdated ? null : stateAfter(change);
    updated == null ? reloadList() : emit(updated);
  }

  /// Loads the next page, and before it the previous one again if rows may
  /// have moved onto it. [load] gets how many pages to go back: 0 or 1.
  @protected
  Future<List<P>> loadNextPage<P>(
    Future<P> Function(int pagesBack) load,
  ) async {
    final needsPrevious = havePagesShifted;
    havePagesShifted = false;
    try {
      return [if (needsPrevious) await load(1), await load(0)];
    } catch (_) {
      havePagesShifted = true;
      rethrow;
    }
  }

  @override
  Future<void> close() async {
    await _changesSubscription?.cancel();
    return super.close();
  }
}
