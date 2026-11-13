import 'package:bookie_buddy_web/core/common/entities/clock_time_entity/clock_time_entity.dart';

/// The days (and times) a booking needs its products for, as the
/// availability search checks them — see
/// `SaveBookingScheduleController.availabilityWindow`.
typedef OrderAvailabilityWindow = ({
  DateTime pickupDate,
  ClockTimeEntity? pickupTime,
  DateTime returnDate,
  ClockTimeEntity? returnTime,
});
