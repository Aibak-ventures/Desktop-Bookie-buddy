import 'package:bookie_buddy_shared/core/core/common/entities/additional_charge_request_entity/additional_charge_request_entity.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/booking_status_enums.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/payment_method_enums.dart';
import 'package:bookie_buddy_shared/core/features/client/domain/entities/client_request_entity/client_request_entity.dart';
import 'package:bookie_buddy_web/core/common/entities/clock_time_entity/clock_time_entity.dart';
import 'package:bookie_buddy_web/core/constants/enums/shop_based_enums.dart';
import 'package:bookie_buddy_web/features/booking/data/models/booking_update_request_model/booking_update_request_model.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_schedule_entity/booking_schedule_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_update_entity/booking_update_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_variant_entity/booking_variant_entity.dart';
import 'package:flutter_test/flutter_test.dart';

/// Pins `BookingUpdateRequestModel.toJson` to the wire format the old
/// `_buildPartialUpdateRequest` (edit_booking_submission_handler.dart) sent.
void main() {
  Map<String, dynamic> json(BookingUpdateEntity e) =>
      BookingUpdateRequestModel.fromEntity(e).toJson();

  final pickup = DateTime(2026, 3, 5);
  final ret = DateTime(2026, 3, 7);

  group('schedule', () {
    test('dates with times + cooling after', () {
      final out = json(
        BookingUpdateEntity(
          schedule: BookingScheduleEntity(
            pickupDate: pickup,
            returnDate: ret,
            pickupTime: const ClockTimeEntity(hour: 10, minute: 30),
            returnTime: const ClockTimeEntity(hour: 18, minute: 0),
            coolingPeriodDays: 2,
            coolingPeriodMode: CoolingPeriodMode.after,
          ),
        ),
      );
      expect(out, {
        'pickup_date': '05-03-2026T10:30:00',
        'return_date': '07-03-2026T18:00:00',
        'pickup_time': '10:30',
        'return_time': '18:00',
        'cooling_period_end': '09-03-2026T23:59:59',
        'cooling_period_type': CoolingPeriodMode.after.value,
      });
    });

    test('no times → start/end of day, no *_time keys', () {
      final out = json(
        BookingUpdateEntity(
          schedule: BookingScheduleEntity(
            pickupDate: pickup,
            returnDate: ret,
            coolingPeriodDays: 1,
            coolingPeriodMode: CoolingPeriodMode.before,
          ),
        ),
      );
      expect(out['pickup_date'], '05-03-2026T00:00:00');
      expect(out['return_date'], '07-03-2026T23:59:00');
      expect(out.containsKey('pickup_time'), isFalse);
      expect(out.containsKey('return_time'), isFalse);
      // "before" counts back from pickup, at the start of the day.
      expect(out['cooling_period_end'], '04-03-2026T00:00:00');
    });

    test('cooling-only change omits pickup_date', () {
      final out = json(
        BookingUpdateEntity(
          includePickupDate: false,
          schedule: BookingScheduleEntity(
            pickupDate: pickup,
            returnDate: ret,
            coolingPeriodDays: 0,
            coolingPeriodMode: CoolingPeriodMode.after,
          ),
        ),
      );
      expect(out.containsKey('pickup_date'), isFalse);
      expect(out['return_date'], '07-03-2026T23:59:00');
      expect(out['cooling_period_end'], '07-03-2026T23:59:59');
    });

    test('negative cooling days → no cooling keys', () {
      final out = json(
        BookingUpdateEntity(
          schedule: BookingScheduleEntity(
            pickupDate: pickup,
            returnDate: ret,
            coolingPeriodDays: -1,
            coolingPeriodMode: CoolingPeriodMode.after,
          ),
        ),
      );
      expect(out.containsKey('cooling_period_end'), isFalse);
      expect(out.containsKey('cooling_period_type'), isFalse);
    });
  });

  test('client is a nested object; empty address is still sent', () {
    final out = json(
      const BookingUpdateEntity(
        client: ClientRequestEntity(
          id: 7,
          name: 'Asha',
          phone1: '+919999999999',
        ),
        clientAddress: '',
      ),
    );
    expect(out['client'], {
      'id': 7,
      'client_name': 'Asha',
      'phone_1_e164': '+919999999999',
    });
    expect(out['client_address'], '');
  });

  test('client GSTIN: sent when set, empty when cleared, else left out', () {
    Map<String, dynamic> client(String? gstNumber) =>
        json(
              BookingUpdateEntity(
                client: ClientRequestEntity(name: 'Asha', gstNumber: gstNumber),
              ),
            )['client']
            as Map<String, dynamic>;

    expect(client('27ABCDE1234F1Z5')['gst_number'], '27ABCDE1234F1Z5');
    expect(client('')['gst_number'], '');
    expect(client(null).containsKey('gst_number'), isFalse);
  });

  group('amounts', () {
    test('paid deposit sends paid flag + date', () {
      final out = json(
        BookingUpdateEntity(
          amounts: BookingAmountsUpdateEntity(
            securityAmount: 500,
            isSecurityPaid: true,
            securityPaidDate: DateTime(2026, 3, 1),
            discountAmount: 50,
          ),
          securityAccountId: 3,
        ),
      );
      expect(out, {
        'security_amount': 500,
        'security_amount_is_paid': true,
        'security_paid_at': '01-03-2026',
        'discount_amount': 50,
        'security_account_id': 3,
      });
    });

    test('cleared deposit/discount → sent as 0, paid flag omitted', () {
      final out = json(
        const BookingUpdateEntity(
          amounts: BookingAmountsUpdateEntity(
            securityAmount: 0,
            isSecurityPaid: true,
            discountAmount: 0,
          ),
        ),
      );
      expect(out['security_amount'], 0);
      expect(out.containsKey('security_amount_is_paid'), isFalse);
      expect(out['discount_amount'], 0);
    });
  });

  test('variants, charges, enums, description', () {
    final out = json(
      const BookingUpdateEntity(
        variants: [
          BookingVariantEntity(variantId: 11, quantity: 2, lineAmount: 600),
        ],
        additionalCharges: [
          AdditionalChargeRequestEntity(id: 4, name: 'Delivery', amount: 100),
          AdditionalChargeRequestEntity(name: 'Ironing', amount: 50),
        ],
        purchaseMode: PurchaseMode.normal,
        deliveryStatus: DeliveryStatus.booked,
        description: 'note',
      ),
    );
    expect(out['variants'], [
      {'id': 11, 'quantity': 2, 'amount': 600},
    ]);
    expect(out['additional_charges'], [
      {'id': 4, 'name': 'Delivery', 'amount': 100},
      {'name': 'Ironing', 'amount': 50},
    ]);
    expect(out['purchase_mode'], PurchaseMode.normal.value);
    expect(out['delivery_status'], DeliveryStatus.booked.value);
    expect(out['description'], 'note');
  });

  test('all charges removed → empty list is sent', () {
    final out = json(const BookingUpdateEntity(additionalCharges: []));
    expect(out['additional_charges'], isEmpty);
    expect(out.containsKey('additional_charges'), isTrue);
  });

  test('send_invoice only when true; empty entity sends nothing', () {
    expect(json(const BookingUpdateEntity()), isEmpty);
    expect(json(const BookingUpdateEntity(sendInvoice: true)), {
      'send_invoice': true,
    });
  });
}
