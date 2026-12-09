import 'package:bookie_buddy_shared/core/core/common/utils/date_time_extensions.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/account_type_enum.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/main_service_type_enums.dart';
import 'package:bookie_buddy_shared/core/features/accounts/domain/entities/account_entity/account_entity.dart';
import 'package:bookie_buddy_shared/core/features/product/domain/entities/product_info_entity/product_info_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/booking_changes.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/old_booking_create_entity/old_booking_create_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/create_old_booking_usecase.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/old_booking/controllers/save_old_booking_form_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/old_booking/cubit/save_old_booking_form_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/cubit/order_save_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_selected_entity/product_selected_entity.dart';
import 'package:flutter_test/flutter_test.dart';

final _today = DateTime.now().dateOnly;
DateTime _day(int offset) => _today.add(Duration(days: offset));

/// A [type] line of [quantity] at [price] each.
ProductSelectedEntity _line({
  required int id,
  required MainServiceType type,
  required int price,
  int quantity = 1,
}) => ProductSelectedEntity(
  variant: ProductInfoEntity(
    id: id,
    variantId: id,
    productId: id,
    name: 'P$id',
    thumbnailImage: null,
    quantity: quantity,
    fabricLength: 0,
    amount: price,
    mainServiceType: type,
  ),
  amount: price,
  quantity: quantity,
);

const _account = AccountEntity(
  id: 21,
  accountName: 'Cash',
  accountType: AccountType.cash,
  isActive: true,
  isDefault: true,
  createdAt: '',
);

class _FakeRecord implements CreateOldBookingUseCase {
  OldBookingCreateEntity? sent;

  @override
  Future<int?> call(OldBookingCreateEntity booking) async {
    sent = booking;
    return 77;
  }
}

List<OrderField> _fields(List<OrderFieldError> errors) => [
  for (final e in errors) e.field,
];

void main() {
  late SaveOldBookingFormController form;
  setUp(() => form = SaveOldBookingFormController());
  tearDown(() => form.dispose());

  test('starts clean, and asks for products, a name and an account', () {
    expect(form.isDirty, isFalse);
    expect(_fields(form.validate()), [
      OrderField.products,
      OrderField.clientName,
      OrderField.payment,
    ]);
  });

  test('the default account is the starting value; picking one is an edit', () {
    form.setDefaultAccount(_account);
    expect(form.account, _account);
    expect(form.isDirty, isFalse);

    form.setAccount(null);
    expect(form.isDirty, isTrue, reason: 'the user changed the account');
  });

  test('a filled form is valid: no phone or staff needed', () {
    form
      ..cart.prefill([_line(id: 1, type: MainServiceType.dress, price: 500)])
      ..setAccount(_account);
    form.client.name.text = 'Ravi';
    expect(form.validate(), isEmpty);
    expect(form.isDirty, isTrue);
  });

  test('a staff name typed but not picked is an error', () {
    form.staff.name.text = 'Rav';
    expect(_fields(form.staff.validate()), [OrderField.staff]);
    form.staff.name.clear();
    expect(form.staff.validate(), isEmpty);
  });

  test('total: lines × days − discount + typed tax; paid in full', () {
    // Picked up 3 days ago, returned today: 3 rental days for a vehicle.
    form
      ..schedule.setPickupDate(_day(-3))
      ..cart.prefill([
        _line(id: 1, type: MainServiceType.vehicle, price: 200),
        _line(id: 2, type: MainServiceType.dress, price: 300, quantity: 2),
      ])
      ..setAccount(_account);
    form.client.name.text = 'Ravi';
    form.discount.text = '100';
    form.taxAmount.text = '40';

    // 200 × 3 days + 300 × 2 = 1200; − 100 + 40.
    expect(form.productTotal, 1200);
    expect(form.payableTotal, 1140);

    final booking = form.buildCreate();
    expect(booking.totalAmount, 1140);
    expect(booking.accountId, 21);
    expect(booking.taxAmount, 40);
    expect(booking.bookedDate, _day(-3), reason: 'follows a past pickup');
    expect(booking.variants.map((v) => v.lineAmount), [600, 600]);
  });

  test('a discount above the products is an error', () {
    form.cart.prefill([_line(id: 1, type: MainServiceType.dress, price: 300)]);
    form.discount.text = '301';
    expect(_fields(form.validate()), contains(OrderField.discount));
  });

  group('old-booking dates', () {
    test('both no later than today; return may be the pickup day', () {
      final schedule = form.schedule;
      expect(schedule.pickupBounds.last, _today);
      expect(schedule.returnBounds.last, _today);
      expect(schedule.pickupBounds.first, DateTime(2015));

      schedule
        ..setReturnDate(_day(-5))
        ..setPickupDate(_day(-2));
      expect(schedule.returnDate, _day(-2), reason: 'moves to the pickup day');
    });

    test('booked date: empty until set, ✕ clears it to follow pickup', () {
      final schedule = form.schedule;
      expect(schedule.bookedDateOrNull, isNull);
      schedule.setBookedDate(_day(-10));
      schedule.setPickupDate(_day(-4));
      expect(schedule.bookedDateOrNull, _day(-10), reason: 'picked: stays');

      schedule.clearBookedDate();
      expect(schedule.bookedDateOrNull, isNull);
      schedule.setPickupDate(_day(-6));
      expect(schedule.bookedDateOrNull, _day(-6), reason: 'follows again');
    });

    test('pickup before the booked date is an error', () {
      form.schedule
        ..setPickupDate(_day(-3))
        ..setBookedDate(_day(-3))
        ..setPickupDate(_day(-5));
      expect(_fields(form.schedule.validate()), [OrderField.pickupDate]);
    });
  });

  test('the cubit saves and emits the new id', () async {
    final record = _FakeRecord();
    final cubit = SaveOldBookingFormCubit(
      bookingChanges: BookingChanges(),
      createOldBooking: record,
    );
    addTearDown(cubit.close);
    form
      ..cart.prefill([_line(id: 1, type: MainServiceType.dress, price: 500)])
      ..setAccount(_account);
    form.client.name.text = 'Ravi';

    await cubit.create(form.buildCreate());
    expect(cubit.state, const OrderSaveState.saved(id: 77));
    expect(record.sent?.totalAmount, 500);
  });
}
