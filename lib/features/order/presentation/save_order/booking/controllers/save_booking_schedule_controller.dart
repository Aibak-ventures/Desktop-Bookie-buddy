import 'package:bookie_buddy_shared/core/core/common/utils/date_time_extensions.dart';
import 'package:bookie_buddy_shared/core/core/common/utils/string_date_extensions.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/cooling_period_mode_enum.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/main_service_type_enums.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_details_entity/booking_details_entity.dart';
import 'package:bookie_buddy_web/core/common/entities/clock_time_entity/clock_time_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_schedule_entity/booking_schedule_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_variant_entity/booking_variant_entity.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/models/save_booking_date_bounds.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_form_section.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_availability_window.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_rental_days.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_selected_entity/product_selected_entity.dart';
import 'package:bookie_buddy_web/utils/extensions/cooling_period_mode_extensions.dart';
import 'package:material_ui/material_ui.dart';

/// A booking's dates: pickup and return dates with optional times, the
/// cooling period, the rental days and (create only) the booked date.
///
/// An old booking ([SaveBookingScheduleController.oldBooking]) uses the
/// dates, the days and the booked date only, all in the past.
///
/// Values = the [BookingScheduleEntity] to send.
///
/// The pickers' limits ([pickupBounds], [returnBounds], [bookedBounds]) and
/// the time rules live here, so the date fields only show and pick.
class SaveBookingScheduleController extends ChangeNotifier
    implements OrderFormSection<BookingScheduleEntity>, OrderRentalDays {
  /// New booking: pickup today, return tomorrow, the shop's cooling period.
  SaveBookingScheduleController.create({
    required int coolingDays,
    required CoolingPeriodMode coolingMode,
  }) : _existing = null,
       _pickupDate = _today,
       _returnDate = _today.add(const Duration(days: 1)),
       _coolingDays = coolingDays,
       _coolingMode = coolingMode,
       _isOldBooking = false;

  /// An old booking: picked up and returned today until changed, both
  /// dates no later than today; no times or cooling period.
  SaveBookingScheduleController.oldBooking()
    : _existing = null,
      _pickupDate = _today,
      _returnDate = _today,
      _coolingDays = 0,
      _coolingMode = CoolingPeriodMode.after,
      _isOldBooking = true;

  /// Edit [booking]'s dates. [fallbackCoolingMode] (the shop's) is used when
  /// the booking has a cooling period saved without its mode.
  SaveBookingScheduleController.edit(
    BookingDetailsEntity booking, {
    required CoolingPeriodMode fallbackCoolingMode,
  }) : _existing = booking,
       _returnDate = booking.returnDate.parseToDateTime().dateOnly,
       _pickupDate = _today,
       _coolingDays = 0,
       _coolingMode = CoolingPeriodMode.after,
       _isOldBooking = false {
    _prefill(booking, fallbackCoolingMode);
  }

  final BookingDetailsEntity? _existing;

  /// Past dates only, and the return may be the pickup day.
  final bool _isOldBooking;

  /// Made with [SaveBookingScheduleController.oldBooking].
  bool get isOldBooking => _isOldBooking;

  bool get isEdit => _existing != null;

  DateTime _pickupDate;
  DateTime _returnDate;
  ClockTimeEntity? _pickupTime;
  ClockTimeEntity? _returnTime;
  int _coolingDays;
  CoolingPeriodMode _coolingMode;

  /// Days added by hand on top of the dates (create only).
  int _extraDays = 0;

  /// The booked date picked by the user; until then it follows the pickup
  /// date (create only).
  DateTime? _bookedDate;
  bool _isBookedDateManuallySet = false;

  DateTime get pickupDate => _pickupDate;
  DateTime get returnDate => _returnDate;
  ClockTimeEntity? get pickupTime => _pickupTime;
  ClockTimeEntity? get returnTime => _returnTime;
  int get coolingDays => _coolingDays;
  CoolingPeriodMode get coolingMode => _coolingMode;
  int get extraDays => _extraDays;

  /// The booked date to show: picked, derived from the pickup date, or today.
  DateTime get bookedDate => _bookedDate ?? _today;

  /// The booked date, or `null` while there is none (the old booking's
  /// optional field shows "Select booked date").
  DateTime? get bookedDateOrNull => _bookedDate;

  /// The booked date to send: only a past one says anything (a booking made
  /// today needs none). Never sent on edit.
  DateTime? get bookedDateToSend {
    final booked = _bookedDate;
    if (isEdit || booked == null) return null;
    return booked.isBefore(_today) ? booked : null;
  }

  // TODO(order-refactor): delete `PaymentCalculator.calculateRentalDays`
  // (old screens) once they are removed — this replaces it.
  /// Days the products are rented for, from the dates and times (at least
  /// 1). Without times, pickup counts from the end of its day and return
  /// from the start of its day.
  int get rentalDays {
    final pickup = _pickupDate.copyWith(
      hour: _pickupTime?.hour ?? 23,
      minute: _pickupTime?.minute ?? 59,
    );
    final ret = _returnDate.copyWith(
      hour: _returnTime?.hour ?? 0,
      minute: _returnTime?.minute ?? 0,
    );
    if (!ret.isAfter(pickup)) return 1;
    final hours = ret.difference(pickup).inMinutes / 60;
    // Every started 24-hour block is a day.
    return hours <= 24 ? 1 : (hours / 24).ceil();
  }

  /// [rentalDays] plus the days added by hand.
  int get effectiveRentalDays => rentalDays + _extraDays;

  /// Days a product's price is multiplied by: the rental days for services
  /// rented by date range, else 1.
  @override
  int daysFor(ProductSelectedEntity line) =>
      line.variant.mainServiceType.requiresDateRange ? effectiveRentalDays : 1;

  /// A line's total: unit price × quantity × [daysFor].
  int lineTotal(ProductSelectedEntity line) =>
      line.amount * line.quantity * daysFor(line);

  /// [line] as a request line, at its [lineTotal].
  BookingVariantEntity variantOf(ProductSelectedEntity line) =>
      BookingVariantEntity(
        variantId: line.variant.variantId ?? line.variant.id,
        quantity: line.quantity,
        lineAmount: lineTotal(line),
        peopleMeasurements: line.peopleMeasurements,
        runningKilometers: line.runningKilometers,
      );

  /// Days can be added by hand on create only.
  bool get canChangeExtraDays => !isEdit;

  bool get canRemoveExtraDay => _extraDays > 0;

  /// The window the products must be free for, as the availability search
  /// checks it (the old `BookingDateCalculator` rules):
  ///
  /// - The cooling period widens it: "before" moves the start earlier,
  ///   "after" moves the end later.
  /// - Availability is only known from today on, so a past day is checked
  ///   as today (the real dates are still what is saved).
  /// - A time only belongs to the day it was picked for: once a day moves,
  ///   its time is dropped (start or end of day is checked instead).
  OrderAvailabilityWindow get availabilityWindow {
    final today = _today;
    final boundary = _coolingMode.boundaryDate(
      pickupDate: _pickupDate,
      returnDate: _returnDate,
      days: _coolingDays,
    );
    final pickup = _coolingMode.isBefore ? boundary : _pickupDate;
    final ret = _coolingMode.isAfter ? boundary : _returnDate;
    final returnDate = ret.isBefore(today) ? today : ret;
    return (
      pickupDate: pickup.isBefore(today) ? today : pickup,
      pickupTime: pickup == _pickupDate && !_pickupDate.isBefore(today)
          ? _pickupTime
          : null,
      returnDate: returnDate,
      returnTime: returnDate == _returnDate ? _returnTime : null,
    );
  }

  @override
  BookingScheduleEntity get values => BookingScheduleEntity(
    pickupDate: _pickupDate,
    returnDate: _returnDate,
    pickupTime: _pickupTime,
    returnTime: _returnTime,
    coolingPeriodDays: _coolingDays,
    coolingPeriodMode: _coolingMode,
  );

  // ── Picker limits ──────────────────────────────────────────────────────

  /// Create: a year back to a year ahead. Edit: from the booked date (the
  /// pickup can't move before it) to two years ahead. Old booking: 2015 to
  /// today.
  SaveBookingDateBounds get pickupBounds => _isOldBooking
      ? SaveBookingDateBounds(
          current: _pickupDate,
          first: DateTime(2015),
          last: _today,
        )
      : isEdit
      ? SaveBookingDateBounds(
          current: _pickupDate,
          first: _existing!.bookedDateOnly,
          last: _today.add(const Duration(days: 365 * 2)),
        )
      : SaveBookingDateBounds(
          current: _pickupDate,
          first: _today.subtract(const Duration(days: 365)),
          last: _today.add(const Duration(days: 365)),
        );

  /// From the pickup date (and, on create, not before today; on an old
  /// booking, not after today).
  SaveBookingDateBounds get returnBounds => _isOldBooking
      ? SaveBookingDateBounds(
          current: _returnDate,
          first: _pickupDate,
          last: _today,
        )
      : isEdit
      ? SaveBookingDateBounds(
          current: _returnDate,
          first: _pickupDate,
          last: _today.add(const Duration(days: 365 * 2)),
        )
      : SaveBookingDateBounds(
          current: _returnDate,
          first: _pickupDate.isAfter(_today) ? _pickupDate : _today,
          last: _today.add(const Duration(days: 365)),
        );

  /// Never after the pickup date or today.
  SaveBookingDateBounds get bookedBounds => SaveBookingDateBounds(
    current: bookedDate,
    first: DateTime(2015),
    last: _pickupDate.isBefore(_today) ? _pickupDate : _today,
  );

  // ── Changes ────────────────────────────────────────────────────────────

  /// A return date before the new pickup moves to the day after it (old
  /// booking: to the pickup day). Until the user picks a booked date, it
  /// follows a past pickup date.
  void setPickupDate(DateTime date) {
    _pickupDate = date.dateOnly;
    if (_returnDate.isBefore(_pickupDate)) {
      _returnDate = _isOldBooking
          ? _pickupDate
          : _pickupDate.add(const Duration(days: 1));
    }
    if (!isEdit && !_isBookedDateManuallySet) {
      _bookedDate = _pickupDate.isBefore(_today) ? _pickupDate : _today;
    }
    notifyListeners();
  }

  void setReturnDate(DateTime date) {
    _returnDate = date.dateOnly;
    notifyListeners();
  }

  void setBookedDate(DateTime date) {
    _bookedDate = date.dateOnly;
    _isBookedDateManuallySet = true;
    notifyListeners();
  }

  /// Empties the booked date; it follows the pickup date again (the old
  /// booking's ✕).
  void clearBookedDate() {
    _bookedDate = null;
    _isBookedDateManuallySet = false;
    notifyListeners();
  }

  /// Sets the pickup time and returns a message to show, if any. On
  /// create, a past time today is refused, and a same-day return time that
  /// is no longer after it is cleared.
  String? setPickupTime(ClockTimeEntity time) {
    if (!isEdit && _isToday(_pickupDate) && _isPast(time)) {
      return 'Pickup time cannot be in the past';
    }
    _pickupTime = time;
    String? message;
    final ret = _returnTime;
    if (!isEdit && _isSameDay && ret != null && !_isAfter(ret, time)) {
      _returnTime = null;
      message =
          'Return time has been cleared as it was before the new pickup time';
    }
    notifyListeners();
    return message;
  }

  /// Sets the return time, or returns why it can't be (create only: not in
  /// the past today, and after a same-day pickup time).
  String? setReturnTime(ClockTimeEntity time) {
    if (!isEdit) {
      if (_isToday(_returnDate) && _isPast(time)) {
        return 'Return time cannot be in the past';
      }
      final pickup = _pickupTime;
      if (_isSameDay && pickup != null && !_isAfter(time, pickup)) {
        return 'Return time must be after pickup time';
      }
    }
    _returnTime = time;
    notifyListeners();
    return null;
  }

  void setCoolingDays(int days) {
    _coolingDays = days;
    notifyListeners();
  }

  void toggleCoolingMode() {
    _coolingMode = _coolingMode.isAfter
        ? CoolingPeriodMode.before
        : CoolingPeriodMode.after;
    notifyListeners();
  }

  /// Create only — the edit screen has no day controls.
  void addExtraDay() {
    if (isEdit) return;
    _extraDays++;
    notifyListeners();
  }

  void removeExtraDay() {
    if (_extraDays == 0) return;
    _extraDays--;
    notifyListeners();
  }

  @override
  List<OrderFieldError> validate() {
    final existing = _existing;
    // Create: a booked date picked before the pickup was moved earlier.
    // Edit: the pickup can't move before the booked date (an untouched
    // legacy pickup date is left alone).
    final isBeforeBooked = existing == null
        ? _bookedDate != null && _pickupDate.isBefore(_bookedDate!)
        : _pickupDate.isBefore(existing.bookedDateOnly) &&
              _pickupDate != _savedPickupDate(existing);
    return [
      if (isBeforeBooked)
        const OrderFieldError(
          field: OrderField.pickupDate,
          message: "Pickup date can't be before the booked date",
        ),
    ];
  }

  // ── Helpers ────────────────────────────────────────────────────────────

  static DateTime get _today => DateTime.now().dateOnly;

  bool get _isSameDay => _pickupDate == _returnDate;

  static bool _isToday(DateTime date) => date == _today;

  static bool _isPast(ClockTimeEntity time) {
    final now = DateTime.now();
    return time.minutesOfDay < now.hour * 60 + now.minute;
  }

  static bool _isAfter(ClockTimeEntity a, ClockTimeEntity b) =>
      a.minutesOfDay > b.minutesOfDay;

  /// A booking saved without a pickup date is treated as picked up the day
  /// before its return, so the rental days stay sensible.
  static DateTime _savedPickupDate(BookingDetailsEntity booking) =>
      booking.pickupDate?.parseToDateTime().dateOnly ??
      booking.returnDate.parseToDateTime().dateOnly.subtract(
        const Duration(days: 1),
      );

  void _prefill(BookingDetailsEntity booking, CoolingPeriodMode fallbackMode) {
    _pickupDate = _savedPickupDate(booking);
    _pickupTime = ClockTimeEntity.tryParse(booking.pickupTime);
    _returnTime = ClockTimeEntity.tryParse(booking.returnTime);
    final coolingEnd = booking.coolingPeriodDate?.parseToDateTime().dateOnly;
    if (coolingEnd != null) {
      _coolingMode = booking.coolingPeriodType ?? fallbackMode;
      _coolingDays = _coolingMode.daysFromBoundary(
        pickupDate: _pickupDate,
        returnDate: _returnDate,
        boundary: coolingEnd,
      );
    }
  }
}
