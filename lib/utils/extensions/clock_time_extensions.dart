import 'package:bookie_buddy_web/core/common/entities/clock_time_entity/clock_time_entity.dart';
import 'package:material_ui/material_ui.dart';

/// [ClockTimeEntity] → Flutter's [TimeOfDay], for pickers and APIs that
/// take one.
extension ClockTimeEntityTimeOfDayX on ClockTimeEntity {
  TimeOfDay get timeOfDay => TimeOfDay(hour: hour, minute: minute);
}

/// [TimeOfDay] → [ClockTimeEntity], to store a picked time in a form.
extension TimeOfDayClockTimeX on TimeOfDay {
  ClockTimeEntity get clockTime => ClockTimeEntity(hour: hour, minute: minute);
}
