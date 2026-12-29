import 'package:bookie_buddy_shared/core/core/common/utils/date_time_extensions.dart';
import 'package:bookie_buddy_web/features/booking/data/models/additional_charge_request_model/additional_charge_request_model.dart';
import 'package:bookie_buddy_web/features/booking/data/models/booking_request_parts_model/booking_request_parts_model.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_update_entity/booking_update_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking_update_request_model.freezed.dart';
part 'booking_update_request_model.g.dart';

/// Wire shape of `PATCH booking` (partial update). Built from a
/// [BookingUpdateEntity] via [BookingUpdateRequestModel.fromEntity], or via
/// [BookingUpdateRequestModel.securityPaidStatus]; all JSON keys and date/time
/// formats for this endpoint live here.
///
/// `null` fields are left out of [toJson], so only what the entity sets is
/// sent. `details` and documents are not part of this JSON — the repository
/// sends them separately (see `BookingRepositoryImpl.updateBooking`).
@freezed
abstract class BookingUpdateRequestModel with _$BookingUpdateRequestModel {
  @JsonSerializable(includeIfNull: false, explicitToJson: true)
  const factory BookingUpdateRequestModel({
    @JsonKey(name: 'pickup_date') String? pickupDate,
    @JsonKey(name: 'return_date') String? returnDate,
    @JsonKey(name: 'pickup_time') String? pickupTime,
    @JsonKey(name: 'return_time') String? returnTime,
    @JsonKey(name: 'cooling_period_end') String? coolingPeriodEnd,
    @JsonKey(name: 'cooling_period_type') String? coolingPeriodType,
    @JsonKey(name: 'client') BookingClientRequestModel? client,
    @JsonKey(name: 'client_address') String? clientAddress,
    @JsonKey(name: 'staff_id') int? staffId,
    @JsonKey(name: 'security_amount') int? securityAmount,
    @JsonKey(name: 'security_amount_is_paid') bool? isSecurityPaid,
    @JsonKey(name: 'security_paid_at') String? securityPaidAt,
    @JsonKey(name: 'discount_amount') int? discountAmount,
    @JsonKey(name: 'security_account_id') int? securityAccountId,
    @JsonKey(name: 'variants') List<BookingVariantRequestModel>? variants,
    @JsonKey(name: 'additional_charges')
    List<AdditionalChargeRequestModel>? additionalCharges,
    @JsonKey(name: 'purchase_mode') String? purchaseMode,
    @JsonKey(name: 'delivery_status') String? deliveryStatus,
    @JsonKey(name: 'description') String? description,
    @JsonKey(name: 'send_invoice') bool? sendInvoice,
  }) = _BookingUpdateRequestModel;

  factory BookingUpdateRequestModel.fromJson(Map<String, dynamic> json) =>
      _$BookingUpdateRequestModelFromJson(json);

  factory BookingUpdateRequestModel.securityPaidStatus({
    required bool isPaid,
    int? accountId,
    DateTime? paidDate,
  }) => BookingUpdateRequestModel(
    isSecurityPaid: isPaid,
    securityAccountId: accountId,
    securityPaidAt: paidDate?.format(),
  );

  factory BookingUpdateRequestModel.fromEntity(BookingUpdateEntity entity) {
    final schedule = entity.schedule;
    final amounts = entity.amounts;
    final coolingEnd = schedule?.coolingEndDateTime;
    return BookingUpdateRequestModel(
      pickupDate: entity.includePickupDate ? schedule?.pickupDateTime : null,
      returnDate: schedule?.returnDateTime,
      pickupTime: schedule?.pickupTime?.hhmm,
      returnTime: schedule?.returnTime?.hhmm,
      coolingPeriodEnd: coolingEnd,
      coolingPeriodType: coolingEnd == null
          ? null
          : schedule!.coolingPeriodMode.value,
      client: entity.client == null
          ? null
          : BookingClientRequestModel.fromEntity(entity.client!),
      clientAddress: entity.clientAddress,
      staffId: entity.staffId,
      securityAmount: amounts?.securityAmount,
      // Only meaningful when there is a deposit.
      isSecurityPaid: (amounts?.securityAmount ?? 0) > 0
          ? amounts?.isSecurityPaid
          : null,
      securityPaidAt: amounts?.securityPaidDate?.format(),
      discountAmount: amounts?.discountAmount,
      securityAccountId: entity.securityAccountId,
      variants: entity.variants
          ?.map(BookingVariantRequestModel.fromEntity)
          .toList(),
      additionalCharges: entity.additionalCharges
          ?.map(AdditionalChargeRequestModel.fromEntity)
          .toList(),
      purchaseMode: entity.purchaseMode?.value,
      deliveryStatus: entity.deliveryStatus?.value,
      description: entity.description,
      sendInvoice: entity.sendInvoice ? true : null,
    );
  }
}
