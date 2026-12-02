import 'package:bookie_buddy_shared/core/core/common/entities/additional_charge_request_entity/additional_charge_request_entity.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/booking_status_enums.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/payment_method_enums.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_other_details_entity/booking_other_details_entity.dart';
import 'package:bookie_buddy_shared/core/features/client/domain/entities/client_request_entity/client_request_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_create_entity/booking_create_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_payment_request_entity/booking_payment_request_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_schedule_entity/booking_schedule_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_variant_entity/booking_variant_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/document_file_entity/document_file_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'save_booking_form_values.freezed.dart';

/// Everything the booking form currently describes, as one comparable
/// snapshot: it drives the discard check and the edit diff, and both the
/// create and the update request are built from it.
///
/// Unlike sales, neither booking request fits this role — the create
/// request needs a staff member (the form may have none yet) and the update
/// request has no advance, booked date or tax toggle — so the snapshot is
/// its own class, made of the same entities.
@freezed
abstract class SaveBookingFormValues with _$SaveBookingFormValues {
  const factory SaveBookingFormValues({
    required BookingScheduleEntity schedule,

    /// Days added by hand (create).
    required int extraDays,

    /// Only a past booked date (create).
    DateTime? bookedDate,

    /// The client's fields; `id` is set while linked to a saved client.
    required ClientRequestEntity client,
    required String clientAddress,
    int? staffId,

    /// Priced for the current rental days.
    required List<BookingVariantEntity> variants,
    required List<AdditionalChargeRequestEntity> additionalCharges,

    /// Absolute amount (a percentage is already resolved).
    required int discountAmount,

    /// The advance typed (create), and the payments it makes.
    required int advanceAmount,
    required List<BookingPaymentRequestEntity> advancePayments,

    /// Amount 0 means no deposit.
    required BookingSecurityEntity security,
    required PurchaseMode purchaseMode,
    required DeliveryStatus deliveryStatus,

    /// Every shown field as typed (see `SaveBookingOtherDetailsController`).
    required BookingOtherDetailsEntity otherDetails,
    required String description,
    required List<DocumentFileEntity> documents,
    required bool sendInvoice,

    /// Only while the tax toggle is shown.
    bool? isTaxApplied,
  }) = _SaveBookingFormValues;
}
