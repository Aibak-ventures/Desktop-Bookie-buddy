import 'package:bookie_buddy_shared/core/core/constants/enums/cooling_period_mode_enum.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/main_service_type_enums.dart';
import 'package:bookie_buddy_web/core/common/entities/clock_time_entity/clock_time_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_dates_entity/booking_dates_entity.dart';
import 'package:bookie_buddy_web/utils/extensions/cooling_period_mode_extensions.dart';

/// Which booking form the dates belong to; each has its own limits.
enum BookingDateMode {
  /// A new booking: a year back to a year ahead, times checked against now.
  create,

  /// A saved booking: the pickup can't move before its booked date.
  edit,

  /// A past booking entered after the fact: 2015 to today, no times or
  /// cooling period, and the return may be the pickup day.
  oldBooking,
}

/// Why a date change was refused or adjusted. The app words it (see the
/// form controller), so each app can phrase it its own way.
enum BookingDateIssue {
  pickupTimeInPast,
  returnTimeInPast,
  returnTimeNotAfterPickup,

  /// The pickup time was set, and a same-day return time no longer after
  /// it was cleared.
  returnTimeCleared,
}

/// Days a date may be picked from, both included.
typedef BookingDateRange = ({DateTime first, DateTime last});

/// The days (and times) the products must be free for, as the availability
/// search checks them.
typedef BookingAvailabilityWindow = ({
  DateTime pickupDate,
  ClockTimeEntity? pickupTime,
  DateTime returnDate,
  ClockTimeEntity? returnTime,
});

/// What a date picker may offer: any day from [first] to [last], opening on
/// [initial] — the current value kept inside that range.
class BookingDateBounds {
  BookingDateBounds({
    required DateTime current,
    required this.first,
    required this.last,
  }) : initial = current.isBefore(first)
           ? first
           : current.isAfter(last)
           ? last
           : current;

  final DateTime initial;
  final DateTime first;
  final DateTime last;
}

/// Every rule about a booking's dates, in one place: rental days, the
/// availability window, picker limits, what a change does to the other
/// dates, the time rules and the booked-date check.
///
/// Pure Dart (no Flutter, no state): it reads a [BookingDatesEntity] and
/// returns a new one or a result, so a web or mobile form can hold the
/// state and call it. [now] is injectable for tests.
///
/// Moves to `bookie_buddy_shared` (with `BookingDatesEntity`,
/// `ClockTimeEntity` and `CoolingPeriodDatesX`) only when mobile migrates
/// to these rules — not in the order refactor's cleanup.
class BookingDateRules {
  /// A new booking.
  BookingDateRules.create({DateTime Function()? now})
    : mode = BookingDateMode.create,
      _savedBookedDate = null,
      _savedPickupDate = null,
      _now = now ?? DateTime.now;

  /// An old booking.
  BookingDateRules.oldBooking({DateTime Function()? now})
    : mode = BookingDateMode.oldBooking,
      _savedBookedDate = null,
      _savedPickupDate = null,
      _now = now ?? DateTime.now;

  /// A saved booking: its booked date, and its pickup date as saved (see
  /// [savedPickupDate]).
  BookingDateRules.edit({
    required DateTime bookedDate,
    required DateTime savedPickupDate,
    DateTime Function()? now,
  }) : mode = BookingDateMode.edit,
       _savedBookedDate = _dateOnly(bookedDate),
       _savedPickupDate = _dateOnly(savedPickupDate),
       _now = now ?? DateTime.now;

  final BookingDateMode mode;
  final DateTime? _savedBookedDate;
  final DateTime? _savedPickupDate;
  final DateTime Function() _now;

  bool get isEdit => mode == BookingDateMode.edit;
  bool get isOldBooking => mode == BookingDateMode.oldBooking;

  DateTime get today => _dateOnly(_now());

  // ── Starting dates ─────────────────────────────────────────────────────

