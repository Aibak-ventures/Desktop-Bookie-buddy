import 'package:bookie_buddy_web/features/booking/domain/entities/booking_report_request_entity/booking_report_request_entity.dart';
import 'package:bookie_buddy_web/utils/extensions/date_time_extensions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking_report_request_model.freezed.dart';
part 'booking_report_request_model.g.dart';

@freezed
abstract class BookingReportRequestModel with _$BookingReportRequestModel {
  @JsonSerializable(includeIfNull: false)
  const factory BookingReportRequestModel({
    @JsonKey(name: 'platform') @Default('desktop') String platform,
    @JsonKey(name: 'status') required String status,
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'end_date') String? endDate,
    @JsonKey(name: 'purchase_mode') String? purchaseMode,
  }) = _BookingReportRequestModel;

  factory BookingReportRequestModel.fromJson(Map<String, dynamic> json) =>
      _$BookingReportRequestModelFromJson(json);

  /// Dates are sent as `dd-MM-yyyy`.
  factory BookingReportRequestModel.fromEntity(
    BookingReportRequestEntity entity,
  ) => BookingReportRequestModel(
    status: entity.status.value,
    startDate: entity.startDate?.format(),
    endDate: entity.endDate?.format(),
    purchaseMode: entity.purchaseMode?.value,
  );
}
