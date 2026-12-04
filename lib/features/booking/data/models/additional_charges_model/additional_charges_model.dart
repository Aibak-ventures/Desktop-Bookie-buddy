import 'package:bookie_buddy_shared/core/core/common/entities/additional_charges_entity/additional_charges_entity.dart';
import 'package:bookie_buddy_web/utils/extensions/string_extensions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'additional_charges_model.freezed.dart';
part 'additional_charges_model.g.dart';

@freezed
abstract class AdditionalChargesModel with _$AdditionalChargesModel {
  const factory AdditionalChargesModel({
    @JsonKey(name: 'id', includeIfNull: false) int? id,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'amount', fromJson: StringNumberX.toIntFromString)
    int? amount,
  }) = _AdditionalChargesModel;

  factory AdditionalChargesModel.fromJson(Map<String, dynamic> json) =>
      _$AdditionalChargesModelFromJson(json);
}

extension AdditionalChargesModelMapper on AdditionalChargesModel {
  AdditionalChargesEntity toEntity() =>
      AdditionalChargesEntity(id: id, name: name, amount: amount);
}

extension AdditionalChargesEntityMapper on AdditionalChargesEntity {
  AdditionalChargesModel toModel() =>
      AdditionalChargesModel(id: id, name: name, amount: amount);
}
