import 'dart:convert';

import 'package:bookie_buddy_shared/core/core/common/entities/additional_charge_request_entity/additional_charge_request_entity.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/booking_status_enums.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_other_details_entity/booking_other_details_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/measurement_value_entity/measurement_value_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/person_measurements_entity/person_measurements_entity.dart';
import 'package:bookie_buddy_shared/core/features/client/domain/entities/client_request_entity/client_request_entity.dart';
import 'package:bookie_buddy_web/core/common/entities/clock_time_entity/clock_time_entity.dart';
import 'package:bookie_buddy_web/core/constants/enums/shop_based_enums.dart';
import 'package:bookie_buddy_web/features/booking/data/models/booking_create_request_model/booking_create_request_model.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_create_entity/booking_create_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_payment_request_entity/booking_payment_request_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_schedule_entity/booking_schedule_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_variant_entity/booking_variant_entity.dart';
import 'package:flutter_test/flutter_test.dart';

/// Pins `BookingCreateRequestModel.toJson` to the JSON the old create
/// screen sent for the same booking (captured before it was removed).
void main() {
  // Compared as sent (after JSON encoding).
  Map<String, dynamic> wire(Map<String, dynamic> json) =>
      jsonDecode(jsonEncode(json)) as Map<String, dynamic>;
  Map<String, dynamic> newJson(BookingCreateEntity e) =>
      wire(BookingCreateRequestModel.fromEntity(e).toJson());

  final pickup = DateTime(2026, 3, 5);
  final ret = DateTime(2026, 3, 7);
  final booked = DateTime(2026, 3, 1);
  const people = [
    PersonMeasurementsEntity(
      name: 'Afnan',
      measurements: [
        MeasurementValueEntity(name: 'chest', key: 'chest', value: '30'),
      ],
    ),
  ];

  const newLine = BookingVariantEntity(
    variantId: 11,
    quantity: 2,
    lineAmount: 600,
    peopleMeasurements: people,
    runningKilometers: '1200',
  );
  const charge = AdditionalChargeRequestEntity(
    id: 4,
    name: 'Ironing',
    amount: 50,
  );
  const details = BookingOtherDetailsEntity(
    locationFrom: 'Kochi',
    totalProductCount: 3,
  );

  test('full booking sends the same JSON as the old create screen did', () {
    const expected = <String, dynamic>{
      'client_id': 9,
      'staff_id': 3,
      'client_address': 'MG Road',
      'booked_date': '01-03-2026',
      'pickup_date': '05-03-2026T10:30:00',
      'return_date': '07-03-2026T18:00:00',
      'cooling_period_end': '09-03-2026T23:59:59',
      'advance_amount': 400,
      'security_amount': 500,
      'security_amount_is_paid': true,
      'security_paid_at': '02-03-2026',
      'discount_amount': 100,
      'purchase_mode': 'normal',
      'description': 'note',
      'payments': [
        {'account_id': 1, 'amount': 300},
        {'account_id': 2, 'amount': 100},
      ],
      'delivery_status': 'booked',
      'variants': [
        {
          'id': 11,
          'amount': 600,
          'quantity': 2,
          'measurements': {
            'Afnan': {'chest': '30'},
            'running_kilometers': '1200',
          },
        },
      ],
      'details': {'location_from': 'Kochi', 'total_product_count': 3},
      'additional_charges': [
        {'id': 4, 'name': 'Ironing', 'amount': 50},
      ],
      'send_invoice': true,
      'cooling_period_type': 'after',
      'security_account_id': 21,
      'apply_tax': true,
      'pickup_time': '10:30',
      'return_time': '18:00',
    };

    final created = newJson(
      BookingCreateEntity(
        schedule: BookingScheduleEntity(
          pickupDate: pickup,
          returnDate: ret,
          pickupTime: const ClockTimeEntity(hour: 10, minute: 30),
          returnTime: const ClockTimeEntity(hour: 18, minute: 0),
          coolingPeriodDays: 2,
          coolingPeriodMode: CoolingPeriodMode.after,
        ),
        bookedDate: booked,
        clientId: 9,
        clientAddress: 'MG Road',
        staffId: 3,
        variants: const [newLine],
        additionalCharges: const [charge],
        discountAmount: 100,
        advancePayments: const [
          BookingPaymentRequestEntity(accountId: 1, amount: 300),
          BookingPaymentRequestEntity(accountId: 2, amount: 100),
        ],
        security: BookingSecurityEntity(
          amount: 500,
          isPaid: true,
          paidDate: DateTime(2026, 3, 2),
          accountId: 21,
        ),
        deliveryStatus: DeliveryStatus.booked,
        otherDetails: details,
        description: 'note',
        sendInvoice: true,
        isTaxApplied: true,
      ),
    );

    expect(created, expected);
  });

  test('minimal booking with a new client matches too', () {
    const client = ClientRequestEntity(name: 'Ravi', phone1: '+919876543210');
    const expected = <String, dynamic>{
      'staff_id': 3,
      'client': {'client_name': 'Ravi', 'phone_1_e164': '+919876543210'},
      'client_address': '',
      'pickup_date': '05-03-2026T00:00:00',
      'return_date': '07-03-2026T23:59:00',
      'discount_amount': 0,
      'purchase_mode': 'normal',
      'delivery_status': 'booked',
      'variants': [
        {
          'id': 11,
          'amount': 600,
          'quantity': 2,
          'measurements': {
            'Afnan': {'chest': '30'},
            'running_kilometers': '1200',
          },
        },
      ],
      'send_invoice': false,
    };

    final created = newJson(
      BookingCreateEntity(
        schedule: BookingScheduleEntity(
          pickupDate: pickup,
          returnDate: ret,
          coolingPeriodDays: 0,
          coolingPeriodMode: CoolingPeriodMode.after,
        ),
        newClient: client,
        staffId: 3,
        variants: const [newLine],
        deliveryStatus: DeliveryStatus.booked,
      ),
    );

    expect(created, expected);
    // No times → start/end of day; 0 cooling days → no cooling keys.
    expect(created['pickup_date'], '05-03-2026T00:00:00');
    expect(created['return_date'], '07-03-2026T23:59:00');
    expect(created.containsKey('cooling_period_end'), isFalse);
  });

  test("a new client's GSTIN is sent as gst_number", () {
    final created = newJson(
      BookingCreateEntity(
        schedule: BookingScheduleEntity(
          pickupDate: pickup,
          returnDate: ret,
          coolingPeriodDays: 0,
          coolingPeriodMode: CoolingPeriodMode.after,
        ),
        newClient: const ClientRequestEntity(
          name: 'Ravi',
          phone1: '+919876543210',
          gstNumber: '27ABCDE1234F1Z5',
        ),
        staffId: 3,
        variants: const [newLine],
        deliveryStatus: DeliveryStatus.booked,
      ),
    );
    expect(created['client'], {
      'client_name': 'Ravi',
      'phone_1_e164': '+919876543210',
      'gst_number': '27ABCDE1234F1Z5',
    });
  });

  test('a deposit of 0 sends no security fields', () {
    final created = newJson(
      BookingCreateEntity(
        schedule: BookingScheduleEntity(
          pickupDate: pickup,
          returnDate: ret,
          coolingPeriodDays: 0,
          coolingPeriodMode: CoolingPeriodMode.after,
        ),
        staffId: 3,
        variants: const [newLine],
        deliveryStatus: DeliveryStatus.booked,
        security: const BookingSecurityEntity(
          amount: 0,
          isPaid: true,
          accountId: 21,
        ),
      ),
    );
    expect(created.keys.where((k) => k.startsWith('security')), isEmpty);
  });

  test('advance amount is the sum of the payments', () {
    final entity = BookingCreateEntity(
      schedule: BookingScheduleEntity(
        pickupDate: pickup,
        returnDate: ret,
        coolingPeriodDays: 0,
        coolingPeriodMode: CoolingPeriodMode.after,
      ),
      staffId: 3,
      variants: const [],
      deliveryStatus: DeliveryStatus.booked,
      advancePayments: const [
        BookingPaymentRequestEntity(accountId: 1, amount: 250),
        BookingPaymentRequestEntity(accountId: 2, amount: 150),
      ],
    );
    expect(entity.advanceAmount, 400);
  });
}
