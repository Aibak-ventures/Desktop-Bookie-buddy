import 'dart:convert';

import 'package:bookie_buddy_shared/core/core/constants/enums/booking_status_enums.dart';
import 'package:bookie_buddy_shared/core/features/client/domain/entities/client_request_entity/client_request_entity.dart';
import 'package:bookie_buddy_shared/core/features/product/domain/entities/product_info_entity/product_info_entity.dart';
import 'package:bookie_buddy_web/core/constants/enums/shop_based_enums.dart';
import 'package:bookie_buddy_web/features/booking/data/models/booking_request_model/booking_request_model.dart';
import 'package:bookie_buddy_web/features/booking/data/models/old_booking_create_request_model/old_booking_create_request_model.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_request_entity/booking_request_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_schedule_entity/booking_schedule_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_variant_entity/booking_variant_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/old_booking_create_entity/old_booking_create_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_selected_entity/product_selected_entity.dart';
import 'package:flutter_test/flutter_test.dart';

/// Pins `OldBookingCreateRequestModel.toJson` to what the old create
/// screen's old-booking tab sends (`BookingRequestBuilder
/// .buildOldBookingRequest` → `BookingRequestModel.toBookingJson`).
void main() {
  Map<String, dynamic> wire(Map<String, dynamic> json) =>
      jsonDecode(jsonEncode(json)) as Map<String, dynamic>;
  Map<String, dynamic> newJson(OldBookingCreateEntity e) =>
      wire(OldBookingCreateRequestModel.fromEntity(e).toJson());
  Map<String, dynamic> oldJson(BookingRequestEntity e) =>
      wire(BookingRequestModel.fromEntity(e).toBookingJson());

  final schedule = BookingScheduleEntity(
    pickupDate: DateTime(2026, 3, 5),
    returnDate: DateTime(2026, 3, 7),
    coolingPeriodDays: 0,
    coolingPeriodMode: CoolingPeriodMode.after,
  );

  // The old builder multiplies the unit price by the days before sending;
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
  );
  const newLine = BookingVariantEntity(
    variantId: 11,
    quantity: 2,
    lineAmount: 600,
  );

  test('full old booking sends the same JSON as the old screen', () {
    final old = oldJson(
      const BookingRequestEntity(
        clientId: 9,
        staffId: 3,
        address: 'MG Road',
        bookedDate: '01-03-2026',
        pickupDate: '05-03-2026',
        returnDate: '07-03-2026',
        // 600 − 100 discount + 50 tax
        advanceAmount: 550,
        discountAmount: 100,
        taxAmount: 50,
        deliveryStatus: DeliveryStatus.returned,
        bookingStatus: BookingStatus.completed,
        description: 'note',
        oldBookingAccountId: 21,
      ).copyWith(products: [oldLine()]),
    );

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

    expect(created, old);
  });

  test('minimal old booking with a new client and no staff matches', () {
    const client = ClientRequestEntity(name: 'Ravi', phone1: '+919876543210');
    final old = oldJson(
      BookingRequestEntity(
        client: client,
        pickupDate: '05-03-2026',
        returnDate: '07-03-2026',
        advanceAmount: 600,
        deliveryStatus: DeliveryStatus.returned,
        bookingStatus: BookingStatus.completed,
        oldBookingAccountId: 21,
        products: [oldLine()],
      ),
    );

    final created = newJson(
      OldBookingCreateEntity(
        schedule: schedule,
        newClient: client,
        variants: const [newLine],
        accountId: 21,
      ),
    );

    expect(created, old);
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
