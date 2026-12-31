import 'package:bookie_buddy_shared/core/core/common/utils/date_time_extensions.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/booking_rental_unit_enum.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/booking_status_enums.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/cooling_period_mode_enum.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/main_service_type_enums.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/payment_method_enums.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_details_entity/booking_details_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_other_details_entity/booking_other_details_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_payment_history_entity/booking_payment_history_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_security_payment_entity/booking_security_payment_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/measurement_value_entity/measurement_value_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/person_measurements_entity/person_measurements_entity.dart';
import 'package:bookie_buddy_shared/core/features/client/domain/entities/client_entity/client_entity.dart';
import 'package:bookie_buddy_shared/core/features/product/domain/entities/product_info_entity/product_info_entity.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_form_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_selected_entity/product_selected_entity.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:phone_form_field/phone_form_field.dart';

final _today = DateTime.now().dateOnly;
DateTime _day(int offset) => _today.add(Duration(days: offset));
String _ymd(DateTime d) =>
    '${d.year}-${d.month.toString().padLeft(2, '0')}-'
    '${d.day.toString().padLeft(2, '0')}';

ProductInfoEntity _item({
  required int id,
  required MainServiceType type,
  required int lineAmount,
  int quantity = 1,
  List<PersonMeasurementsEntity> people = const [],
}) => ProductInfoEntity(
  id: id,
  variantId: id,
  productId: id,
  name: 'P$id',
  thumbnailImage: null,
  quantity: quantity,
  fabricLength: 0,
  amount: lineAmount,
  mainServiceType: type,
  peopleMeasurements: people,
);

/// Picked up tomorrow, returned three rental days later.
BookingDetailsEntity _booking({
  List<ProductInfoEntity>? items,
  int? discount,
  int? security,
  int paidAmount = 0,
  String? description = 'note',
  List<String> documents = const [],
  BookingOtherDetailsEntity otherDetails = const BookingOtherDetailsEntity(),
  String? clientGstNumber,
}) => BookingDetailsEntity(
  id: 40,
  invoiceId: 'B-1',
  createdAt: _ymd(_today),
  bookedDate: _ymd(_today),
  pickupDate: _ymd(_day(1)),
  returnDate: _ymd(_day(4)),
  totalAmount: 0,
  totalAmountWithSecurity: 0,
  discountAmount: discount,
  paidAmount: paidAmount,
  paidAmountWithSecurity: 0,
  totalPayable: 0,
  purchaseMode: PurchaseMode.normal,
  bookingStatus: BookingStatus.upcoming,
  paymentStatus: PaymentStatus.pending,
  deliveryStatus: DeliveryStatus.booked,
  staffId: 3,
  staffName: 'Ravi',
  otherDetails: otherDetails,
  address: 'MG Road',
  client: ClientEntity(
    id: 9,
    name: 'Afnan',
    phone1: '+919876543210',
    gstNumber: clientGstNumber,
  ),
  description: description,
  bookedItems:
      items ?? [_item(id: 1, type: MainServiceType.vehicle, lineAmount: 900)],
  securityTransactionSummary: BookingSecuritySummaryEntity(
    totalSecurityAmount: security ?? 0,
    totalRefunded: 0,
    totalDeducted: 0,
    pendingDeposit: security ?? 0,
  ),
  securityPayment: security == null
      ? null
      : BookingSecurityPaymentEntity(amount: security, accountId: 5),
  isSecurityPaid: security != null,
  pickupTime: null,
  returnTime: null,
  refundTotal: 0,
  refundableBalance: 0,
  documents: documents,
  rentalUnit: BookingRentalUnit.daily,
  balanceAmount: 0,
);

SaveBookingFormController _edit(BookingDetailsEntity booking) =>
    SaveBookingFormController.edit(
      booking,
      fallbackCoolingMode: CoolingPeriodMode.after,
    );

ProductSelectedEntity _line(MainServiceType type, int amount) =>
    ProductSelectedEntity(
      variant: ProductInfoEntity(
        id: type.index + 1,
        variantId: type.index + 1,
        productId: 1,
        name: type.name,
        thumbnailImage: null,
        quantity: 1,
        fabricLength: 0,
        amount: amount,
        mainServiceType: type,
      ),
      amount: amount,
      quantity: 1,
    );

List<OrderField> _fields(List<OrderFieldError> errors) =>
    errors.map((e) => e.field).toSet().toList();

