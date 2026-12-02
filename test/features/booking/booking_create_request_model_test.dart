import 'dart:convert';

import 'package:bookie_buddy_shared/core/core/common/entities/additional_charge_request_entity/additional_charge_request_entity.dart';
import 'package:bookie_buddy_shared/core/core/common/entities/additional_charges_entity/additional_charges_entity.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/booking_status_enums.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/payment_method_enums.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_other_details_entity/booking_other_details_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/measurement_value_entity/measurement_value_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/person_measurements_entity/person_measurements_entity.dart';
import 'package:bookie_buddy_shared/core/features/client/domain/entities/client_request_entity/client_request_entity.dart';
import 'package:bookie_buddy_shared/core/features/product/domain/entities/product_info_entity/product_info_entity.dart';
import 'package:bookie_buddy_web/core/common/entities/clock_time_entity/clock_time_entity.dart';
import 'package:bookie_buddy_web/core/constants/enums/shop_based_enums.dart';
import 'package:bookie_buddy_web/features/booking/data/models/booking_create_request_model/booking_create_request_model.dart';
import 'package:bookie_buddy_web/features/booking/data/models/booking_request_model/booking_request_model.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_create_entity/booking_create_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_payment_request_entity/booking_payment_request_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_request_entity/booking_request_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_schedule_entity/booking_schedule_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_variant_entity/booking_variant_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_selected_entity/product_selected_entity.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Pins `BookingCreateRequestModel.toJson` to what the old create screen
/// sends (`BookingRequestModel.toBookingJson`) for the same booking.
void main() {
  // Compared as sent: the old model leaves nested models for Dio to encode.
  Map<String, dynamic> wire(Map<String, dynamic> json) =>
      jsonDecode(jsonEncode(json)) as Map<String, dynamic>;
  Map<String, dynamic> newJson(BookingCreateEntity e) =>
      wire(BookingCreateRequestModel.fromEntity(e).toJson());
  Map<String, dynamic> oldJson(BookingRequestEntity e) =>
      wire(BookingRequestModel.fromEntity(e).toBookingJson());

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

  // The old screen sends the unit price already multiplied by the days;
  // the line total is that × quantity.
  ProductSelectedEntity oldLine() => const ProductSelectedEntity(
    variant: ProductInfoEntity(
      id: 1,
      variantId: 11,
      productId: 1,
      name: 'Dress',
      thumbnailImage: null,
      quantity: 2,
      fabricLength: 0,
      amount: 300,
    ),
    amount: 300,
    quantity: 2,
    peopleMeasurements: people,
    runningKilometers: '1200',
  );
  const newLine = BookingVariantEntity(
    variantId: 11,
    quantity: 2,
    lineAmount: 600,
    peopleMeasurements: people,
    runningKilometers: '1200',
  );
  const oldCharge = AdditionalChargesEntity(
    id: 4,
    name: 'Ironing',
    amount: 50,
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

  test('full booking sends the same JSON as the old create screen', () {
    final old = oldJson(
      BookingRequestEntity(
        clientId: 9,
        staffId: 3,
        address: 'MG Road',
        bookedDate: '01-03-2026',
        pickupDate: '05-03-2026',
        returnDate: '07-03-2026',
        pickupTime: const TimeOfDay(hour: 10, minute: 30),
        returnTime: const TimeOfDay(hour: 18, minute: 0),
        coolingPeriodDate: '09-03-2026',
        coolingPeriodType: CoolingPeriodMode.after,
        securityAmount: 500,
        isSecurityPaid: true,
        securityPaidDate: '02-03-2026',
        securityPaymentAccountId: 21,
        discountAmount: 100,
        purchaseMode: PurchaseMode.normal.value,
        advanceAmount: 400,
        payments: const [
          BookingPaymentRequestEntity(accountId: 1, amount: 300),
          BookingPaymentRequestEntity(accountId: 2, amount: 100),
        ],
        deliveryStatus: DeliveryStatus.booked,
        products: [oldLine()],
        otherDetails: details,
        additionalCharges: const [oldCharge],
        description: 'note',
        sendPdfToWhatsApp: true,
        isTaxApplied: true,
      ),
    );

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

    expect(created, old);
  });

  test('minimal booking with a new client matches too', () {
    const client = ClientRequestEntity(name: 'Ravi', phone1: '+919876543210');
    final old = oldJson(
      BookingRequestEntity(
        client: client,
        staffId: 3,
        address: '',
        pickupDate: '05-03-2026',
        returnDate: '07-03-2026',
        discountAmount: 0,
        purchaseMode: PurchaseMode.normal.value,
        deliveryStatus: DeliveryStatus.booked,
        products: [oldLine()],
      ),
    );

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

    expect(created, old);
    // No times → start/end of day; 0 cooling days → no cooling keys.
    expect(created['pickup_date'], '05-03-2026T00:00:00');
    expect(created['return_date'], '07-03-2026T23:59:00');
    expect(created.containsKey('cooling_period_end'), isFalse);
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
