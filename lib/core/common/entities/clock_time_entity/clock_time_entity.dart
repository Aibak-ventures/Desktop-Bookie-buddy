import 'package:freezed_annotation/freezed_annotation.dart';

part 'clock_time_entity.freezed.dart';

/// A wall-clock time (hour + minute) with no date and no Flutter dependency.
///
/// Domain entities use this instead of Flutter's `TimeOfDay`, so they stay
/// pure Dart. Presentation converts `TimeOfDay` ↔ [ClockTimeEntity] at the
/// form boundary.
@freezed
abstract class ClockTimeEntity with _$ClockTimeEntity {
  const ClockTimeEntity._();

  @Assert('hour >= 0 && hour < 24', 'hour must be 0-23')
  @Assert('minute >= 0 && minute < 60', 'minute must be 0-59')
  const factory ClockTimeEntity({required int hour, required int minute}) =
      _ClockTimeEntity;

  /// `HH:mm`, e.g. `09:05`.
  String get hhmm =>
      '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';

  /// `HH:mm:00`, e.g. `09:05:00`.
  String get hhmmss => '$hhmm:00';
}
