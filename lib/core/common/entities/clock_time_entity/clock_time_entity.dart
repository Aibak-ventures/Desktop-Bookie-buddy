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

  /// Reads `HH:mm` or `HH:mm:ss` (as the API sends times); `null` when
  /// empty or malformed.
  static ClockTimeEntity? tryParse(String? value) {
    final parts = (value ?? '').trim().split(':');
    if (parts.length < 2) return null;
    final hour = int.tryParse(parts[0]);
    final minute = int.tryParse(parts[1]);
    if (hour == null || minute == null) return null;
    if (hour < 0 || hour > 23 || minute < 0 || minute > 59) return null;
    return ClockTimeEntity(hour: hour, minute: minute);
  }

  /// Minutes since midnight, for comparing times.
  int get minutesOfDay => hour * 60 + minute;

  /// `HH:mm`, e.g. `09:05`.
  String get hhmm =>
      '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';

  /// `HH:mm:00`, e.g. `09:05:00`.
  String get hhmmss => '$hhmm:00';
}
