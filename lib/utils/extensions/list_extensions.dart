extension ListX<T> on List<T> {
  /// Returns the sum of all values returned by [selector] applied to each element in the list.
  /// If the list is empty, returns 0.
  N sum<N extends num>(N Function(T element) selector) {
    if (isEmpty) return 0 as N;
    return fold(0 as N, (pv, e) => (pv + selector(e)) as N);
  }

  /// A copy with every element that passes [test] replaced.
  List<T> replaceWhere(
    bool Function(T element) test,
    T Function(T element) replace,
  ) => [for (final e in this) test(e) ? replace(e) : e];

  /// A copy without the elements that pass [test].
  List<T> withoutWhere(bool Function(T element) test) => [
    for (final e in this)
      if (!test(e)) e,
  ];

  /// A copy with one element per [keyOf]: the last one, in the first one's
  /// place.
  List<T> uniqueBy(Object? Function(T element) keyOf) =>
      {for (final e in this) keyOf(e): e}.values.toList();
}

extension ListXNullable<T> on List<T>? {
  bool get isNullOrEmpty {
    if (this == null) return true;
    return this!.isEmpty;
  }

  bool get isNotNullOrEmpty => !isNullOrEmpty;

  T? firstWhereOrNull(bool Function(T element) test) {
    if (this == null) return null;
    for (final element in this!) {
      if (test(element)) return element;
    }
    return null;
  }
}