  /// A new form: pickup today, return tomorrow (old booking: today), with
  /// the shop's cooling period (none for an old booking).
  BookingDatesEntity initial({
    int coolingDays = 0,
    CoolingPeriodMode coolingMode = CoolingPeriodMode.after,
  }) => BookingDatesEntity(
    pickupDate: today,
    returnDate: isOldBooking ? today : today.add(const Duration(days: 1)),
    coolingDays: isOldBooking ? 0 : coolingDays,
    coolingMode: isOldBooking ? CoolingPeriodMode.after : coolingMode,
  );

  /// A booking saved without a pickup date is treated as picked up the day
  /// before its return, so the rental days stay sensible.
  static DateTime savedPickupDate({
    required DateTime? pickupDate,
    required DateTime returnDate,
  }) => _dateOnly(pickupDate ?? returnDate.subtract(const Duration(days: 1)));

  /// A saved booking's dates. The API stores only the cooling boundary, so
  /// the days are worked out from it; [fallbackCoolingMode] (the shop's) is
  /// used when the mode wasn't saved.
  static BookingDatesEntity saved({
    required DateTime? pickupDate,
    required DateTime returnDate,
    ClockTimeEntity? pickupTime,
    ClockTimeEntity? returnTime,
    DateTime? coolingBoundary,
    CoolingPeriodMode? coolingMode,
    required CoolingPeriodMode fallbackCoolingMode,
  }) {
    final pickup = savedPickupDate(
      pickupDate: pickupDate,
      returnDate: returnDate,
    );
    final ret = _dateOnly(returnDate);
    final mode = coolingMode ?? fallbackCoolingMode;
    final boundary = coolingBoundary;
    return BookingDatesEntity(
      pickupDate: pickup,
      returnDate: ret,
      pickupTime: pickupTime,
      returnTime: returnTime,
      coolingMode: boundary == null ? CoolingPeriodMode.after : mode,
      coolingDays: boundary == null
          ? 0
          : mode.daysFromBoundary(
              pickupDate: pickup,
              returnDate: ret,
              boundary: _dateOnly(boundary),
            ),
    );
  }

  // ── Days ───────────────────────────────────────────────────────────────

  /// Days the products are rented for, from the dates and times (at least
  /// 1). Without times, pickup counts from the end of its day and return
  /// from the start of its day; every started 24 hours is a day.
  int rentalDays(BookingDatesEntity d) {
    final pickup = d.pickupDate.copyWith(
      hour: d.pickupTime?.hour ?? 23,
      minute: d.pickupTime?.minute ?? 59,
    );
    final ret = d.returnDate.copyWith(
      hour: d.returnTime?.hour ?? 0,
      minute: d.returnTime?.minute ?? 0,
    );
    if (!ret.isAfter(pickup)) return 1;
    final hours = ret.difference(pickup).inMinutes / 60;
    return hours <= 24 ? 1 : (hours / 24).ceil();
  }

  /// [rentalDays] plus the days added by hand.
  int effectiveRentalDays(BookingDatesEntity d) => rentalDays(d) + d.extraDays;

  /// What a product of [type] is multiplied by: the rental days for
  /// services rented by date range, else 1.
  int daysFor(BookingDatesEntity d, MainServiceType? type) =>
      type.requiresDateRange ? effectiveRentalDays(d) : 1;

  /// Days can be added by hand, except on edit.
  bool get canChangeExtraDays => !isEdit;

  BookingDatesEntity addExtraDay(BookingDatesEntity d) =>
      canChangeExtraDays ? d.copyWith(extraDays: d.extraDays + 1) : d;

  /// A day added by hand can be taken off again (never below none).
  bool canRemoveExtraDay(BookingDatesEntity d) => d.extraDays > 0;

  BookingDatesEntity removeExtraDay(BookingDatesEntity d) =>
      canRemoveExtraDay(d) ? d.copyWith(extraDays: d.extraDays - 1) : d;

  // ── Booked date ────────────────────────────────────────────────────────

