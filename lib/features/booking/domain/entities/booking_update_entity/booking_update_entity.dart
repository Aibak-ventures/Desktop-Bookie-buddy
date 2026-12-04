import 'package:bookie_buddy_shared/core/core/common/entities/additional_charge_request_entity/additional_charge_request_entity.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/booking_status_enums.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/payment_method_enums.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_other_details_entity/booking_other_details_entity.dart';
import 'package:bookie_buddy_shared/core/features/client/domain/entities/client_request_entity/client_request_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_schedule_entity/booking_schedule_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_variant_entity/booking_variant_entity.dart';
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
    /// Dates, times and cooling period — always sent together.
    BookingScheduleEntity? schedule,

    /// `false` when only the cooling settings changed: the backend then gets
    /// `return_date` (+ times + cooling) but not `pickup_date`.
    @Default(true) bool includePickupDate,

    /// Sent as one object whenever any part of the client changed.
    ClientRequestEntity? client,

    /// `client_address`; sent even when empty (clears it).
    String? clientAddress,
    int? staffId,
    BookingAmountsUpdateEntity? amounts,
    int? securityAccountId,
    List<BookingVariantEntity>? variants,
    List<AdditionalChargeRequestEntity>? additionalCharges,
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
