import 'package:bookie_buddy_shared/core/core/constants/enums/account_type_enum.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/payment_method_enums.dart';
import 'package:bookie_buddy_shared/core/features/accounts/domain/entities/account_entity/account_entity.dart';
import 'package:bookie_buddy_shared/core/features/sales/domain/entities/sale_payment_entity/sale_payment_entity.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_advance_payment_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/sales/controllers/save_sales_payment_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_split_payment_controller.dart';
import 'package:flutter_test/flutter_test.dart';

AccountEntity _account(int id) => AccountEntity(
  id: id,
  accountName: 'A$id',
  accountType: id.isEven ? AccountType.bank : AccountType.cash,
  isActive: true,
  isDefault: false,
  createdAt: '',
);

SalePaymentEntity _saved(int id, int amount, int accountId, PaymentMethod m) =>
    SalePaymentEntity(
      id: id,
      amount: amount,
      accountName: null,
      accountId: accountId,
      date: '',
      paymentMethod: m,
    );

List<String> _messages(OrderSplitPaymentController c) =>
    c.validate().map((e) => e.message).toList();

void main() {
  group('SaveBookingAdvancePaymentController', () {
    SaveBookingAdvancePaymentController advance() =>
        SaveBookingAdvancePaymentController(maxAmount: () => 1000);

    test('no advance is valid and sends nothing', () {
      final c = advance();
      expect(c.validate(), isEmpty);
      expect(c.values, isNull);
    });

    test('typed advance needs an account and stays within the total', () {
      final c = advance()..amount.text = '300';
      expect(_messages(c), [
        'Please select a payment option for advance amount',
      ]);
      c.selectSingleAccount(_account(1));
      expect(c.values, [(paymentId: null, accountId: 1, amount: 300)]);
      c.amount.text = '1200';
      expect(_messages(c), [
        'Advance amount cannot be greater than total amount',
      ]);
    });

    test('split keeps the typed amount as cash; parts are independent', () {
      final c = advance()..amount.text = '300';
      c.setSplit(true);
      expect(c.amount.text, '300');
      c.bankAmount.text = '200'; // no auto-fill for an advance
      expect(c.amount.text, '300');
      expect(c.total, 500);
      expect(_messages(c), [
        'Please select a cash account for the advance split',
        'Please select a bank/UPI account for the advance split',
      ]);
      c
        ..selectCashAccount(_account(1))
        ..selectBankAccount(_account(2));
      expect(c.values, [
        (paymentId: null, accountId: 1, amount: 300),
        (paymentId: null, accountId: 2, amount: 200),
      ]);
    });

    test('merging adds the bank part back into the amount', () {
      final c = advance()
        ..setSplit(true)
        ..amount.text = '300'
        ..bankAmount.text = '200'
        ..setSplit(false);
      expect(c.amount.text, '500');
      expect(c.bankAmount.text, isEmpty);
      expect(c.cashAccount, isNull);
    });
  });

  group('SaveSalesPaymentController', () {
    var total = 1000;
    SaveSalesPaymentController sale() =>
        SaveSalesPaymentController(payableTotal: () => total)..setSplit(true);

    setUp(() => total = 1000);

    test('typing one part fills the other; typed part is clamped', () {
      final c = sale()..amount.text = '400';
      expect(c.bankAmount.text, '600');
      c.bankAmount.text = '1500';
      expect(c.bankAmount.text, '1000');
      expect(c.amount.text, '0');
    });

    test('clearing a part leaves the other alone', () {
      final c = sale()..amount.text = '400';
      c.amount.clear();
      expect(c.bankAmount.text, '600');
    });

    test('parts are cleared when the total changes', () {
      final c = sale()..amount.text = '400';
      total = 1200;
      c.onTotalChanged();
      expect(c.amount.text, isEmpty);
      expect(c.bankAmount.text, isEmpty);
    });

    test('edit: untouched pickers fall back to the saved accounts', () {
      final c = SaveSalesPaymentController(payableTotal: () => 1000)
        ..prefill(
          cash: _saved(1, 400, 5, PaymentMethod.cash),
          bank: _saved(2, 600, 6, PaymentMethod.upi),
        );
      expect(c.isSplit, isTrue);
      expect(c.isSplitLocked, isTrue);
      expect(c.initialAccountIdOf(OrderPaymentLegKind.cash), 5);
      expect(c.validate(), isEmpty);
      expect(c.values, [
        (paymentId: 1, accountId: 5, amount: 400),
        (paymentId: 2, accountId: 6, amount: 600),
      ]);
      c.setSplit(false); // locked
      expect(c.isSplit, isTrue);
    });
  });
}