  /// The booked date to show: set, or today.
  DateTime bookedDateShown(BookingDatesEntity d) => d.bookedDate ?? today;

  /// The booked date to send: only a past one says anything (a booking made
  /// today needs none). Never sent on edit.
  DateTime? bookedDateToSend(BookingDatesEntity d) {
    final booked = d.bookedDate;
    if (isEdit || booked == null) return null;
    return booked.isBefore(today) ? booked : null;
  }

  BookingDatesEntity pickBookedDate(BookingDatesEntity d, DateTime date) =>
      d.copyWith(bookedDate: _dateOnly(date), isBookedDatePicked: true);

  /// Empties the booked date; it follows the pickup date again.
  BookingDatesEntity clearBookedDate(BookingDatesEntity d) =>
      d.copyWith(bookedDate: null, isBookedDatePicked: false);

  /// Create: a booked date picked, then the pickup moved before it. Edit:
  /// the pickup moved before the saved booked date (an untouched legacy
  /// pickup date is left alone).
  bool isPickupBeforeBooked(BookingDatesEntity d) {
    final booked = _savedBookedDate;
    if (isEdit && booked != null) {
      return d.pickupDate.isBefore(booked) && d.pickupDate != _savedPickupDate;
    }
    final picked = d.bookedDate;
    return picked != null && d.pickupDate.isBefore(picked);
  }

  // ── Picker limits ──────────────────────────────────────────────────────

  /// Create: a year back to a year ahead. Edit: from the booked date to two
  /// years ahead. Old booking: 2015 to today.
  BookingDateBounds pickupBounds(BookingDatesEntity d) => switch (mode) {
    BookingDateMode.oldBooking => BookingDateBounds(
      current: d.pickupDate,
      first: _earliest,
      last: today,
    ),
    BookingDateMode.edit => BookingDateBounds(
      current: d.pickupDate,
      first: _savedBookedDate!,
      last: today.add(const Duration(days: 365 * 2)),
    ),
    BookingDateMode.create => BookingDateBounds(
      current: d.pickupDate,
      first: today.subtract(const Duration(days: 365)),
      last: today.add(const Duration(days: 365)),
    ),
  };

  /// From the pickup date; on create not before today, on an old booking
  /// not after today.
  BookingDateBounds returnBounds(BookingDatesEntity d) => switch (mode) {
    BookingDateMode.oldBooking => BookingDateBounds(
      current: d.returnDate,
      first: d.pickupDate,
      last: today,
    ),
    BookingDateMode.edit => BookingDateBounds(
      current: d.returnDate,
      first: d.pickupDate,
      last: today.add(const Duration(days: 365 * 2)),
    ),
    BookingDateMode.create => BookingDateBounds(
      current: d.returnDate,
      first: d.pickupDate.isAfter(today) ? d.pickupDate : today,
      last: today.add(const Duration(days: 365)),
    ),
  };

  /// Never after the pickup date or today.
  BookingDateBounds bookedBounds(BookingDatesEntity d) => BookingDateBounds(
    current: bookedDateShown(d),
    first: _earliest,
    last: d.pickupDate.isBefore(today) ? d.pickupDate : today,
  );

  // ── Changes ────────────────────────────────────────────────────────────

  /// A return date before the new pickup moves to the day after it (old
  /// booking: to the pickup day). Until a booked date is picked, it follows
  /// a past pickup date (not on edit).
  BookingDatesEntity setPickupDate(BookingDatesEntity d, DateTime date) {
    final pickup = _dateOnly(date);
    final ret = d.returnDate.isBefore(pickup)
        ? (isOldBooking ? pickup : pickup.add(const Duration(days: 1)))
        : d.returnDate;
    return d.copyWith(
      pickupDate: pickup,
      returnDate: ret,
      bookedDate: !isEdit && !d.isBookedDatePicked
          ? (pickup.isBefore(today) ? pickup : today)
          : d.bookedDate,
    );
  }

