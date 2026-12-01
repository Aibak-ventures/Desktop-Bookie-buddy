// ignore_for_file: invalid_annotation_target

import 'package:bookie_buddy_shared/core/core/constants/enums/booking_status_enums.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/payment_method_enums.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_entity/booking_entity.dart';
import 'package:bookie_buddy_web/utils/extensions/string_extensions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking_model.freezed.dart';
part 'booking_model.g.dart';

dynamic _idCustomRead(Map json, String key) => json['id'] ?? json['booking_id'];

dynamic _clientCustomRead(Map json, String key) =>
    json[key] ?? json['client_name'] ?? json['tailor_name'];

dynamic _bookingStatusCustomRead(Map json, String key) =>
    json['booking_status'] ?? json['status'];

dynamic _bookedItemsCustomRead(Map json, String key) {
  // Handle both array format and string format
  if (json['booked_items'] != null) {
    return json['booked_items'];
  }
  if (json['products'] != null) {
    // Convert string to array
    return [json['products']];
  }
  return const [];
}

@freezed
abstract class BookingsModel with _$BookingsModel {
  const factory BookingsModel({
    @JsonKey(name: 'id', readValue: _idCustomRead) int? id,
    @JsonKey(
      name: 'client',
      defaultValue: 'Unknown',
      readValue: _clientCustomRead,
    )
    required String clientName,
    @JsonKey(
      name: 'booking_status',
      fromJson: BookingStatus.fromJson,
      toJson: BookingStatus.toJson,
      readValue: _bookingStatusCustomRead,
    )
    required BookingStatus bookingStatus,
    @JsonKey(name: 'booking_date') String? bookedDate,
    @JsonKey(name: 'pickup_date') String? pickupDate,
    @JsonKey(name: 'return_date') String? returnDate,
    @JsonKey(
      name: 'delivery_status',
      fromJson: DeliveryStatus.fromJson,
      toJson: DeliveryStatus.toJson,
      defaultValue: DeliveryStatus.booked,
    )
    required DeliveryStatus deliveryStatus,
    @JsonKey(
      name: 'payment_status',
      defaultValue: PaymentStatus.pending,
      fromJson: PaymentStatus.fromBool,
      toJson: PaymentStatus.toJson,
    )
    required PaymentStatus paymentStatus,
    @JsonKey(name: 'shop_booking_id') String? shopBookingId,
    @JsonKey(name: 'staff_name') String? staffName,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'booked_items', readValue: _bookedItemsCustomRead)
    @Default(const [])
    List<String> bookedItems,
    @JsonKey(name: 'type') String? type, // "booking" or "tailor_order"
  }) = _BookingsModel;

  factory BookingsModel.fromJson(Map<String, dynamic> json) =>
      _$BookingsModelFromJson(json);
}

extension BookingsModelMapper on BookingsModel {
  BookingEntity toEntity() => BookingEntity(
    id: id,
    clientName: clientName,
    bookingStatus: bookingStatus,
    bookedDate: bookedDate,
    pickupDate: pickupDate,
    returnDate: returnDate,
    deliveryStatus: deliveryStatus,
    paymentStatus: paymentStatus,
    shopBookingId: shopBookingId?.toDisplayInvoiceId,
    staffName: staffName,
    createdAt: createdAt,
    bookedItems: bookedItems,
    type: type,
  );
}
