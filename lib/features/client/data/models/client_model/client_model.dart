import 'package:bookie_buddy_shared/core/features/client/domain/entities/client_entity/client_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'client_model.freezed.dart';
part 'client_model.g.dart';

dynamic _readName(Map json, String key) =>
    json[key] ?? json['client_name'] ?? 'Unknown';

/// The raw (non-E.164) number, as text; only a fallback when the E.164
/// field is missing. Some responses prefix the key with `client_`.
Object? _readRawPhone(Map json, String key) =>
    (json[key] ?? json['client_$key'])?.toString();

/// An empty E.164 field counts as missing.
Object? _readE164(Map json, String key) {
  final value = json[key] as String?;
  return value == null || value.isEmpty ? null : value;
}

@freezed
abstract class ClientModel with _$ClientModel {
  const factory ClientModel({
    @JsonKey(name: 'id', includeToJson: false) int? id,
    @JsonKey(name: 'name', readValue: _readName) required String name,
    @JsonKey(name: 'phone_1', readValue: _readRawPhone) String? phone1,
    @JsonKey(name: 'phone_2', readValue: _readRawPhone) String? phone2,
    @JsonKey(name: 'phone_1_e164', readValue: _readE164) String? phone1E164,
    @JsonKey(name: 'phone_2_e164', readValue: _readE164) String? phone2E164,
    @JsonKey(name: 'gst_number') String? gstNumber,
  }) = _ClientModel;

  factory ClientModel.fromJson(Map<String, dynamic> json) =>
      _$ClientModelFromJson(json);
}

extension ClientModelMapper on ClientModel {
  // ClientEntity.phone1/phone2 are E.164 (as on mobile); the raw numbers
  // are only used when a response has no E.164 field.
  ClientEntity toEntity() => ClientEntity(
    id: id,
    name: name,
    phone1: phone1E164 ?? phone1 ?? '',
    phone2: phone2E164 ?? phone2,
    gstNumber: gstNumber,
  );
}