void main() {
  group('create', () {
    SaveBookingFormController create() =>
        SaveBookingFormController.create(shop: null, settings: null);

    test('an empty form is clean and lists what is missing', () {
      final form = create();
      expect(form.isDirty, isFalse);
      expect(
        _fields(form.validate()),
        containsAll([
          OrderField.products,
          OrderField.clientName,
          OrderField.phone1,
          OrderField.staff,
        ]),
      );
    });

    test('rental days multiply only services rented by date', () {
      final form = create()
        ..schedule.setPickupDate(_day(1))
        ..schedule.setReturnDate(_day(4))
        ..cart.prefill([
          _line(MainServiceType.vehicle, 100),
          _line(MainServiceType.jewellery, 200),
        ]);
      expect(form.schedule.effectiveRentalDays, 3);
      expect(form.productTotal, 500);
      expect(form.values.variants.map((v) => v.lineAmount), [300, 200]);

      form.schedule.addExtraDay();
      expect(form.productTotal, 600);
    });

    test('percentage discount is taken from products + charges', () {
      final form = create()
        ..cart.prefill([_line(MainServiceType.jewellery, 900)])
        ..charges.add(name: 'Ironing', amount: 100)
        ..discount.setPercentage(true)
        ..discount.text = '10';
      expect(form.discountAmount, 100);
      expect(form.payableTotal, 900);

      form.discount.setPercentage(false);
      expect(form.discount.text, '100', reason: 'converted back to amount');
    });

    test('a percentage discount may have decimals', () {
      final form = create()
        ..cart.prefill([_line(MainServiceType.jewellery, 1000)])
        ..discount.setPercentage(true)
        ..discount.text = '12.5';
      expect(form.discountAmount, 125);

      form
        ..discount.setPercentage(false)
        ..discount.text = '333'
        ..discount.setPercentage(true);
      expect(form.discount.text, '33.3', reason: 'amount → 2-decimal %');
    });

    test('a discount above the total is an error', () {
      final form = create()
        ..cart.prefill([_line(MainServiceType.jewellery, 100)])
        ..discount.text = '150';
      expect(_fields(form.validate()), contains(OrderField.discount));
    });

    test('Continue checks only the client and staff; Confirm the products', () {
      final form = create()..discount.text = '999';
      expect(_fields(form.validateFirstStep()), [
        OrderField.clientName,
        OrderField.phone1,
        OrderField.staff,
      ]);

      form
        ..client.name.text = 'Ravi'
        ..client.phone1.value = PhoneNumber.parse('+919876543210');
      form.staff.prefill(id: 3, name: 'Staff');
      expect(form.validateFirstStep(), isEmpty, reason: 'discount is step 2');
      expect(
        _fields(form.validate()),
        contains(OrderField.products),
        reason: 'no products: Confirm still stops',
      );
    });

    test('balance is the payable total less the advance', () {
      final form = create()
        ..cart.prefill([_line(MainServiceType.jewellery, 500)])
        ..advance.amount.text = '200';
      expect(form.paidAmount, 200);
      expect(form.balance, 300);
    });

    test('extra days alone make the form dirty', () {
      final form = create()..schedule.addExtraDay();
      expect(form.isDirty, isTrue);
    });

    test('builds the create entity', () {
      final form = create()
        ..client.name.text = 'Ravi'
        ..cart.prefill([_line(MainServiceType.jewellery, 200)])
        ..description.text = '  ';
      form.staff.prefill(id: 3, name: 'Staff');
      final entity = form.buildCreate();
      expect(entity.staffId, 3);
      expect(entity.clientId, isNull);
      expect(entity.newClient?.name, 'Ravi');
      expect(entity.description, isNull);
      expect(entity.security?.amount, 0, reason: 'model sends nothing');
      expect(entity.otherDetails, isNull);
      expect(entity.advancePayments, isEmpty);
    });
  });

  group('edit', () {
    test('untouched → clean, nothing to send', () {
      final form = _edit(_booking(discount: 50, security: 500));
      expect(form.isDirty, isFalse);
      expect(form.buildUpdate(), isNull);
    });

    test('line prices are restored per unit and per day', () {
      final form = _edit(
        _booking(
          items: [
            _item(id: 1, type: MainServiceType.vehicle, lineAmount: 900),
            _item(
              id: 2,
              type: MainServiceType.jewellery,
              lineAmount: 400,
              quantity: 2,
            ),
          ],
        ),
      );
      expect(form.cart.products.map((p) => p.amount), [300, 200]);
      expect(form.values.variants.map((v) => v.lineAmount), [900, 400]);
    });

    test('running km moves from the measurements onto the line', () {
      final form = _edit(
        _booking(
          items: [
            _item(
              id: 1,
              type: MainServiceType.vehicle,
              lineAmount: 300,
              people: const [
                PersonMeasurementsEntity(
                  name: 'Person 1',
                  measurements: [
                    MeasurementValueEntity(
                      name: 'Running Kilometers',
                      key: 'running_kilometers',
                      value: '1200',
                    ),
                  ],
                ),
              ],
            ),
            _item(id: 2, type: MainServiceType.vehicle, lineAmount: 300),
          ],
          otherDetails: const BookingOtherDetailsEntity(
            runningKilometers: '800',
          ),
        ),
      );
      final lines = form.cart.products;
      expect(lines.first.runningKilometers, '1200');
      expect(lines.first.peopleMeasurements, isEmpty);
      expect(lines.last.runningKilometers, '800', reason: 'legacy fallback');
    });

    test('a note change sends it, the lines and the purchase mode only', () {
      final form = _edit(_booking())..description.text = 'new note';
      final update = form.buildUpdate()!;
      expect(update.description, 'new note');
      expect(update.variants, hasLength(1));
      expect(update.purchaseMode, PurchaseMode.normal);
      expect(update.schedule, isNull);
      expect(update.client, isNull);
      expect(update.amounts, isNull);
      expect(update.staffId, isNull);
      expect(update.otherDetails, isNull);
    });

    test('a cleared note is sent as empty', () {
      final form = _edit(_booking())..description.clear();
      expect(form.buildUpdate()!.description, '');
    });

    test('cooling-only change omits the pickup date', () {
      final form = _edit(_booking())..schedule.setCoolingDays(2);
      final update = form.buildUpdate()!;
      expect(update.schedule?.coolingPeriodDays, 2);
      expect(update.includePickupDate, isFalse);

      form.schedule.setReturnDate(_day(5));
      expect(form.buildUpdate()!.includePickupDate, isTrue);
    });

    test('cleared discount and deposit are sent as 0', () {
      final form = _edit(_booking(discount: 50, security: 500))
        ..discount.clear()
        ..security.amount.clear();
      final amounts = form.buildUpdate()!.amounts!;
      expect(amounts.discountAmount, 0);
      expect(amounts.securityAmount, 0);
    });

    test('client change sends the whole client and address', () {
      final form = _edit(_booking())..client.address.text = 'Kochi';
      final update = form.buildUpdate()!;
      expect(update.clientAddress, 'Kochi');
      expect(update.client?.id, 9);
      expect(update.client?.phone1, '+919876543210');
    });

    test('renaming the client keeps sending the shown GSTIN', () {
      final form = _edit(_booking(clientGstNumber: '27ABCDE1234F1Z5'))
        ..client.name.text = 'Afnan P';
      expect(form.buildUpdate()!.client?.gstNumber, '27ABCDE1234F1Z5');

      form.client.phone1.value = PhoneNumber.parse('+919123456780');
      expect(form.buildUpdate()!.client?.gstNumber, isNull);
    });

    test('clearing the GSTIN sends it empty', () {
      final form = _edit(_booking(clientGstNumber: '27ABCDE1234F1Z5'));
      expect(form.buildUpdate(), isNull);

      form.client.gstNumber!.text = '';
      expect(form.buildUpdate()!.client?.gstNumber, '');
    });

    test('a cleared GSTIN is not sent with a new phone', () {
      final form = _edit(_booking(clientGstNumber: '27ABCDE1234F1Z5'));
      form.client.gstNumber!.text = '';
      form.client.phone1.value = PhoneNumber.parse('+919123456780');
      final client = form.buildUpdate()!.client;
      expect(client?.phone1, '+919123456780');
      expect(client?.gstNumber, isNull);
    });

    test('paid is what the booking already received', () {
      final form = _edit(_booking(paidAmount: 400));
      expect(form.paidAmount, 400);
      expect(form.balance, 500);
    });

    test('paid amount above the new total is an error', () {
      final form = _edit(_booking(paidAmount: 900))..discount.text = '100';
      expect(
        form.validate().single.message,
        contains('Paid amount (900) cannot be greater'),
      );
    });

    test('removed documents are sent by URL', () {
      final form = _edit(_booking(documents: ['https://x.com/a.pdf']));
      form.documents.remove(form.documents.values.single);
      expect(form.buildUpdate()!.removedDocumentUrls, ['https://x.com/a.pdf']);
    });
  });
}
