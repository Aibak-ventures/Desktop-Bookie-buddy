import 'package:bookie_buddy_shared/core/core/common/entities/additional_charge_request_entity/additional_charge_request_entity.dart';
import 'package:bookie_buddy_shared/core/core/common/entities/additional_charges_entity/additional_charges_entity.dart';
import 'package:bookie_buddy_shared/core/core/common/utils/date_time_extensions.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/account_type_enum.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/booking_rental_unit_enum.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/booking_status_enums.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/cooling_period_mode_enum.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/payment_method_enums.dart';
import 'package:bookie_buddy_shared/core/features/accounts/domain/entities/account_entity/account_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_details_entity/booking_details_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_other_details_entity/booking_other_details_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_payment_history_entity/booking_payment_history_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_security_payment_entity/booking_security_payment_entity.dart';
import 'package:bookie_buddy_shared/core/features/client/domain/entities/client_entity/client_entity.dart';
import 'package:bookie_buddy_web/core/common/entities/clock_time_entity/clock_time_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_create_entity/booking_create_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/document_file_entity/document_file_entity.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_charges_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_documents_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_other_details_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_schedule_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_security_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:flutter_test/flutter_test.dart';

final _today = DateTime.now().dateOnly;
DateTime _day(int offset) => _today.add(Duration(days: offset));
String _ymd(DateTime d) =>
    '${d.year}-${d.month.toString().padLeft(2, '0')}-'
    '${d.day.toString().padLeft(2, '0')}';

BookingDetailsEntity _booking({
  DateTime? booked,
  DateTime? pickup,
  DateTime? returnDate,
  String? pickupTime,
  String? returnTime,
  DateTime? coolingEnd,
  CoolingPeriodMode? coolingType,
  int? securityAmount,
  int? securityAccountId,
  bool isSecurityPaid = true,
  int refunded = 0,
  BookingOtherDetailsEntity otherDetails = const BookingOtherDetailsEntity(),
}) {
  final bookedOn = booked ?? _day(-5);
  return BookingDetailsEntity(
    id: 1,
    invoiceId: 'INV-1',
    createdAt: _ymd(bookedOn),
    bookedDate: _ymd(bookedOn),
    pickupDate: pickup == null ? null : _ymd(pickup),
    returnDate: _ymd(returnDate ?? _day(2)),
    pickupTime: pickupTime,
    returnTime: returnTime,
    coolingPeriodDate: coolingEnd == null ? null : _ymd(coolingEnd),
    coolingPeriodType: coolingType,
    totalAmount: 0,
    totalAmountWithSecurity: 0,
    paidAmount: 0,
    paidAmountWithSecurity: 0,
    totalPayable: 0,
    purchaseMode: PurchaseMode.normal,
    bookingStatus: BookingStatus.upcoming,
    paymentStatus: PaymentStatus.pending,
    deliveryStatus: DeliveryStatus.booked,
    otherDetails: otherDetails,
    client: const ClientEntity(name: 'A', phone1: '+910000000000'),
    bookedItems: const [],
    isSecurityPaid: isSecurityPaid,
    securityTransactionSummary: BookingSecuritySummaryEntity(
      totalSecurityAmount: securityAmount ?? 0,
      totalRefunded: refunded,
      totalDeducted: 0,
      pendingDeposit: (securityAmount ?? 0) - refunded,
    ),
    securityPayment: securityAmount == null
        ? null
        : BookingSecurityPaymentEntity(
            amount: securityAmount,
            accountId: securityAccountId,
          ),
    refundTotal: 0,
    refundableBalance: 0,
    rentalUnit: BookingRentalUnit.daily,
    balanceAmount: 0,
  );
}

const _account = AccountEntity(
  id: 7,
  accountName: 'Cash',
  accountType: AccountType.cash,
  isActive: true,
  isDefault: false,
  createdAt: '',
);

List<OrderField> _fields(List<OrderFieldError> errors) =>
    errors.map((e) => e.field).toList();

