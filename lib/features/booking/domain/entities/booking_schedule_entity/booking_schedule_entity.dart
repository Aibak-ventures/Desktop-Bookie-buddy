import 'package:bookie_buddy_shared/core/core/constants/enums/cooling_period_mode_enum.dart';
import 'package:bookie_buddy_web/core/common/entities/clock_time_entity/clock_time_entity.dart';
import 'package:bookie_buddy_web/utils/extensions/cooling_period_mode_extensions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking_schedule_entity.freezed.dart';

/// A booking's dates, optional times and cooling period. Used by both
/// create and update requests.
@freezed
abstract class BookingScheduleEntity with _$BookingScheduleEntity {
  const BookingScheduleEntity._();

  const factory BookingScheduleEntity({
    required DateTime pickupDate,
    required DateTime returnDate,
    ClockTimeEntity? pickupTime,
    ClockTimeEntity? returnTime,
    required int coolingPeriodDays,
    required CoolingPeriodMode coolingPeriodMode,
  }) = _BookingScheduleEntity;

  /// The cooling-period boundary day, or `null` when the cooling period is
  /// disabled (negative days). 0 days gives the return/pickup day itself.
  DateTime? get coolingPeriodEndDate => coolingPeriodDays < 0
      ? null
      : coolingPeriodMode.boundaryDate(
          pickupDate: pickupDate,
          returnDate: returnDate,
          days: coolingPeriodDays,
        );
}
