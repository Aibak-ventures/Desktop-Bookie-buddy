import 'package:bookie_buddy_shared/core/features/client/domain/entities/client_request_entity/client_request_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_schedule_entity/booking_schedule_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_variant_entity/booking_variant_entity.dart';
import 'package:bookie_buddy_web/utils/extensions/list_extensions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'old_booking_create_entity.freezed.dart';

/// A past booking entered after the fact. It is saved as already returned
/// and completed, and fully paid into [accountId]; it can only be deleted
/// afterwards. No times, cooling period, deposit, charges or documents.
@freezed
abstract class OldBookingCreateEntity with _$OldBookingCreateEntity {
  const OldBookingCreateEntity._();

  const factory OldBookingCreateEntity({
    /// Pickup and return dates only.
    required BookingScheduleEntity schedule,

    /// When it was booked, if before today; null means today.
    DateTime? bookedDate,

    /// An existing client, or [newClient] to create one (E.164 phones).
    int? clientId,
    ClientRequestEntity? newClient,
    @Default('') String clientAddress,

    /// Optional for an old booking.
    int? staffId,
    required List<BookingVariantEntity> variants,

    /// Absolute amount.
    @Default(0) int discountAmount,

    /// The tax as the user typed it for this record (not computed from the
    /// shop's tax settings); added after the discount.
    @Default(0) int taxAmount,

    /// The account the whole amount was paid into.
    required int accountId,
    String? description,
  }) = _OldBookingCreateEntity;

  /// Σ line totals − discount + tax: what was paid.
  int get totalAmount =>
      variants.sum((v) => v.lineAmount) - discountAmount + taxAmount;
}
