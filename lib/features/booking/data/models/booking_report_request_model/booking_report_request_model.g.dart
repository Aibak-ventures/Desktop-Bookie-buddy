// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_report_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BookingReportRequestModel _$BookingReportRequestModelFromJson(
  Map<String, dynamic> json,
) => _BookingReportRequestModel(
  platform: json['platform'] as String? ?? 'desktop',
  status: json['status'] as String,
  startDate: json['start_date'] as String?,
  endDate: json['end_date'] as String?,
  purchaseMode: json['purchase_mode'] as String?,
);

Map<String, dynamic> _$BookingReportRequestModelToJson(
  _BookingReportRequestModel instance,
) => <String, dynamic>{
  'platform': instance.platform,
  'status': instance.status,
  'start_date': ?instance.startDate,
  'end_date': ?instance.endDate,
  'purchase_mode': ?instance.purchaseMode,
};
