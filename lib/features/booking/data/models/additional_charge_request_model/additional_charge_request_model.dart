import 'package:bookie_buddy_shared/core/core/common/entities/additional_charge_request_entity/additional_charge_request_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'additional_charge_request_model.freezed.dart';
part 'additional_charge_request_model.g.dart';

/// An additional charge sent in a booking create/update request. `id` is
/// set for a charge that already exists on the booking; a new one has none.
/// (Responses use `AdditionalChargesModel`.)
@freezed
abstract class AdditionalChargeRequestModel
    with _$AdditionalChargeRequestModel {
  @JsonSerializable(includeIfNull: false)
  const factory AdditionalChargeRequestModel({
    @JsonKey(name: 'id') int? id,
    @JsonKey(name: 'name') required String name,
    @JsonKey(name: 'amount') required int amount,
  }) = _AdditionalChargeRequestModel;

  factory AdditionalChargeRequestModel.fromJson(Map<String, dynamic> json) =>
      _$AdditionalChargeRequestModelFromJson(json);

  factory AdditionalChargeRequestModel.fromEntity(
    AdditionalChargeRequestEntity entity,
  ) => AdditionalChargeRequestModel(
    id: entity.id,
    name: entity.name,
    amount: entity.amount,
  );
}
