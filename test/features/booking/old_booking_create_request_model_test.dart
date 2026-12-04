import 'dart:convert';

import 'package:bookie_buddy_shared/core/features/client/domain/entities/client_request_entity/client_request_entity.dart';
import 'package:bookie_buddy_web/core/constants/enums/shop_based_enums.dart';
import 'package:bookie_buddy_web/features/booking/data/models/old_booking_create_request_model/old_booking_create_request_model.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_schedule_entity/booking_schedule_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_variant_entity/booking_variant_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/old_booking_create_entity/old_booking_create_entity.dart';
import 'package:flutter_test/flutter_test.dart';

/// Pins `OldBookingCreateRequestModel.toJson` to the JSON the old create
/// screen's old-booking tab sent (captured before it was removed).
void main() {
  Map<String, dynamic> wire(Map<String, dynamic> json) =>
      jsonDecode(jsonEncode(json)) as Map<String, dynamic>;
  Map<String, dynamic> newJson(OldBookingCreateEntity e) =>
      wire(OldBookingCreateRequestModel.fromEntity(e).toJson());

  final schedule = BookingScheduleEntity(
    pickupDate: DateTime(2026, 3, 5),
    returnDate: DateTime(2026, 3, 7),
    coolingPeriodDays: 0,
    coolingPeriodMode: CoolingPeriodMode.after,
  );

  const newLine = BookingVariantEntity(
    variantId: 11,
    quantity: 2,
    lineAmount: 600,
  );

  test('full old booking sends the same JSON as the old screen did', () {
    const expected = <String, dynamic>{
      'client_id': 9,
      'staff_id': 3,
      'client_address': 'MG Road',
      'booked_date': '01-03-2026',
      'pickup_date': '05-03-2026T00:00:00',
      'return_date': '07-03-2026T23:59:00',
      'advance_amount': 550,
      'discount_amount': 100,
      'description': 'note',
      'delivery_status': 'returned',
      'booking_status': 'completed',
      'variants': [
        {'id': 11, 'amount': 600, 'quantity': 2},
      ],
      'send_invoice': false,
      'account_id': 21,
      'tax_amount': 50,
    };

    final created = newJson(
      OldBookingCreateEntity(
        schedule: schedule,
        bookedDate: DateTime(2026, 3, 1),
        clientId: 9,
        clientAddress: 'MG Road',
        staffId: 3,
        variants: const [newLine],
        discountAmount: 100,
        taxAmount: 50,
        accountId: 21,
        description: 'note',
      ),
    );

    expect(created, expected);
  });

  test('minimal old booking with a new client and no staff matches', () {
    const client = ClientRequestEntity(name: 'Ravi', phone1: '+919876543210');
    const expected = <String, dynamic>{
      'client': {'client_name': 'Ravi', 'phone_1_e164': '+919876543210'},
      'pickup_date': '05-03-2026T00:00:00',
      'return_date': '07-03-2026T23:59:00',
      'advance_amount': 600,
      'delivery_status': 'returned',
      'booking_status': 'completed',
      'variants': [
        {'id': 11, 'amount': 600, 'quantity': 2},
      ],
      'send_invoice': false,
      'account_id': 21,
    };

    final created = newJson(
      OldBookingCreateEntity(
        schedule: schedule,
        newClient: client,
        variants: const [newLine],
        accountId: 21,
      ),
    );

    expect(created, expected);
    expect(created['advance_amount'], 600, reason: 'paid in full');
    expect(created['pickup_date'], '05-03-2026T00:00:00');
    expect(created['return_date'], '07-03-2026T23:59:00');
  });

  test('total is the lines minus the discount plus the tax', () {
    final entity = OldBookingCreateEntity(
      schedule: schedule,
      variants: const [
        newLine,
        BookingVariantEntity(variantId: 12, quantity: 1, lineAmount: 400),
      ],
      discountAmount: 150,
      taxAmount: 30,
      accountId: 21,
    );
    expect(entity.totalAmount, 880);
  });
}
