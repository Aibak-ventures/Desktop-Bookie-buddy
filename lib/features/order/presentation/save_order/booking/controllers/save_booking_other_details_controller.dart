import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_details_entity/booking_details_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_other_details_entity/booking_other_details_entity.dart';
import 'package:bookie_buddy_shared/core/utils/extensions/string_extensions.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_form_section.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:material_ui/material_ui.dart';

/// Service-specific booking details: the locations of vehicles and the
/// total product count of jewellery. (A vehicle's running kilometers belong
/// to its line, like measurements — see `OrderProductCartController`.)
///
/// A field counts only while its service is in the booking ([hasVehicles],
/// [hasTotalProductCount]); a hidden field's text is ignored.
///
/// Values = every shown field as typed (`''` / 0 when empty), so the edit
/// diff can tell a cleared field from an untouched one. [createDetails] and
/// [changesFrom] turn it into what each request sends.
class SaveBookingOtherDetailsController
    implements OrderFormSection<BookingOtherDetailsEntity> {
  SaveBookingOtherDetailsController({
    required this.hasVehicles,
    required this.hasTotalProductCount,
  });

  final bool Function() hasVehicles;
  final bool Function() hasTotalProductCount;

  final locationStart = TextEditingController();
  final locationFrom = TextEditingController();
  final locationTo = TextEditingController();
  final totalProductCount = TextEditingController();

  @override
  BookingOtherDetailsEntity get values {
    final vehicles = hasVehicles();
    return BookingOtherDetailsEntity(
      locationStart: vehicles ? locationStart.text.trim() : null,
      locationFrom: vehicles ? locationFrom.text.trim() : null,
      locationTo: vehicles ? locationTo.text.trim() : null,
      totalProductCount: hasTotalProductCount()
          ? totalProductCount.text.toIntOrDefault()
          : null,
    );
  }

  /// Create: only the filled fields, or `null` when none is.
  BookingOtherDetailsEntity? get createDetails {
    final now = values;
    final count = now.totalProductCount ?? 0;
    final details = BookingOtherDetailsEntity(
      locationStart: now.locationStart.trimmedOrNull,
      locationFrom: now.locationFrom.trimmedOrNull,
      locationTo: now.locationTo.trimmedOrNull,
      totalProductCount: count > 0 ? count : null,
    );
    return details == const BookingOtherDetailsEntity() ? null : details;
  }

  /// Edit: what changed since [before] (the backend merges it into the
  /// saved details), or `null` when nothing did. Only shown fields count. The three locations go
  /// together when any of them changed — a cleared one as `''`, which
  /// clears it.
  BookingOtherDetailsEntity? changesFrom(BookingOtherDetailsEntity before) {
    final now = values;
    // A hidden field (its service's lines were removed) is left as saved.
    final locationsChanged =
        hasVehicles() &&
        (now.locationStart != before.locationStart ||
            now.locationFrom != before.locationFrom ||
            now.locationTo != before.locationTo);
    final countChanged =
        hasTotalProductCount() &&
        now.totalProductCount != before.totalProductCount;
    if (!locationsChanged && !countChanged) return null;
    return BookingOtherDetailsEntity(
      locationStart: locationsChanged ? now.locationStart : null,
      locationFrom: locationsChanged ? now.locationFrom : null,
      locationTo: locationsChanged ? now.locationTo : null,
      totalProductCount: countChanged ? now.totalProductCount : null,
    );
  }

  /// Restores [booking]'s details.
  void prefill(BookingDetailsEntity booking) {
    final details = booking.otherDetails;
    locationStart.text = details.locationStart ?? '';
    locationFrom.text = details.locationFrom ?? '';
    locationTo.text = details.locationTo ?? '';
    final count = details.totalProductCount ?? 0;
    totalProductCount.text = count > 0 ? '$count' : '';
  }

  @override
  List<OrderFieldError> validate() => const [];

  @override
  void dispose() {
    for (final field in [
      locationStart,
      locationFrom,
      locationTo,
      totalProductCount,
    ]) {
      field.dispose();
    }
  }
}
