import 'package:bookie_buddy_shared/core/core/constants/enums/booking_status_enums.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_variant_conflict_entity/product_variant_conflict_entity.dart';
import 'package:bookie_buddy_web/utils/extensions/string_extensions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_variant_conflict_model.freezed.dart';
part 'product_variant_conflict_model.g.dart';

/// One entry of a variant's `conflicts` in the availability check.
@freezed
abstract class ProductVariantConflictModel with _$ProductVariantConflictModel {
  const factory ProductVariantConflictModel({
    @JsonKey(name: 'booking_id') required int bookingId,
    @JsonKey(name: 'shop_booking_id') String? shopBookingId,

    /// `dd-MM-yyyy HH:mm:ss`, like the other three dates.
    @JsonKey(name: 'pickup_at') String? pickupAt,
    @JsonKey(name: 'return_at') String? returnAt,
    @JsonKey(name: 'blocked_until') String? blockedUntil,
    @JsonKey(name: 'quantity') @Default(0) int quantity,
    @JsonKey(name: 'delivery_status') String? deliveryStatus,
    @JsonKey(name: 'client_name') String? clientName,
  }) = _ProductVariantConflictModel;

  factory ProductVariantConflictModel.fromJson(Map<String, dynamic> json) =>
      _$ProductVariantConflictModelFromJson(json);
}

extension ProductVariantConflictModelMapper on ProductVariantConflictModel {
  ProductVariantConflictEntity toEntity() => ProductVariantConflictEntity(
    bookingId: bookingId,
    invoiceId: shopBookingId?.toDisplayInvoiceId,
    pickupAt: pickupAt?.tryParseToDateTime(),
    returnAt: returnAt?.tryParseToDateTime(),
    blockedUntil: blockedUntil?.tryParseToDateTime(),
    quantity: quantity,
    deliveryStatus: deliveryStatus == null
        ? null
        : DeliveryStatus.fromJson(deliveryStatus),
    clientName: clientName,
  );
}
