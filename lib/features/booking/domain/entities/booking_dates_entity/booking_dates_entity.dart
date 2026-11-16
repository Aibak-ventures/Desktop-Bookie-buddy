import 'package:bookie_buddy_shared/core/core/constants/enums/cooling_period_mode_enum.dart';
import 'package:bookie_buddy_web/core/common/entities/clock_time_entity/clock_time_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_schedule_entity/booking_schedule_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking_dates_entity.freezed.dart';

/// Everything a booking form holds about dates, as one value: what
/// `BookingDateRules` reads and returns. Pure Dart.
@freezed
abstract class BookingDatesEntity with _$BookingDatesEntity {
  const BookingDatesEntity._();

  const factory BookingDatesEntity({
    required DateTime pickupDate,
    required DateTime returnDate,
    ClockTimeEntity? pickupTime,
    ClockTimeEntity? returnTime,
    @Default(0) int coolingDays,
    @Default(CoolingPeriodMode.after) CoolingPeriodMode coolingMode,

    /// Days added by hand on top of the dates.
    @Default(0) int extraDays,

    /// The booked date, when set (create: it follows a past pickup date
    /// until [isBookedDatePicked]).
    DateTime? bookedDate,

    /// The user picked [bookedDate], so it no longer follows the pickup.
    @Default(false) bool isBookedDatePicked,
  }) = _BookingDatesEntity;

  /// The part a request sends.
  BookingScheduleEntity get schedule => BookingScheduleEntity(
    pickupDate: pickupDate,
    returnDate: returnDate,
    pickupTime: pickupTime,
    returnTime: returnTime,
    coolingPeriodDays: coolingDays,
    coolingPeriodMode: coolingMode,
  );
}
