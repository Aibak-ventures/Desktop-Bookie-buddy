/// Where a paginated list is: whether its next page is loading, and which one
/// that is.
typedef PagingPosition = ({bool isPaginating, Object? nextPage});

extension PagingPositionX on PagingPosition? {
  /// Whether the next page failed between this and [current]: loading it ended
  /// without moving on.
  ///
  /// Screens that load more by themselves until the viewport is full must not
  /// do so after a failure, or they retry forever while offline.
  bool hasFailedIn(PagingPosition? current) =>
      this != null &&
      this!.isPaginating &&
      current == (isPaginating: false, nextPage: this!.nextPage);
}
