import 'package:bookie_buddy_shared/core/core/common/entities/additional_charge_request_entity/additional_charge_request_entity.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/booking_status_enums.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/payment_method_enums.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_other_details_entity/booking_other_details_entity.dart';
import 'package:bookie_buddy_shared/core/features/client/domain/entities/client_request_entity/client_request_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_payment_request_entity/booking_payment_request_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_schedule_entity/booking_schedule_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_variant_entity/booking_variant_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/document_file_entity/document_file_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking_create_entity.freezed.dart';

/// A new booking, as the create form collects it. Which optional parts to
/// fill (e.g. the security paid date only for a past booked date) is decided
/// by the form; the model only maps this to the API.
@freezed
abstract class BookingCreateEntity with _$BookingCreateEntity {
  const BookingCreateEntity._();

  const factory BookingCreateEntity({
    required BookingScheduleEntity schedule,

    /// Set for a booking recorded for a past day; null means today.
    DateTime? bookedDate,

    /// An existing client, or [newClient] to create one (E.164 phones).
    int? clientId,
    ClientRequestEntity? newClient,
    @Default('') String clientAddress,
    required int staffId,
    required List<BookingVariantEntity> variants,
    @Default([]) List<AdditionalChargeRequestEntity> additionalCharges,

    /// Absolute amount — a percentage discount is resolved by the form.
    @Default(0) int discountAmount,

    /// The advance, one entry per account; empty when no advance is paid.
    @Default([]) List<BookingPaymentRequestEntity> advancePayments,
    BookingSecurityEntity? security,
    @Default(PurchaseMode.normal) PurchaseMode purchaseMode,
    required DeliveryStatus deliveryStatus,
    BookingOtherDetailsEntity? otherDetails,
    String? description,
    @Default(false) bool sendInvoice,
    bool? isTaxApplied,
    @Default([]) List<DocumentFileEntity> documents,
  }) = _BookingCreateEntity;

  /// The advance total across [advancePayments].
  int get advanceAmount =>
      advancePayments.fold(0, (sum, payment) => sum + payment.amount);
}

/// The security deposit of a new booking.
@freezed
abstract class BookingSecurityEntity with _$BookingSecurityEntity {
  const factory BookingSecurityEntity({
    required int amount,
    required bool isPaid,

    /// When it was paid; only for a past booked date.
    DateTime? paidDate,

    /// The account it was paid into; only when paid.
    int? accountId,
  }) = _BookingSecurityEntity;
}
