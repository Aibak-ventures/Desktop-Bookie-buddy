import 'package:bookie_buddy_shared/core/core/common/utils/date_time_extensions.dart';
import 'package:bookie_buddy_web/features/booking/data/models/additional_charge_request_model/additional_charge_request_model.dart';
import 'package:bookie_buddy_web/features/booking/data/models/booking_other_details_model/booking_other_details_model.dart';
import 'package:bookie_buddy_web/features/booking/data/models/booking_payment_request_model/booking_payment_request_model.dart';
import 'package:bookie_buddy_web/features/booking/data/models/booking_request_parts_model/booking_request_parts_model.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_create_entity/booking_create_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking_create_request_model.freezed.dart';
part 'booking_create_request_model.g.dart';

/// Wire shape of `POST booking` (create). Built only from a
/// [BookingCreateEntity] via [BookingCreateRequestModel.fromEntity]; sends
/// what the old create screen sent. `null` fields are left out; documents
/// travel separately (multipart, see the datasource).
@freezed
abstract class BookingCreateRequestModel with _$BookingCreateRequestModel {
  @JsonSerializable(includeIfNull: false, explicitToJson: true)
  const factory BookingCreateRequestModel({
    @JsonKey(name: 'pickup_date') required String pickupDate,
    @JsonKey(name: 'return_date') required String returnDate,
    @JsonKey(name: 'pickup_time') String? pickupTime,
    @JsonKey(name: 'return_time') String? returnTime,
    @JsonKey(name: 'cooling_period_end') String? coolingPeriodEnd,
    @JsonKey(name: 'cooling_period_type') String? coolingPeriodType,
    @JsonKey(name: 'booked_date') String? bookedDate,
    @JsonKey(name: 'client_id') int? clientId,
    @JsonKey(name: 'client') BookingClientRequestModel? client,
    @JsonKey(name: 'client_address') @Default('') String clientAddress,
    @JsonKey(name: 'staff_id') required int staffId,
    @JsonKey(name: 'variants')
    required List<BookingVariantRequestModel> variants,
    @JsonKey(name: 'additional_charges')
    List<AdditionalChargeRequestModel>? additionalCharges,
    @JsonKey(name: 'discount_amount') required int discountAmount,
    @JsonKey(name: 'advance_amount') int? advanceAmount,
    @JsonKey(name: 'payments') List<BookingPaymentRequestModel>? payments,
    @JsonKey(name: 'security_amount') int? securityAmount,
    @JsonKey(name: 'security_amount_is_paid') bool? isSecurityPaid,
    @JsonKey(name: 'security_paid_at') String? securityPaidAt,
    @JsonKey(name: 'security_account_id') int? securityAccountId,
    @JsonKey(name: 'purchase_mode') String? purchaseMode,
    @JsonKey(name: 'delivery_status') String? deliveryStatus,
    @JsonKey(name: 'details') BookingOtherDetailsModel? otherDetails,
    @JsonKey(name: 'description') String? description,
    @JsonKey(name: 'send_invoice') @Default(false) bool sendInvoice,
    @JsonKey(name: 'apply_tax') bool? isTaxApplied,
  }) = _BookingCreateRequestModel;

  factory BookingCreateRequestModel.fromJson(Map<String, dynamic> json) =>
      _$BookingCreateRequestModelFromJson(json);

  factory BookingCreateRequestModel.fromEntity(BookingCreateEntity entity) {
    final schedule = entity.schedule;
    // Create sends a cooling period only when it has days (update also
    // sends 0 — kept as each old screen did).
    final hasCooling = schedule.coolingPeriodDays > 0;
    final security = entity.security;
    final hasSecurity = security != null && security.amount > 0;
    final payments = entity.advancePayments;
    return BookingCreateRequestModel(
      pickupDate: schedule.pickupDateTime,
      returnDate: schedule.returnDateTime,
      pickupTime: schedule.pickupTime?.hhmm,
      returnTime: schedule.returnTime?.hhmm,
      coolingPeriodEnd: hasCooling ? schedule.coolingEndDateTime : null,
      coolingPeriodType: hasCooling ? schedule.coolingPeriodMode.value : null,
      bookedDate: entity.bookedDate?.format(),
      clientId: entity.clientId,
      client: entity.newClient == null
          ? null
          : BookingClientRequestModel.fromEntity(entity.newClient!),
      clientAddress: entity.clientAddress,
      staffId: entity.staffId,
      variants: entity.variants
          .map(BookingVariantRequestModel.fromEntity)
          .toList(),
      additionalCharges: entity.additionalCharges.isEmpty
          ? null
          : entity.additionalCharges
                .map(AdditionalChargeRequestModel.fromEntity)
                .toList(),
      discountAmount: entity.discountAmount,
      advanceAmount: payments.isEmpty ? null : entity.advanceAmount,
      payments: payments.isEmpty
          ? null
          : payments.map(BookingPaymentRequestModel.fromEntity).toList(),
      // A new booking without a deposit sends none (0 means no deposit).
      securityAmount: hasSecurity ? security.amount : null,
      isSecurityPaid: hasSecurity ? security.isPaid : null,
      securityPaidAt: hasSecurity && security.isPaid
          ? security.paidDate?.format()
          : null,
      securityAccountId: hasSecurity && security.isPaid
          ? security.accountId
          : null,
      purchaseMode: entity.purchaseMode.value,
      deliveryStatus: entity.deliveryStatus.value,
      otherDetails: entity.otherDetails?.toModel(),
      description: entity.description,
      sendInvoice: entity.sendInvoice,
      isTaxApplied: entity.isTaxApplied,
    );
  }
}
