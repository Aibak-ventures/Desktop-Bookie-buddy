// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_request_parts_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BookingClientRequestModel _$BookingClientRequestModelFromJson(
  Map<String, dynamic> json,
) => _BookingClientRequestModel(
  id: (json['id'] as num?)?.toInt(),
  name: json['client_name'] as String?,
  phone1E164: json['phone_1_e164'] as String?,
  phone2E164: json['phone_2_e164'] as String?,
  gstNumber: json['gst_number'] as String?,
);

Map<String, dynamic> _$BookingClientRequestModelToJson(
  _BookingClientRequestModel instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'client_name': ?instance.name,
  'phone_1_e164': ?instance.phone1E164,
  'phone_2_e164': ?instance.phone2E164,
  'gst_number': ?instance.gstNumber,
};

_BookingVariantRequestModel _$BookingVariantRequestModelFromJson(
  Map<String, dynamic> json,
) => _BookingVariantRequestModel(
  id: (json['id'] as num).toInt(),
  quantity: (json['quantity'] as num).toInt(),
  amount: (json['amount'] as num).toInt(),
  measurements: json['measurements'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$BookingVariantRequestModelToJson(
  _BookingVariantRequestModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'quantity': instance.quantity,
  'amount': instance.amount,
  'measurements': ?instance.measurements,
};
