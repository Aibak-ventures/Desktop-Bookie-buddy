// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_variant_conflict_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductVariantConflictModel _$ProductVariantConflictModelFromJson(
  Map<String, dynamic> json,
) => _ProductVariantConflictModel(
  bookingId: (json['booking_id'] as num).toInt(),
  shopBookingId: json['shop_booking_id'] as String?,
  pickupAt: json['pickup_at'] as String?,
  returnAt: json['return_at'] as String?,
  blockedUntil: json['blocked_until'] as String?,
  quantity: (json['quantity'] as num?)?.toInt() ?? 0,
  deliveryStatus: json['delivery_status'] as String?,
  clientName: json['client_name'] as String?,
);

Map<String, dynamic> _$ProductVariantConflictModelToJson(
  _ProductVariantConflictModel instance,
) => <String, dynamic>{
  'booking_id': instance.bookingId,
  'shop_booking_id': instance.shopBookingId,
  'pickup_at': instance.pickupAt,
  'return_at': instance.returnAt,
  'blocked_until': instance.blockedUntil,
  'quantity': instance.quantity,
  'delivery_status': instance.deliveryStatus,
  'client_name': instance.clientName,
};
