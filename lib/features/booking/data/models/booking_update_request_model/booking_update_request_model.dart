import 'package:bookie_buddy_shared/core/core/common/utils/date_time_extensions.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/cooling_period_mode_enum.dart';
import 'package:bookie_buddy_shared/core/core/constants/measurement_constants.dart';
import 'package:bookie_buddy_shared/core/features/booking/data/models/person_measurements_model/person_measurements_model.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_update_entity/booking_update_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking_update_request_model.freezed.dart';
part 'booking_update_request_model.g.dart';

/// Wire shape of `PATCH booking` (partial update). Built only from a
/// [BookingUpdateEntity] via [BookingUpdateRequestModel.fromEntity]; all
/// JSON keys and date/time formats for this endpoint live here.
///
/// `null` fields are left out of [toJson], so only what the entity sets is
/// sent. `details` and documents are not part of this JSON — the repository
/// sends them separately (see `BookingRepositoryImpl.updateBookingFields`).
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
    BookingClientUpdateModel? client,
    @JsonKey(name: 'client_address') String? clientAddress,
    @JsonKey(name: 'staff_id') int? staffId,
    @JsonKey(name: 'security_amount') int? securityAmount,
    @JsonKey(name: 'security_amount_is_paid') bool? isSecurityPaid,
    @JsonKey(name: 'security_paid_at') String? securityPaidAt,
    @JsonKey(name: 'discount_amount') int? discountAmount,
    @JsonKey(name: 'security_account_id') int? securityAccountId,
    List<BookingVariantUpdateModel>? variants,
    @JsonKey(name: 'additional_charges')
    List<BookingChargeUpdateModel>? additionalCharges,
    @JsonKey(name: 'purchase_mode') String? purchaseMode,
    @JsonKey(name: 'delivery_status') String? deliveryStatus,
    String? description,
    @JsonKey(name: 'send_invoice') bool? sendInvoice,
  }) = _BookingUpdateRequestModel;

  /// The backend's date-time shape: `dd-MM-yyyyTHH:mm:ss`.
  static String _dateTime(DateTime date, String time24) =>
      '${date.format()}T$time24';

  factory BookingUpdateRequestModel.fromJson(Map<String, dynamic> json) =>
      _$BookingUpdateRequestModelFromJson(json);

  factory BookingUpdateRequestModel.fromEntity(BookingUpdateEntity entity) {
    final schedule = entity.schedule;
    final amounts = entity.amounts;
    final client = entity.client;
    final coolingEnd = schedule?.coolingPeriodEndDate;
    return BookingUpdateRequestModel(
      // No picked time → start of day.
      pickupDate: schedule != null && schedule.includePickupDate
          ? _dateTime(
              schedule.pickupDate,
              schedule.pickupTime?.hhmmss ?? '00:00:00',
            )
          : null,
      // No picked time → end of day.
      returnDate: schedule == null
          ? null
          : _dateTime(
              schedule.returnDate,
              schedule.returnTime?.hhmmss ?? '23:59:00',
            ),
      pickupTime: schedule?.pickupTime?.hhmm,
      returnTime: schedule?.returnTime?.hhmm,
      coolingPeriodEnd: coolingEnd == null
          ? null
          : _dateTime(
              coolingEnd,
              schedule!.coolingPeriodMode.coolingBoundaryTime,
            ),
      coolingPeriodType: coolingEnd == null
          ? null
          : schedule!.coolingPeriodMode.value,
      client: client == null
          ? null
          : BookingClientUpdateModel(
              id: client.id,
              name: client.name,
              phone1E164: client.phone1,
              phone2E164: client.phone2,
            ),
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
          ?.map(
            (v) => BookingVariantUpdateModel(
              id: v.variantId,
              quantity: v.quantity,
              amount: v.lineAmount,
              measurements: v.peopleMeasurements.toMeasurementsJson(
                runningKilometers: v.runningKilometers,
              ),
            ),
          )
          .toList(),
      additionalCharges: entity.additionalCharges
          ?.map(
            (c) => BookingChargeUpdateModel(
              id: c.id,
              name: c.name,
              amount: c.amount,
            ),
          )
          .toList(),
      purchaseMode: entity.purchaseMode?.value,
      deliveryStatus: entity.deliveryStatus?.value,
      description: entity.description,
      sendInvoice: entity.sendInvoice ? true : null,
    );
  }
}

@freezed
abstract class BookingClientUpdateModel with _$BookingClientUpdateModel {
  @JsonSerializable(includeIfNull: false)
  const factory BookingClientUpdateModel({
    int? id,
    @JsonKey(name: 'client_name') String? name,
    @JsonKey(name: 'phone_1_e164') String? phone1E164,
    @JsonKey(name: 'phone_2_e164') String? phone2E164,
  }) = _BookingClientUpdateModel;

  factory BookingClientUpdateModel.fromJson(Map<String, dynamic> json) =>
      _$BookingClientUpdateModelFromJson(json);
}

@freezed
abstract class BookingVariantUpdateModel with _$BookingVariantUpdateModel {
  @JsonSerializable(includeIfNull: false)
  const factory BookingVariantUpdateModel({
    required int id,
    required int quantity,
    required int amount,
    @JsonKey(name: MeasurementConstants.jsonKey)
    Map<String, dynamic>? measurements,
  }) = _BookingVariantUpdateModel;

  factory BookingVariantUpdateModel.fromJson(Map<String, dynamic> json) =>
      _$BookingVariantUpdateModelFromJson(json);
}

@freezed
abstract class BookingChargeUpdateModel with _$BookingChargeUpdateModel {
  @JsonSerializable(includeIfNull: false)
  const factory BookingChargeUpdateModel({
    int? id,
    String? name,
    int? amount,
  }) = _BookingChargeUpdateModel;

  factory BookingChargeUpdateModel.fromJson(Map<String, dynamic> json) =>
      _$BookingChargeUpdateModelFromJson(json);
}
