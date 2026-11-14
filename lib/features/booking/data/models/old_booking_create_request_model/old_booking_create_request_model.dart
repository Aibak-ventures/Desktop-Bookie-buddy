import 'package:bookie_buddy_shared/core/core/common/utils/date_time_extensions.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/booking_status_enums.dart';
import 'package:bookie_buddy_web/features/booking/data/models/booking_request_parts_model/booking_request_parts_model.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/old_booking_create_entity/old_booking_create_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'old_booking_create_request_model.freezed.dart';
part 'old_booking_create_request_model.g.dart';

/// Wire shape of `POST old-bookings/`. Built only from an
/// [OldBookingCreateEntity] via [OldBookingCreateRequestModel.fromEntity];
/// sends what the old create screen's old-booking tab sent. `null` fields
/// are left out.
@freezed
abstract class OldBookingCreateRequestModel
    with _$OldBookingCreateRequestModel {
  @JsonSerializable(includeIfNull: false, explicitToJson: true)
  const factory OldBookingCreateRequestModel({
    @JsonKey(name: 'pickup_date') required String pickupDate,
    @JsonKey(name: 'return_date') required String returnDate,
    @JsonKey(name: 'booked_date') String? bookedDate,
    @JsonKey(name: 'client_id') int? clientId,
    @JsonKey(name: 'client') BookingClientRequestModel? client,
    @JsonKey(name: 'client_address') String? clientAddress,
    @JsonKey(name: 'staff_id') int? staffId,
    @JsonKey(name: 'variants')
    required List<BookingVariantRequestModel> variants,
    @JsonKey(name: 'advance_amount') required int advanceAmount,
    @JsonKey(name: 'discount_amount') int? discountAmount,
    @JsonKey(name: 'tax_amount') int? taxAmount,
    @JsonKey(name: 'account_id') required int accountId,
    @JsonKey(name: 'delivery_status') required String deliveryStatus,
    @JsonKey(name: 'booking_status') required String bookingStatus,
    @JsonKey(name: 'description') String? description,
    @JsonKey(name: 'send_invoice') @Default(false) bool sendInvoice,
  }) = _OldBookingCreateRequestModel;

  factory OldBookingCreateRequestModel.fromJson(Map<String, dynamic> json) =>
      _$OldBookingCreateRequestModelFromJson(json);

  factory OldBookingCreateRequestModel.fromEntity(
    OldBookingCreateEntity entity,
  ) => OldBookingCreateRequestModel(
    pickupDate: entity.schedule.pickupDateTime,
    returnDate: entity.schedule.returnDateTime,
    bookedDate: entity.bookedDate?.format(),
    clientId: entity.clientId,
    client: entity.newClient == null
        ? null
        : BookingClientRequestModel.fromEntity(entity.newClient!),
    clientAddress: entity.clientAddress.isEmpty ? null : entity.clientAddress,
    staffId: entity.staffId,
    variants: entity.variants
        .map(BookingVariantRequestModel.fromEntity)
        .toList(),
    // Paid in full.
    advanceAmount: entity.totalAmount,
    discountAmount: entity.discountAmount > 0 ? entity.discountAmount : null,
    taxAmount: entity.taxAmount > 0 ? entity.taxAmount : null,
    accountId: entity.accountId,
    // An old booking is always saved as returned and completed.
    deliveryStatus: DeliveryStatus.returned.value,
    bookingStatus: BookingStatus.completed.value,
    description: entity.description,
  );
}
