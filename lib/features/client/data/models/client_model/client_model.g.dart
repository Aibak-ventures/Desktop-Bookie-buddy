// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ClientModel _$ClientModelFromJson(Map<String, dynamic> json) => _ClientModel(
  id: (json['id'] as num?)?.toInt(),
  name: _readName(json, 'name') as String,
  phone1: _readRawPhone(json, 'phone_1') as String?,
  phone2: _readRawPhone(json, 'phone_2') as String?,
  phone1E164: _readE164(json, 'phone_1_e164') as String?,
  phone2E164: _readE164(json, 'phone_2_e164') as String?,
  gstNumber: json['gst_number'] as String?,
);

Map<String, dynamic> _$ClientModelToJson(_ClientModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'phone_1': instance.phone1,
      'phone_2': instance.phone2,
      'phone_1_e164': instance.phone1E164,
      'phone_2_e164': instance.phone2E164,
      'gst_number': instance.gstNumber,
    };