void main() {
  group('SaveBookingScheduleController', () {
    SaveBookingScheduleController create() =>
        SaveBookingScheduleController.create(
          coolingDays: 2,
          coolingMode: CoolingPeriodMode.before,
        );

    test('create starts today → tomorrow with the shop cooling period', () {
      final values = create().values;
      expect(values.pickupDate, _today);
      expect(values.returnDate, _day(1));
      expect(values.coolingPeriodDays, 2);
      expect(values.coolingPeriodMode, CoolingPeriodMode.before);
    });

    test('a pickup after the return moves the return to the next day', () {
      final schedule = create()..setPickupDate(_day(5));
      expect(schedule.returnDate, _day(6));
      schedule.setPickupDate(_day(6));
      expect(schedule.returnDate, _day(6), reason: 'same day is allowed');
    });

    test('booked date follows a past pickup until picked by hand', () {
      final schedule = create();
      expect(schedule.bookedDateToSend, isNull);
      schedule.setPickupDate(_day(-3));
      expect(schedule.bookedDateToSend, _day(-3));
      schedule.setPickupDate(_day(3));
      expect(schedule.bookedDateToSend, isNull, reason: 'today is not sent');

      schedule
        ..setBookedDate(_day(-10))
        ..setPickupDate(_day(-2));
      expect(schedule.bookedDateToSend, _day(-10));
    });

    test('a booked date after the pickup is an error', () {
      final schedule = create()
        ..setPickupDate(_day(-2))
        ..setBookedDate(_day(-2))
        ..setPickupDate(_day(-5));
      // Picked by hand, so the booked date no longer follows the pickup.
      expect(schedule.bookedDate, _day(-2));
      expect(_fields(schedule.validate()), [OrderField.pickupDate]);
    });

    test('rental days count started 24-hour blocks plus extra days', () {
      final schedule = create()
        ..setPickupDate(_day(1))
        ..setReturnDate(_day(2));
      expect(schedule.rentalDays, 1);
      schedule.setReturnDate(_day(3));
      expect(schedule.rentalDays, 2);
      schedule
        ..setPickupTime(const ClockTimeEntity(hour: 10, minute: 0))
        ..setReturnTime(const ClockTimeEntity(hour: 11, minute: 0));
      expect(schedule.rentalDays, 3);
      schedule
        ..addExtraDay()
        ..addExtraDay()
        ..removeExtraDay();
      expect(schedule.effectiveRentalDays, 4);
    });

    test('edit has no extra days', () {
      final schedule = SaveBookingScheduleController.edit(
        _booking(pickup: _day(1), returnDate: _day(3)),
        fallbackCoolingMode: CoolingPeriodMode.after,
      )..addExtraDay();
      expect(schedule.extraDays, 0);
    });

    test('same-day times: return must be after pickup', () {
      final schedule = create()
        ..setPickupDate(_day(1))
        ..setReturnDate(_day(1))
        ..setPickupTime(const ClockTimeEntity(hour: 10, minute: 0));
      expect(
        schedule.setReturnTime(const ClockTimeEntity(hour: 9, minute: 0)),
        'Return time must be after pickup time',
      );
      expect(schedule.returnTime, isNull);
      schedule.setReturnTime(const ClockTimeEntity(hour: 12, minute: 0));

      final message = schedule.setPickupTime(
        const ClockTimeEntity(hour: 13, minute: 0),
      );
      expect(message, contains('Return time has been cleared'));
      expect(schedule.returnTime, isNull);
    });

    test('create return picker starts at the pickup, not before today', () {
      final schedule = create()..setPickupDate(_day(-3));
      expect(schedule.returnBounds.first, _today);
      schedule.setPickupDate(_day(4));
      expect(schedule.returnBounds.first, _day(4));
    });

    test('availability window: cooling widens it, past days are today', () {
      final schedule = create()
        ..setPickupDate(_day(3))
        ..setReturnDate(_day(5))
        ..setPickupTime(const ClockTimeEntity(hour: 10, minute: 0))
        ..setReturnTime(const ClockTimeEntity(hour: 18, minute: 0));
      // "before" 2 days: the start moves 2 days earlier and loses its time.
      var window = schedule.availabilityWindow;
      expect(window.pickupDate, _day(1));
      expect(window.pickupTime, isNull);
      expect(window.returnDate, _day(5));
      expect(window.returnTime, const ClockTimeEntity(hour: 18, minute: 0));

      schedule.toggleCoolingMode(); // after
      window = schedule.availabilityWindow;
      expect(window.pickupDate, _day(3));
      expect(window.pickupTime, const ClockTimeEntity(hour: 10, minute: 0));
      expect(window.returnDate, _day(7));
      expect(window.returnTime, isNull);

      schedule
        ..setCoolingDays(0)
        ..setPickupDate(_day(-3))
        ..setReturnDate(_day(-1));
      window = schedule.availabilityWindow;
      expect(window.pickupDate, _today);
      expect(window.pickupTime, isNull);
      expect(window.returnDate, _today);
    });

    test('availability window: a moved start keeps no time, even if it '
        'lands back on the pickup day', () {
      // Picked up today with 1 "before" cooling day: the start moves to
      // yesterday, then back to today — it still moved, so no time.
      final schedule = SaveBookingScheduleController.edit(
        _booking(
          pickup: _today,
          returnDate: _day(2),
          pickupTime: '10:00:00',
          coolingEnd: _day(-1),
          coolingType: CoolingPeriodMode.before,
        ),
        fallbackCoolingMode: CoolingPeriodMode.after,
      );
      var window = schedule.availabilityWindow;
      expect(window.pickupDate, _today);
      expect(window.pickupTime, isNull);

      schedule.setCoolingDays(0);
      window = schedule.availabilityWindow;
      expect(window.pickupDate, _today);
      expect(window.pickupTime, const ClockTimeEntity(hour: 10, minute: 0));
    });

    test('booked date follows a past pickup until picked', () {
      final schedule = create()..setPickupDate(_day(-5));
      expect(schedule.bookedDateToSend, _day(-5));

      schedule
        ..setBookedDate(_day(-7))
        ..setPickupDate(_day(-3));
      expect(schedule.bookedDateToSend, _day(-7));
    });

    test('edit restores dates, times and cooling days', () {
      final schedule = SaveBookingScheduleController.edit(
        _booking(
          pickup: _day(1),
          returnDate: _day(3),
          pickupTime: '10:30:00',
          returnTime: '18:00',
          coolingEnd: _day(5),
          coolingType: CoolingPeriodMode.after,
        ),
        fallbackCoolingMode: CoolingPeriodMode.before,
      );
      final values = schedule.values;
      expect(values.pickupDate, _day(1));
      expect(values.returnDate, _day(3));
      expect(values.pickupTime, const ClockTimeEntity(hour: 10, minute: 30));
      expect(values.returnTime, const ClockTimeEntity(hour: 18, minute: 0));
      expect(values.coolingPeriodDays, 2);
      expect(values.coolingPeriodMode, CoolingPeriodMode.after);
    });

    test('edit without a pickup date uses the day before the return', () {
      final schedule = SaveBookingScheduleController.edit(
        _booking(returnDate: _day(3)),
        fallbackCoolingMode: CoolingPeriodMode.after,
      );
      expect(schedule.pickupDate, _day(2));
      expect(schedule.values.coolingPeriodDays, 0);
    });

    test('edit: pickup can only move before the booked date if untouched', () {
      final schedule = SaveBookingScheduleController.edit(
        _booking(booked: _day(-2), pickup: _day(-4), returnDate: _day(1)),
        fallbackCoolingMode: CoolingPeriodMode.after,
      );
      expect(schedule.validate(), isEmpty, reason: 'saved legacy pickup');
      schedule.setPickupDate(_day(-3));
      expect(_fields(schedule.validate()), [OrderField.pickupDate]);
      expect(schedule.pickupBounds.first, _day(-2));
    });

    test('edit has no past-time rule', () {
      final schedule = SaveBookingScheduleController.edit(
        _booking(pickup: _today, returnDate: _today),
        fallbackCoolingMode: CoolingPeriodMode.after,
      );
      expect(
        schedule.setPickupTime(const ClockTimeEntity(hour: 0, minute: 0)),
        isNull,
      );
    });
  });

  group('SaveBookingSecurityController', () {
    SaveBookingSecurityController create({
      ({DateTime first, DateTime last})? range,
    }) => SaveBookingSecurityController(paidDateRange: () => range);

    test('empty, 0 and unpaid-without-amount are all "no deposit"', () {
      const none = BookingSecurityEntity(amount: 0, isPaid: false);
      final security = create();
      expect(security.values, none);
      expect(security.validate(), isEmpty);
      security.amount.text = '0';
      expect(security.values, none);
      security.setPaid(false);
      expect(security.values, none);
    });

    test('clearing a saved deposit is a change (sent as 0)', () {
      final security = create()
        ..prefill(_booking(securityAmount: 500, securityAccountId: 3));
      final before = security.values;
      security.amount.clear();
      expect(security.values, isNot(before));
      expect(security.values.amount, 0);
    });

    test('a booking saved without a deposit, left empty, is unchanged', () {
      final security = create()..prefill(_booking());
      final before = security.values;
      security.setPaid(!security.isPaid);
      expect(security.values, before);
    });

    test('a paid deposit needs an account', () {
      final security = create()..amount.text = '500';
      expect(_fields(security.validate()), [OrderField.security]);
      security.selectAccount(_account);
      expect(security.validate(), isEmpty);
      expect(security.values.accountId, 7);
      expect(security.values.isPaid, isTrue);
    });

    test('an unpaid deposit has no account and no paid date', () {
      final security = create(range: (first: _day(-5), last: _today))
        ..amount.text = '500'
        ..selectAccount(_account)
        ..setPaid(false);
      expect(security.validate(), isEmpty);
      expect(security.values.accountId, isNull);
      expect(security.values.paidDate, isNull);
    });

    test('paid date only with a range, kept inside it', () {
      final security = create()
        ..amount.text = '500'
        ..selectAccount(_account);
      expect(security.paidDateBounds, isNull);
      expect(security.values.paidDate, isNull);

      final ranged = create(range: (first: _day(-5), last: _today))
        ..amount.text = '500'
        ..selectAccount(_account);
      expect(ranged.values.paidDate, _today, reason: 'defaults to the last');
      ranged.setPaidDate(_day(-9));
      expect(ranged.values.paidDate, _day(-5));
    });

    test('edit keeps the saved account and blocks going below refunds', () {
      final security = create()
        ..prefill(
          _booking(securityAmount: 500, securityAccountId: 3, refunded: 200),
        );
      expect(security.values.amount, 500);
      expect(security.values.accountId, 3);
      expect(security.isPaidLocked, isTrue);
      security.setPaid(false);
      expect(security.isPaid, isTrue);

      security.amount.text = '100';
      expect(security.validate().single.message, contains('200'));
    });
  });

  group('SaveBookingOtherDetailsController', () {
    var vehicles = true;
    var jewellery = true;
    SaveBookingOtherDetailsController create() =>
        SaveBookingOtherDetailsController(
          hasVehicles: () => vehicles,
          hasTotalProductCount: () => jewellery,
        );
    setUp(() => vehicles = jewellery = true);

    test('create sends only filled fields, or nothing', () {
      final details = create();
      expect(details.createDetails, isNull);
      details
        ..locationFrom.text = ' Kochi '
        ..totalProductCount.text = '3';
      expect(
        details.createDetails,
        const BookingOtherDetailsEntity(
          locationFrom: 'Kochi',
          totalProductCount: 3,
        ),
      );
    });

    test('hidden fields are ignored', () {
      final details = create()
        ..locationFrom.text = 'Kochi'
        ..totalProductCount.text = '3';
      vehicles = false;
      jewellery = false;
      expect(details.createDetails, isNull);
    });

    test('edit sends all locations when one changed, and the count alone', () {
      final details = create()
        ..prefill(
          _booking(
            otherDetails: const BookingOtherDetailsEntity(
              locationStart: 'A',
              locationFrom: 'B',
              totalProductCount: 2,
            ),
          ),
        );
      final before = details.values;
      expect(details.changesFrom(before), isNull);

      details.locationFrom.clear();
      expect(
        details.changesFrom(before),
        const BookingOtherDetailsEntity(
          locationStart: 'A',
          locationFrom: '',
          locationTo: '',
        ),
      );

      details
        ..locationFrom.text = 'B'
        ..totalProductCount.text = '5';
      expect(
        details.changesFrom(before),
        const BookingOtherDetailsEntity(totalProductCount: 5),
      );

      // Cleared → sent as 0; empty or 0 on a booking without a count → no change.
      details.totalProductCount.clear();
      expect(
        details.changesFrom(before),
        const BookingOtherDetailsEntity(totalProductCount: 0),
      );
      // Removing the vehicle / jewellery lines hides the fields: no change.
      details.totalProductCount.text = '2';
      vehicles = false;
      jewellery = false;
      expect(details.changesFrom(before), isNull);
      vehicles = jewellery = true;

      final none = create()..prefill(_booking());
      final noneBefore = none.values;
      none.totalProductCount.text = '0';
      expect(none.changesFrom(noneBefore), isNull);
    });
  });

  group('SaveBookingChargesController', () {
    test('adds valid charges and sums them', () {
      final charges = SaveBookingChargesController();
      expect(charges.add(name: ' ', amount: 10), 'Please enter charge name');
      expect(charges.add(name: 'Ironing', amount: 0), contains('valid'));
      expect(charges.add(name: ' Ironing ', amount: 50), isNull);
      expect(charges.add(name: 'Delivery', amount: 100), isNull);
      expect(charges.total, 150);
      expect(charges.values.first.name, 'Ironing');

      charges.remove(charges.values.first);
      expect(charges.values, const [
        AdditionalChargeRequestEntity(name: 'Delivery', amount: 100),
      ]);
    });

    test('prefill skips charges without a name or amount; keeps saved ids', () {
      final charges = SaveBookingChargesController()
        ..prefill(const [
          AdditionalChargesEntity(id: 4, name: 'Delivery', amount: 100),
          AdditionalChargesEntity(name: 'Ironing', amount: 50),
          AdditionalChargesEntity(name: 'No amount'),
          AdditionalChargesEntity(amount: 30),
        ]);

      expect(charges.values, const [
        AdditionalChargeRequestEntity(id: 4, name: 'Delivery', amount: 100),
        AdditionalChargeRequestEntity(name: 'Ironing', amount: 50),
      ]);
    });
  });

  group('SaveBookingDocumentsController', () {
    DocumentFileEntity file(String name) =>
        DocumentFileEntity(name: name, path: '', bytes: const [1]);

    test('keeps at most four documents', () {
      final docs = SaveBookingDocumentsController();
      expect(docs.add([file('a'), file('b'), file('c')]), isNull);
      expect(docs.add([file('d'), file('e')]), contains('Only 1'));
      expect(docs.values.length, 4);
      expect(docs.isFull, isTrue);
      expect(docs.add([file('f')]), 'Maximum 4 documents allowed');
    });

    test('edit: saved documents by URL, removed URLs, new files', () {
      final docs = SaveBookingDocumentsController()
        ..prefill(['https://x.com/docs/id.pdf', 'https://x.com/docs/b.png']);
      final before = docs.values;
      expect(before.first.name, 'id.pdf');

      docs
        ..remove(before.first)
        ..add([file('new.png')]);
      expect(docs.removedUrlsSince(before), ['https://x.com/docs/id.pdf']);
      expect(docs.newFiles.map((d) => d.name), ['new.png']);
    });
  });
}
