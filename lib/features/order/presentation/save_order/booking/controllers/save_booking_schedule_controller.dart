import 'package:bookie_buddy_shared/core/core/common/utils/string_date_extensions.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/cooling_period_mode_enum.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_details_entity/booking_details_entity.dart';
import 'package:bookie_buddy_web/core/common/entities/clock_time_entity/clock_time_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_dates_entity/booking_dates_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_schedule_entity/booking_schedule_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_variant_entity/booking_variant_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/rules/booking_date_rules.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_form_section.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_rental_days.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_selected_entity/product_selected_entity.dart';
import 'package:material_ui/material_ui.dart';

/// A booking form's dates, as UI state: it holds the current
/// [BookingDatesEntity] and notifies on changes. Every date rule (days,
/// limits, what a change does, time rules, availability) is in [rules] —
/// this only applies their results and words their issues.
///
/// Values = the [BookingScheduleEntity] to send.
class SaveBookingScheduleController extends ChangeNotifier
    implements OrderFormSection<BookingScheduleEntity>, OrderRentalDays {
  /// New booking: pickup today, return tomorrow, the shop's cooling period.
  SaveBookingScheduleController.create({
    required int coolingDays,
    required CoolingPeriodMode coolingMode,
    DateTime Function()? now,
  }) : rules = BookingDateRules.create(now: now) {
    _dates = rules.initial(coolingDays: coolingDays, coolingMode: coolingMode);
  }

  /// An old booking: picked up and returned today until changed, both
  /// dates no later than today; no times or cooling period.
  SaveBookingScheduleController.oldBooking({DateTime Function()? now})
    : rules = BookingDateRules.oldBooking(now: now) {
    _dates = rules.initial();
  }

  /// Edit [booking]'s dates. [fallbackCoolingMode] (the shop's) is used when
  /// the booking has a cooling period saved without its mode.
  factory SaveBookingScheduleController.edit(
    BookingDetailsEntity booking, {
    required CoolingPeriodMode fallbackCoolingMode,
    DateTime Function()? now,
  }) {
    final saved = BookingDateRules.saved(
      pickupDate: booking.pickupDate?.parseToDateTime(),
      returnDate: booking.returnDate.parseToDateTime(),
      pickupTime: ClockTimeEntity.tryParse(booking.pickupTime),
      returnTime: ClockTimeEntity.tryParse(booking.returnTime),
      coolingBoundary: booking.coolingPeriodDate?.parseToDateTime(),
      coolingMode: booking.coolingPeriodType,
      fallbackCoolingMode: fallbackCoolingMode,
    );
    return SaveBookingScheduleController._(
      BookingDateRules.edit(
        bookedDate: booking.bookedDateOnly,
        savedPickupDate: saved.pickupDate,
        now: now,
      ),
      saved,
    );
  }

  SaveBookingScheduleController._(this.rules, this._dates);

  /// Every rule about these dates.
  final BookingDateRules rules;

  late BookingDatesEntity _dates;

  /// The current dates, as one value.
  BookingDatesEntity get dates => _dates;

  bool get isEdit => rules.isEdit;
  bool get isOldBooking => rules.isOldBooking;

  DateTime get pickupDate => _dates.pickupDate;
  DateTime get returnDate => _dates.returnDate;
  ClockTimeEntity? get pickupTime => _dates.pickupTime;
  ClockTimeEntity? get returnTime => _dates.returnTime;
  int get coolingDays => _dates.coolingDays;
  CoolingPeriodMode get coolingMode => _dates.coolingMode;
  int get extraDays => _dates.extraDays;

  /// The booked date to show: set, or today.
  DateTime get bookedDate => rules.bookedDateShown(_dates);

  /// The booked date, or `null` while there is none (the old booking's
  /// optional field shows "Select booked date").
  DateTime? get bookedDateOrNull => _dates.bookedDate;

  DateTime? get bookedDateToSend => rules.bookedDateToSend(_dates);

  // TODO(order-refactor): delete `PaymentCalculator.calculateRentalDays`
  // (old screens) once they are removed — [BookingDateRules] replaces it.
  int get rentalDays => rules.rentalDays(_dates);

  int get effectiveRentalDays => rules.effectiveRentalDays(_dates);

  @override
  int daysFor(ProductSelectedEntity line) =>
      rules.daysFor(_dates, line.variant.mainServiceType);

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

  bool get canChangeExtraDays => rules.canChangeExtraDays;

  bool get canRemoveExtraDay => rules.canRemoveExtraDay(_dates);

  BookingAvailabilityWindow get availabilityWindow =>
      rules.availabilityWindow(_dates);

  @override
  BookingScheduleEntity get values => _dates.schedule;

  BookingDateBounds get pickupBounds => rules.pickupBounds(_dates);
  BookingDateBounds get returnBounds => rules.returnBounds(_dates);
  BookingDateBounds get bookedBounds => rules.bookedBounds(_dates);

  // ── Changes ────────────────────────────────────────────────────────────

  void setPickupDate(DateTime date) => _set(rules.setPickupDate(_dates, date));

  void setReturnDate(DateTime date) => _set(rules.setReturnDate(_dates, date));

  void setBookedDate(DateTime date) => _set(rules.pickBookedDate(_dates, date));

  /// Empties the booked date; it follows the pickup date again (the old
  /// booking's ✕).
  void clearBookedDate() => _set(rules.clearBookedDate(_dates));

  /// Sets the pickup time and returns a message to show, if any (refused,
  /// or a return time cleared).
  String? setPickupTime(ClockTimeEntity time) {
    final result = rules.setPickupTime(_dates, time);
    if (result.dates case final dates?) _set(dates);
    return result.issue?.message;
  }

  /// Sets the return time, or returns why it can't be.
  String? setReturnTime(ClockTimeEntity time) {
    final result = rules.setReturnTime(_dates, time);
    if (result.dates case final dates?) _set(dates);
    return result.issue?.message;
  }

  void setCoolingDays(int days) => _set(rules.setCoolingDays(_dates, days));

  void toggleCoolingMode() => _set(rules.toggleCoolingMode(_dates));

  void addExtraDay() => _set(rules.addExtraDay(_dates));

  void removeExtraDay() => _set(rules.removeExtraDay(_dates));

  @override
  List<OrderFieldError> validate() => [
    if (rules.isPickupBeforeBooked(_dates))
      const OrderFieldError(
        field: OrderField.pickupDate,
        message: "Pickup date can't be before the booked date",
      ),
  ];

  void _set(BookingDatesEntity dates) {
    if (dates == _dates) return;
    _dates = dates;
    notifyListeners();
  }
}

/// How the web form words a [BookingDateIssue].
extension on BookingDateIssue {
  String get message => switch (this) {
    BookingDateIssue.pickupTimeInPast => 'Pickup time cannot be in the past',
    BookingDateIssue.returnTimeInPast => 'Return time cannot be in the past',
    BookingDateIssue.returnTimeNotAfterPickup =>
      'Return time must be after pickup time',
    BookingDateIssue.returnTimeCleared =>
      'Return time has been cleared as it was before the new pickup time',
  };
}
