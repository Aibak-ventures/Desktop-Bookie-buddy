/// Days a date may be picked from, both included.
typedef SaveBookingDateRange = ({DateTime first, DateTime last});

/// What a date picker may offer: any day from [first] to [last], opening on
/// [initial] — the current value kept inside that range.
class SaveBookingDateBounds {
  SaveBookingDateBounds({
    required DateTime current,
    required this.first,
    required this.last,
  }) : initial = current.isBefore(first)
           ? first
           : current.isAfter(last)
           ? last
           : current;

  final DateTime initial;
  final DateTime first;
  final DateTime last;
}
