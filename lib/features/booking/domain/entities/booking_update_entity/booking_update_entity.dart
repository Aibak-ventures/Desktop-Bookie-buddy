import 'package:bookie_buddy_shared/core/core/common/entities/additional_charges_entity/additional_charges_entity.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/booking_status_enums.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/payment_method_enums.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_other_details_entity/booking_other_details_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/person_measurements_entity/person_measurements_entity.dart';
import 'package:bookie_buddy_web/core/common/entities/clock_time_entity/clock_time_entity.dart';
import 'package:bookie_buddy_web/core/constants/enums/shop_based_enums.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/document_file_entity/document_file_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking_update_entity.freezed.dart';

/// A partial update to an existing booking.
///
/// Every field is "send this" — `null` (or empty) means "leave unchanged".
/// *Which* fields to fill (only changed ones, plus the always-sent ones) is
/// decided by the edit form's diff, not here.
@freezed
abstract class BookingUpdateEntity with _$BookingUpdateEntity {
  const factory BookingUpdateEntity({
    BookingScheduleUpdateEntity? schedule,
    BookingClientUpdateEntity? client,
    int? staffId,
    BookingAmountsUpdateEntity? amounts,
    int? securityAccountId,
    List<BookingVariantUpdateEntity>? variants,
    List<AdditionalChargesEntity>? additionalCharges,
    PurchaseMode? purchaseMode,
    DeliveryStatus? deliveryStatus,
    String? description,
    @Default(false) bool sendInvoice,

    /// Only the changed `details` keys (locations, total product count…);
    /// the backend merges them into the stored details.
    BookingOtherDetailsEntity? otherDetails,
    @Default([]) List<DocumentFileEntity> newDocuments,
    @Default([]) List<String> removedDocumentUrls,
  }) = _BookingUpdateEntity;
}

/// Dates, times and cooling period — always sent together.
@freezed
abstract class BookingScheduleUpdateEntity with _$BookingScheduleUpdateEntity {
  const BookingScheduleUpdateEntity._();

  const factory BookingScheduleUpdateEntity({
    required DateTime pickupDate,
    required DateTime returnDate,
    ClockTimeEntity? pickupTime,
    ClockTimeEntity? returnTime,

    /// `false` when only the cooling settings changed: the backend then gets
    /// `return_date` (+ times + cooling) but not `pickup_date`.
    @Default(true) bool includePickupDate,
    required int coolingPeriodDays,
    required CoolingPeriodMode coolingPeriodMode,
  }) = _BookingScheduleUpdateEntity;

  /// The cooling-period boundary day: [coolingPeriodDays] after return
  /// ("after" mode) or before pickup ("before" mode). `null` when the
  /// cooling period is disabled (negative days).
  DateTime? get coolingPeriodEndDate {
    if (coolingPeriodDays < 0) return null;
    return coolingPeriodMode.isAfter
        ? returnDate.add(Duration(days: coolingPeriodDays))
        : pickupDate.subtract(Duration(days: coolingPeriodDays));
  }
}

/// The booking's client — sent as one object whenever any part changed.
@freezed
abstract class BookingClientUpdateEntity with _$BookingClientUpdateEntity {
  const factory BookingClientUpdateEntity({
    /// Existing client id, when one was picked from search.
    int? id,
    String? name,
    String? phone1E164,
    String? phone2E164,

    /// Sent even when empty (clears the address).
    @Default('') String address,
  }) = _BookingClientUpdateEntity;
}

/// Security deposit + discount — sent as one group.
@freezed
abstract class BookingAmountsUpdateEntity with _$BookingAmountsUpdateEntity {
  const factory BookingAmountsUpdateEntity({
    int? securityAmount,
    bool? isSecurityPaid,
    DateTime? securityPaidDate,

    /// Absolute amount — a percentage discount is resolved by the form.
    required int discountAmount,
  }) = _BookingAmountsUpdateEntity;
}

/// One product line of the booking.
@freezed
abstract class BookingVariantUpdateEntity with _$BookingVariantUpdateEntity {
  const factory BookingVariantUpdateEntity({
    required int variantId,
    required int quantity,

    /// Line total (unit price × quantity × day multiplier).
    required int lineAmount,
    @Default([]) List<PersonMeasurementsEntity> peopleMeasurements,
    String? runningKilometers,
  }) = _BookingVariantUpdateEntity;
}
