// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'old_booking_create_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OldBookingCreateRequestModel _$OldBookingCreateRequestModelFromJson(
  Map<String, dynamic> json,
) => _OldBookingCreateRequestModel(
  pickupDate: json['pickup_date'] as String,
  returnDate: json['return_date'] as String,
  bookedDate: json['booked_date'] as String?,
  clientId: (json['client_id'] as num?)?.toInt(),
  client: json['client'] == null
      ? null
      : BookingClientRequestModel.fromJson(
          json['client'] as Map<String, dynamic>,
        ),
  clientAddress: json['client_address'] as String?,
  staffId: (json['staff_id'] as num?)?.toInt(),
  variants: (json['variants'] as List<dynamic>)
      .map(
        (e) => BookingVariantRequestModel.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  advanceAmount: (json['advance_amount'] as num).toInt(),
  discountAmount: (json['discount_amount'] as num?)?.toInt(),
  taxAmount: (json['tax_amount'] as num?)?.toInt(),
  accountId: (json['account_id'] as num).toInt(),
  deliveryStatus: json['delivery_status'] as String,
  bookingStatus: json['booking_status'] as String,
  description: json['description'] as String?,
  sendInvoice: json['send_invoice'] as bool? ?? false,
);

Map<String, dynamic> _$OldBookingCreateRequestModelToJson(
  _OldBookingCreateRequestModel instance,
) => <String, dynamic>{
  'pickup_date': instance.pickupDate,
  'return_date': instance.returnDate,
  'booked_date': ?instance.bookedDate,
  'client_id': ?instance.clientId,
  'client': ?instance.client?.toJson(),
  'client_address': ?instance.clientAddress,
  'staff_id': ?instance.staffId,
  'variants': instance.variants.map((e) => e.toJson()).toList(),
  'advance_amount': instance.advanceAmount,
  'discount_amount': ?instance.discountAmount,
  'tax_amount': ?instance.taxAmount,
  'account_id': instance.accountId,
  'delivery_status': instance.deliveryStatus,
  'booking_status': instance.bookingStatus,
  'description': ?instance.description,
  'send_invoice': instance.sendInvoice,
};