  BookingDatesEntity setReturnDate(BookingDatesEntity d, DateTime date) =>
      d.copyWith(returnDate: _dateOnly(date));

  /// On create, a past time today is refused (`dates` is `null`), and a
  /// same-day return time no longer after it is cleared
  /// ([BookingDateIssue.returnTimeCleared]). Edit takes any time.
  ({BookingDatesEntity? dates, BookingDateIssue? issue}) setPickupTime(
    BookingDatesEntity d,
    ClockTimeEntity time,
  ) {
    if (!isEdit && d.pickupDate == today && _isPast(time)) {
      return (dates: null, issue: BookingDateIssue.pickupTimeInPast);
    }
    final ret = d.returnTime;
    final clears =
        !isEdit &&
        _isSameDay(d) &&
        ret != null &&
        ret.minutesOfDay <= time.minutesOfDay;
    return (
      dates: d.copyWith(pickupTime: time, returnTime: clears ? null : ret),
      issue: clears ? BookingDateIssue.returnTimeCleared : null,
    );
  }

  /// On create, refused (`dates` is `null`) when in the past today, or not
  /// after a same-day pickup time. Edit takes any time.
  ({BookingDatesEntity? dates, BookingDateIssue? issue}) setReturnTime(
    BookingDatesEntity d,
    ClockTimeEntity time,
  ) {
    if (!isEdit) {
      if (d.returnDate == today && _isPast(time)) {
        return (dates: null, issue: BookingDateIssue.returnTimeInPast);
      }
      final pickup = d.pickupTime;
      if (_isSameDay(d) &&
          pickup != null &&
          time.minutesOfDay <= pickup.minutesOfDay) {
        return (dates: null, issue: BookingDateIssue.returnTimeNotAfterPickup);
      }
    }
    return (dates: d.copyWith(returnTime: time), issue: null);
  }

  BookingDatesEntity setCoolingDays(BookingDatesEntity d, int days) =>
      d.copyWith(coolingDays: days);

  BookingDatesEntity toggleCoolingMode(BookingDatesEntity d) => d.copyWith(
    coolingMode: d.coolingMode.isAfter
        ? CoolingPeriodMode.before
        : CoolingPeriodMode.after,
  );

  // ── Availability ───────────────────────────────────────────────────────

  /// The window the products must be free for (the old
  /// `BookingDateCalculator` rules):
  ///
  /// - The cooling period widens it: "before" moves the start earlier,
  ///   "after" moves the end later.
  /// - Availability is only known from today on, so a past day is checked
  ///   as today (the real dates are still what is saved).
  /// - A time only belongs to the day it was picked for: once a day moves,
  ///   its time is dropped (start or end of day is checked instead).
  BookingAvailabilityWindow availabilityWindow(BookingDatesEntity d) {
    final boundary = d.coolingMode.boundaryDate(
      pickupDate: d.pickupDate,
      returnDate: d.returnDate,
      days: d.coolingDays,
    );
    final pickup = d.coolingMode.isBefore ? boundary : d.pickupDate;
    final ret = d.coolingMode.isAfter ? boundary : d.returnDate;
    final returnDate = ret.isBefore(today) ? today : ret;
    return (
      pickupDate: pickup.isBefore(today) ? today : pickup,
      pickupTime: pickup == d.pickupDate && !d.pickupDate.isBefore(today)
          ? d.pickupTime
          : null,
      returnDate: returnDate,
      returnTime: returnDate == d.returnDate ? d.returnTime : null,
    );
  }

  // ── Helpers ────────────────────────────────────────────────────────────

  /// The earliest day any booking date can be.
  static final _earliest = DateTime(2015);

  static DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  static bool _isSameDay(BookingDatesEntity d) => d.pickupDate == d.returnDate;

  bool _isPast(ClockTimeEntity time) {
    final now = _now();
    return time.minutesOfDay < now.hour * 60 + now.minute;
  }
}
