import 'package:bookie_buddy_shared/core/core/constants/enums/cooling_period_mode_enum.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/main_service_type_enums.dart';
import 'package:bookie_buddy_web/core/common/entities/clock_time_entity/clock_time_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_dates_entity/booking_dates_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/rules/booking_date_rules.dart';
import 'package:flutter_test/flutter_test.dart';

/// "Now" is fixed: Saturday 14 Nov 2026, 10:00.
DateTime _now() => DateTime(2026, 11, 14, 10);
DateTime _day(int offset) => DateTime(2026, 11, 14 + offset);
ClockTimeEntity _at(int hour, [int minute = 0]) =>
    ClockTimeEntity(hour: hour, minute: minute);

void main() {
  final create = BookingDateRules.create(now: _now);
  final old = BookingDateRules.oldBooking(now: _now);
  final edit = BookingDateRules.edit(
    bookedDate: _day(-5),
    savedPickupDate: _day(-3),
    now: _now,
  );

  BookingDatesEntity dates(int pickup, int ret) =>
      BookingDatesEntity(pickupDate: _day(pickup), returnDate: _day(ret));

  group('starting dates', () {
    test('create: today → tomorrow with the shop cooling period', () {
      final d = create.initial(
        coolingDays: 2,
        coolingMode: CoolingPeriodMode.before,
      );
      expect((d.pickupDate, d.returnDate), (_day(0), _day(1)));
      expect((d.coolingDays, d.coolingMode), (2, CoolingPeriodMode.before));
    });

    test('old booking: today → today, never a cooling period', () {
      final d = old.initial(coolingDays: 3);
      expect(
        (d.pickupDate, d.returnDate, d.coolingDays),
        (_day(0), _day(0), 0),
      );
    });

    test('saved: cooling days from the boundary; no pickup → day before', () {
      final d = BookingDateRules.saved(
        pickupDate: null,
        returnDate: _day(4),
        coolingBoundary: _day(6),
        fallbackCoolingMode: CoolingPeriodMode.after,
      );
      expect(d.pickupDate, _day(3));
      expect((d.coolingDays, d.coolingMode), (2, CoolingPeriodMode.after));
    });
  });

  group('rental days', () {
    test('without times: pickup ends its day, return starts its day', () {
      expect(create.rentalDays(dates(0, 0)), 1);
      expect(create.rentalDays(dates(0, 1)), 1);
      expect(create.rentalDays(dates(0, 3)), 3);
    });

    test('with times, every started 24 hours is a day', () {
      final d = dates(0, 2).copyWith(pickupTime: _at(10), returnTime: _at(11));
      expect(create.rentalDays(d), 3);
    });

    test('extra days add on; only date-range services are multiplied', () {
      final d = create.addExtraDay(create.addExtraDay(dates(0, 3)));
      expect(create.effectiveRentalDays(d), 5);
      expect(create.daysFor(d, MainServiceType.vehicle), 5);
      expect(create.daysFor(d, MainServiceType.dress), 1);
    });

    test('edit adds no days by hand', () {
      expect(edit.addExtraDay(dates(0, 3)).extraDays, 0);
    });
  });

  group('pickup date changes', () {
    test('a return before the new pickup moves after it', () {
      expect(create.setPickupDate(dates(0, 1), _day(5)).returnDate, _day(6));
      expect(old.setPickupDate(dates(-9, -8), _day(-2)).returnDate, _day(-2));
    });

    test('the booked date follows a past pickup until picked', () {
      var d = create.setPickupDate(dates(0, 1), _day(-4));
      expect(d.bookedDate, _day(-4));
      d = create.setPickupDate(d, _day(3));
      expect(d.bookedDate, _day(0), reason: 'a future pickup: booked today');

      d = create.pickBookedDate(d, _day(-10));
      d = create.setPickupDate(d, _day(-6));
      expect(d.bookedDate, _day(-10), reason: 'picked: stays');

      d = create.setPickupDate(create.clearBookedDate(d), _day(-7));
      expect(d.bookedDate, _day(-7), reason: 'cleared: follows again');
    });

    test('edit never moves the booked date', () {
      expect(edit.setPickupDate(dates(-3, 1), _day(-2)).bookedDate, isNull);
    });

    test('only a past booked date is sent, and never on edit', () {
      final d = dates(0, 1);
      expect(create.bookedDateToSend(d.copyWith(bookedDate: _day(0))), null);
      expect(
        create.bookedDateToSend(d.copyWith(bookedDate: _day(-1))),
        _day(-1),
      );
      expect(edit.bookedDateToSend(d.copyWith(bookedDate: _day(-1))), null);
    });
  });

  group('picker limits', () {
    test('create: a year back to a year ahead; return from today', () {
      final d = dates(-3, -2);
      expect(create.pickupBounds(d).first, _day(-365));
      expect(create.returnBounds(d).first, _day(0));
      expect(create.returnBounds(d).initial, _day(0), reason: 'kept inside');
    });

    test('old booking: 2015 to today', () {
      final d = dates(-3, -2);
      expect(old.pickupBounds(d).first, DateTime(2015));
      expect(old.pickupBounds(d).last, _day(0));
      expect(old.returnBounds(d).first, _day(-3));
      expect(old.returnBounds(d).last, _day(0));
    });

    test('edit: the pickup from the saved booked date', () {
      expect(edit.pickupBounds(dates(-3, 1)).first, _day(-5));
    });

    test('booked: never after the pickup or today', () {
      expect(create.bookedBounds(dates(-3, 1)).last, _day(-3));
      expect(create.bookedBounds(dates(4, 5)).last, _day(0));
    });
  });

  group('times (create; now is 10:00)', () {
    test('a past pickup time today is refused', () {
      final r = create.setPickupTime(dates(0, 1), _at(9));
      expect(r.dates, isNull);
      expect(r.issue, BookingDateIssue.pickupTimeInPast);
      expect(create.setPickupTime(dates(1, 2), _at(9)).issue, isNull);
    });

    test('a same-day return no longer after the pickup is cleared', () {
      final d = dates(0, 0).copyWith(returnTime: _at(12));
      final r = create.setPickupTime(d, _at(13));
      expect(r.dates?.returnTime, isNull);
      expect(r.issue, BookingDateIssue.returnTimeCleared);
    });

    test('a return time must be after a same-day pickup and not past', () {
      final d = dates(0, 0).copyWith(pickupTime: _at(12));
      expect(
        create.setReturnTime(d, _at(12)).issue,
        BookingDateIssue.returnTimeNotAfterPickup,
      );
      expect(
        create.setReturnTime(d, _at(9)).issue,
        BookingDateIssue.returnTimeInPast,
      );
      expect(create.setReturnTime(d, _at(13)).dates?.returnTime, _at(13));
    });

    test('edit takes any time', () {
      final r = edit.setPickupTime(dates(0, 0), _at(1));
      expect((r.dates?.pickupTime, r.issue), (_at(1), null));
    });
  });

  group('availability window', () {
    test('"after" cooling extends the end; times stay on their days', () {
      final d = dates(
        1,
        3,
      ).copyWith(pickupTime: _at(10), returnTime: _at(18), coolingDays: 2);
      final w = create.availabilityWindow(d);
      expect((w.pickupDate, w.pickupTime), (_day(1), _at(10)));
      expect((w.returnDate, w.returnTime), (_day(5), null));
    });

    test('"before" cooling moves the start; past days check from today', () {
      final d = dates(
        1,
        3,
      ).copyWith(coolingDays: 4, coolingMode: CoolingPeriodMode.before);
      final w = create.availabilityWindow(d);
      expect(w.pickupDate, _day(0), reason: '3 days ago → today');
      expect(w.returnDate, _day(3));
    });
  });

  group('pickup before the booked date', () {
    test('create: only after picking a booked date', () {
      expect(create.isPickupBeforeBooked(dates(-5, 1)), isFalse);
      final d = create.pickBookedDate(dates(-3, 1), _day(-3));
      expect(
        create.isPickupBeforeBooked(create.setPickupDate(d, _day(-4))),
        isTrue,
      );
    });

    test('edit: before the saved booked date, unless left as saved', () {
      expect(edit.isPickupBeforeBooked(dates(-6, 1)), isTrue);
      final legacy = BookingDateRules.edit(
        bookedDate: _day(-5),
        savedPickupDate: _day(-6),
        now: _now,
      );
      expect(legacy.isPickupBeforeBooked(dates(-6, 1)), isFalse);
    });
  });
}
