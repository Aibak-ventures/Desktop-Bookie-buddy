import 'package:bookie_buddy_shared/core/core/common/utils/date_time_extensions.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/cooling_period_mode_enum.dart';
import 'package:bookie_buddy_shared/core/core/constants/measurement_constants.dart';
import 'package:bookie_buddy_shared/core/features/booking/data/models/person_measurements_model/person_measurements_model.dart';
import 'package:bookie_buddy_shared/core/features/client/domain/entities/client_request_entity/client_request_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_schedule_entity/booking_schedule_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_variant_entity/booking_variant_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking_request_parts_model.freezed.dart';
part 'booking_request_parts_model.g.dart';

/// Wire pieces shared by the booking create and update requests.

@freezed
abstract class BookingClientRequestModel with _$BookingClientRequestModel {
  @JsonSerializable(includeIfNull: false)
  const factory BookingClientRequestModel({
    @JsonKey(name: 'id') int? id,
    @JsonKey(name: 'client_name') String? name,
    @JsonKey(name: 'phone_1_e164') String? phone1E164,
    @JsonKey(name: 'phone_2_e164') String? phone2E164,
    @JsonKey(name: 'gst_number') String? gstNumber,
  }) = _BookingClientRequestModel;

  factory BookingClientRequestModel.fromJson(Map<String, dynamic> json) =>
      _$BookingClientRequestModelFromJson(json);

  factory BookingClientRequestModel.fromEntity(ClientRequestEntity client) =>
      BookingClientRequestModel(
        id: client.id,
        name: client.name,
        phone1E164: client.phone1,
        phone2E164: client.phone2,
        gstNumber: client.gstNumber,
      );
}

@freezed
abstract class BookingVariantRequestModel with _$BookingVariantRequestModel {
  @JsonSerializable(includeIfNull: false)
  const factory BookingVariantRequestModel({
    @JsonKey(name: 'id') required int id,
    @JsonKey(name: 'quantity') required int quantity,
    @JsonKey(name: 'amount') required int amount,
    @JsonKey(name: MeasurementConstants.jsonKey)
    Map<String, dynamic>? measurements,
  }) = _BookingVariantRequestModel;

  factory BookingVariantRequestModel.fromJson(Map<String, dynamic> json) =>
      _$BookingVariantRequestModelFromJson(json);

  factory BookingVariantRequestModel.fromEntity(BookingVariantEntity v) =>
      BookingVariantRequestModel(
        id: v.variantId,
        quantity: v.quantity,
        amount: v.lineAmount,
        measurements: v.peopleMeasurements.toMeasurementsJson(
          runningKilometers: v.runningKilometers,
        ),
      );
}

/// The booking API's date-time strings for a [BookingScheduleEntity].
extension BookingScheduleJsonX on BookingScheduleEntity {
  /// The backend's date-time shape: `dd-MM-yyyyTHH:mm:ss`.
  static String _dateTime(DateTime date, String time24) =>
      '${date.format()}T$time24';

  /// No picked time → start of day.
  String get pickupDateTime =>
      _dateTime(pickupDate, pickupTime?.hhmmss ?? '00:00:00');

  /// No picked time → end of day.
  String get returnDateTime =>
      _dateTime(returnDate, returnTime?.hhmmss ?? '23:59:00');

  /// The cooling boundary at the mode's boundary time, or null when off.
  String? get coolingEndDateTime {
    final end = coolingPeriodEndDate;
    return end == null
        ? null
        : _dateTime(end, coolingPeriodMode.coolingBoundaryTime);
  }
}
