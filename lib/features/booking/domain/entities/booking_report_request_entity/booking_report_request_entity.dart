import 'package:bookie_buddy_shared/core/core/constants/enums/payment_method_enums.dart';
import 'package:bookie_buddy_web/core/constants/enums/booking_list_filter_enum.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking_report_request_entity.freezed.dart';

/// Filters for the booking PDF report export.
@freezed
abstract class BookingReportRequestEntity with _$BookingReportRequestEntity {
  const factory BookingReportRequestEntity({
    required BookingListFilter status,
    DateTime? startDate,
    DateTime? endDate,
    PurchaseMode? purchaseMode,
  }) = _BookingReportRequestEntity;
}
