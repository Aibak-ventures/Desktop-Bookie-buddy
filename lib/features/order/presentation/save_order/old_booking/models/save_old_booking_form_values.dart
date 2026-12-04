import 'package:bookie_buddy_shared/core/features/client/domain/entities/client_request_entity/client_request_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_schedule_entity/booking_schedule_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_variant_entity/booking_variant_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'save_old_booking_form_values.freezed.dart';

/// Everything the old-booking form currently describes, as one comparable
/// snapshot: it drives the discard check, and the request is built from
/// it. Its own class (not `OldBookingCreateEntity`) because the form may
/// have no account yet.
@freezed
abstract class SaveOldBookingFormValues with _$SaveOldBookingFormValues {
  const factory SaveOldBookingFormValues({
    required BookingScheduleEntity schedule,

    /// Days added by hand.
    required int extraDays,

    /// Only a past one; null means today.
    DateTime? bookedDate,
    required ClientRequestEntity client,
    required String clientAddress,
    int? staffId,
    required List<BookingVariantEntity> variants,
    required int discountAmount,

    /// As typed (not calculated).
    required int taxAmount,
    int? accountId,
    required String description,
  }) = _SaveOldBookingFormValues;
}
