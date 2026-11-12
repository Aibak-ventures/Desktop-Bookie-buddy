// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'additional_charge_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AdditionalChargeRequestModel _$AdditionalChargeRequestModelFromJson(
  Map<String, dynamic> json,
) => _AdditionalChargeRequestModel(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String,
  amount: (json['amount'] as num).toInt(),
);

Map<String, dynamic> _$AdditionalChargeRequestModelToJson(
  _AdditionalChargeRequestModel instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'name': instance.name,
  'amount': instance.amount,
};
