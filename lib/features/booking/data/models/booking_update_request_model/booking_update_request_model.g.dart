// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_update_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BookingUpdateRequestModel _$BookingUpdateRequestModelFromJson(
  Map<String, dynamic> json,
) => _BookingUpdateRequestModel(
  pickupDate: json['pickup_date'] as String?,
  returnDate: json['return_date'] as String?,
  pickupTime: json['pickup_time'] as String?,
  returnTime: json['return_time'] as String?,
  coolingPeriodEnd: json['cooling_period_end'] as String?,
  coolingPeriodType: json['cooling_period_type'] as String?,
  client: json['client'] == null
      ? null
      : BookingClientUpdateModel.fromJson(
          json['client'] as Map<String, dynamic>,
        ),
  clientAddress: json['client_address'] as String?,
  staffId: (json['staff_id'] as num?)?.toInt(),
  securityAmount: (json['security_amount'] as num?)?.toInt(),
  isSecurityPaid: json['security_amount_is_paid'] as bool?,
  securityPaidAt: json['security_paid_at'] as String?,
  discountAmount: (json['discount_amount'] as num?)?.toInt(),
  securityAccountId: (json['security_account_id'] as num?)?.toInt(),
  variants: (json['variants'] as List<dynamic>?)
      ?.map(
        (e) => BookingVariantUpdateModel.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  additionalCharges: (json['additional_charges'] as List<dynamic>?)
      ?.map((e) => BookingChargeUpdateModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  purchaseMode: json['purchase_mode'] as String?,
  deliveryStatus: json['delivery_status'] as String?,
  description: json['description'] as String?,
  sendInvoice: json['send_invoice'] as bool?,
);

Map<String, dynamic> _$BookingUpdateRequestModelToJson(
  _BookingUpdateRequestModel instance,
) => <String, dynamic>{
  'pickup_date': ?instance.pickupDate,
  'return_date': ?instance.returnDate,
  'pickup_time': ?instance.pickupTime,
  'return_time': ?instance.returnTime,
  'cooling_period_end': ?instance.coolingPeriodEnd,
  'cooling_period_type': ?instance.coolingPeriodType,
  'client': ?instance.client?.toJson(),
  'client_address': ?instance.clientAddress,
  'staff_id': ?instance.staffId,
  'security_amount': ?instance.securityAmount,
  'security_amount_is_paid': ?instance.isSecurityPaid,
  'security_paid_at': ?instance.securityPaidAt,
  'discount_amount': ?instance.discountAmount,
  'security_account_id': ?instance.securityAccountId,
  'variants': ?instance.variants?.map((e) => e.toJson()).toList(),
  'additional_charges': ?instance.additionalCharges
      ?.map((e) => e.toJson())
      .toList(),
  'purchase_mode': ?instance.purchaseMode,
  'delivery_status': ?instance.deliveryStatus,
  'description': ?instance.description,
  'send_invoice': ?instance.sendInvoice,
};

_BookingClientUpdateModel _$BookingClientUpdateModelFromJson(
  Map<String, dynamic> json,
) => _BookingClientUpdateModel(
  id: (json['id'] as num?)?.toInt(),
  name: json['client_name'] as String?,
  phone1E164: json['phone_1_e164'] as String?,
  phone2E164: json['phone_2_e164'] as String?,
);

Map<String, dynamic> _$BookingClientUpdateModelToJson(
  _BookingClientUpdateModel instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'client_name': ?instance.name,
  'phone_1_e164': ?instance.phone1E164,
  'phone_2_e164': ?instance.phone2E164,
};

_BookingVariantUpdateModel _$BookingVariantUpdateModelFromJson(
  Map<String, dynamic> json,
) => _BookingVariantUpdateModel(
  id: (json['id'] as num).toInt(),
  quantity: (json['quantity'] as num).toInt(),
  amount: (json['amount'] as num).toInt(),
  measurements: json['measurements'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$BookingVariantUpdateModelToJson(
  _BookingVariantUpdateModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'quantity': instance.quantity,
  'amount': instance.amount,
  'measurements': ?instance.measurements,
};

_BookingChargeUpdateModel _$BookingChargeUpdateModelFromJson(
  Map<String, dynamic> json,
) => _BookingChargeUpdateModel(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  amount: (json['amount'] as num?)?.toInt(),
);

Map<String, dynamic> _$BookingChargeUpdateModelToJson(
  _BookingChargeUpdateModel instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'name': ?instance.name,
  'amount': ?instance.amount,
};
