import 'package:bookie_buddy_shared/core/core/constants/enums/cooling_period_mode_enum.dart';

/// Cooling-period date math, pure Dart — usable from entities, models and
/// presentation alike. Callers decide *when* a cooling period applies (e.g.
/// the UI hides it at 0 days, the edit payload still sends it).
///
/// TODO(order-refactor): move to `bookie_buddy_shared` next to
/// `CoolingPeriodModeX` once the order refactor is verified.
extension CoolingPeriodDatesX on CoolingPeriodMode {
  /// The cooling boundary day: [days] after [returnDate] ("after" mode) or
  /// [days] before [pickupDate] ("before" mode).
  DateTime boundaryDate({
    required DateTime pickupDate,
    required DateTime returnDate,
    required int days,
  }) => isAfter
      ? returnDate.add(Duration(days: days))
      : pickupDate.subtract(Duration(days: days));

  /// Inverse of [boundaryDate]: the number of cooling days a stored boundary
  /// represents (the API returns only the boundary, not the day count).
  int daysFromBoundary({
    required DateTime pickupDate,
    required DateTime returnDate,
    required DateTime boundary,
  }) => isBefore
      ? pickupDate.difference(boundary).inDays.abs()
      : boundary.difference(returnDate).inDays.abs();
}
