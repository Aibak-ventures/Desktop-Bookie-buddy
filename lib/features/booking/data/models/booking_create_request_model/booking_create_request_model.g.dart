// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_create_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BookingCreateRequestModel _$BookingCreateRequestModelFromJson(
  Map<String, dynamic> json,
) => _BookingCreateRequestModel(
  pickupDate: json['pickup_date'] as String,
  returnDate: json['return_date'] as String,
  pickupTime: json['pickup_time'] as String?,
  returnTime: json['return_time'] as String?,
  coolingPeriodEnd: json['cooling_period_end'] as String?,
  coolingPeriodType: json['cooling_period_type'] as String?,
  bookedDate: json['booked_date'] as String?,
  clientId: (json['client_id'] as num?)?.toInt(),
  client: json['client'] == null
      ? null
      : BookingClientRequestModel.fromJson(
          json['client'] as Map<String, dynamic>,
        ),
  clientAddress: json['client_address'] as String? ?? '',
  staffId: (json['staff_id'] as num).toInt(),
  variants: (json['variants'] as List<dynamic>)
      .map(
        (e) => BookingVariantRequestModel.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  additionalCharges: (json['additional_charges'] as List<dynamic>?)
      ?.map(
        (e) => AdditionalChargeRequestModel.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  discountAmount: (json['discount_amount'] as num).toInt(),
  advanceAmount: (json['advance_amount'] as num?)?.toInt(),
  payments: (json['payments'] as List<dynamic>?)
      ?.map(
        (e) => BookingPaymentRequestModel.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  securityAmount: (json['security_amount'] as num?)?.toInt(),
  isSecurityPaid: json['security_amount_is_paid'] as bool?,
  securityPaidAt: json['security_paid_at'] as String?,
  securityAccountId: (json['security_account_id'] as num?)?.toInt(),
  purchaseMode: json['purchase_mode'] as String?,
  deliveryStatus: json['delivery_status'] as String?,
  otherDetails: json['details'] == null
      ? null
      : BookingOtherDetailsModel.fromJson(
          json['details'] as Map<String, dynamic>,
        ),
  description: json['description'] as String?,
  sendInvoice: json['send_invoice'] as bool? ?? false,
  isTaxApplied: json['apply_tax'] as bool?,
);

Map<String, dynamic> _$BookingCreateRequestModelToJson(
  _BookingCreateRequestModel instance,
) => <String, dynamic>{
  'pickup_date': instance.pickupDate,
  'return_date': instance.returnDate,
  'pickup_time': ?instance.pickupTime,
  'return_time': ?instance.returnTime,
  'cooling_period_end': ?instance.coolingPeriodEnd,
  'cooling_period_type': ?instance.coolingPeriodType,
  'booked_date': ?instance.bookedDate,
  'client_id': ?instance.clientId,
  'client': ?instance.client?.toJson(),
  'client_address': instance.clientAddress,
  'staff_id': instance.staffId,
  'variants': instance.variants.map((e) => e.toJson()).toList(),
  'additional_charges': ?instance.additionalCharges
      ?.map((e) => e.toJson())
      .toList(),
  'discount_amount': instance.discountAmount,
  'advance_amount': ?instance.advanceAmount,
  'payments': ?instance.payments?.map((e) => e.toJson()).toList(),
  'security_amount': ?instance.securityAmount,
  'security_amount_is_paid': ?instance.isSecurityPaid,
  'security_paid_at': ?instance.securityPaidAt,
  'security_account_id': ?instance.securityAccountId,
  'purchase_mode': ?instance.purchaseMode,
  'delivery_status': ?instance.deliveryStatus,
  'details': ?instance.otherDetails?.toJson(),
  'description': ?instance.description,
  'send_invoice': instance.sendInvoice,
  'apply_tax': ?instance.isTaxApplied,
};
