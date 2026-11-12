import 'package:bookie_buddy_shared/core/core/common/utils/date_time_extensions.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/account_type_enum.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/payment_method_enums.dart';
import 'package:bookie_buddy_shared/core/features/accounts/domain/entities/account_entity/account_entity.dart';
import 'package:bookie_buddy_shared/core/features/sales/domain/entities/sale_details_entity/sale_details_entity.dart';
import 'package:bookie_buddy_shared/core/features/sales/domain/entities/sale_payment_entity/sale_payment_entity.dart';
import 'package:bookie_buddy_shared/core/features/sales/domain/entities/sales_payment_request_entity/sales_payment_request_entity.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/sales/controllers/save_sales_form_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_entity/product_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_variant_entity/product_variant_entity.dart';
import 'package:flutter_test/flutter_test.dart';

AccountEntity _account(int id, AccountType type) => AccountEntity(
  id: id,
  accountName: 'A$id',
  accountType: type,
  isActive: true,
  isDefault: false,
  createdAt: '',
);

const _product = ProductEntity(
  id: 1,
  name: 'Shirt',
  description: null,
  salePrice: '500',
  variants: [],
);
const _variant = ProductVariantEntity(id: 10, attribute: 'M', stock: 9);

SaleDetailsEntity _sale({
  List<SalePaymentEntity> payments = const [],
  int discount = 0,
}) => SaleDetailsEntity(
  id: 77,
  clientPhone: '+919876543210',
  staffId: 3,
  staffName: 'Ravi',
  address: 'MG Road',
  invoiceId: 'S-1',
  description: 'note',
  saleDate: '05-03-2026',
  totalAmount: 1000,
  discountAmount: discount,
  paidAmount: 1000,
  productTotal: 1000,
  balanceDueAmount: 0,
  createdAt: '',
  products: const [
    ProductSaleInfoEntity(
      id: 10,
      productId: 1,
      variantId: 10,
      name: 'Shirt',
      quantity: 2,
      fabricLength: 0,
      price: 500,
      subtotal: 1000,
    ),
  ],
  payments: payments,
);

SalePaymentEntity _paid(int id, int amount, int accountId, PaymentMethod m) =>
    SalePaymentEntity(
      id: id,
      amount: amount,
      accountName: null,
      accountId: accountId,
      date: '',
      paymentMethod: m,
    );

List<OrderField> _fields(List<OrderFieldError> e) =>
    e.map((x) => x.field).toList();

void main() {
  group('create', () {
    SaveSalesFormController form() =>
        SaveSalesFormController.create(shop: null)
          ..staff.prefill(id: 3, name: 'Ravi');

    test('starts clean; any edit makes it dirty', () {
      final f = SaveSalesFormController.create(shop: null);
      expect(f.isDirty, isFalse);
      f.cart.add(_product, _variant);
      expect(f.isDirty, isTrue);
    });

    test('requires products and a payment account', () {
      expect(_fields(form().validate()), [
        OrderField.products,
        OrderField.payment,
      ]);
    });

    test('single payment pays the whole payable total', () {
      final f = form()
        ..cart.add(_product, _variant)
        ..discount.text = '100'
        ..payment.selectSingleAccount(_account(5, AccountType.cash));
      expect(f.payableTotal, 400);
      expect(f.validate(), isEmpty);
      final req = f.buildRequest()!;
      expect(req.payments, [
        const SalesPaymentRequestEntity(accountId: 5, amount: 400),
      ]);
      expect(req.discountAmount, 100);
      expect(req.address, isNull); // empty → not sent
      expect(req.stockCountDecrease, isTrue); // today's sale
    });

    test('split legs auto-balance and are cleared when total moves', () {
      final f = form()
        ..cart.add(_product, _variant)
        ..cart.add(_product, _variant) // total 1000
        ..payment.setSplit(true)
        ..payment.selectCashAccount(_account(5, AccountType.cash))
        ..payment.selectBankAccount(_account(6, AccountType.bank));
      f.payment.amount.text = '300';
      expect(f.payment.bankAmount.text, '700');
      expect(f.validate(), isEmpty);
      f.payment.amount.text = '5000'; // clamped to the total
      expect(f.payment.amount.text, '1000');
      expect(f.payment.bankAmount.text, '0');
      f.discount.text = '50';
      expect(f.payment.amount.text, isEmpty);
      expect(_fields(f.validate()), [OrderField.payment]);
    });

    test('past date asks whether to decrease stock', () {
      final f = form()
        ..setSaleDate(
          DateTime.now().dateOnly.subtract(const Duration(days: 2)),
        );
      expect(f.isPastDate, isTrue);
      expect(f.values.stockCountDecrease, isFalse);
      f.setDecreaseStockForPastDate(true);
      expect(f.values.stockCountDecrease, isTrue);
    });
  });

  group('edit', () {
    test('prefilled form is clean; nothing changed → no request', () {
      final f = SaveSalesFormController.edit(
        _sale(payments: [_paid(1, 1000, 5, PaymentMethod.cash)]),
      );
      expect(f.isDirty, isFalse);
      expect(f.payableTotal, 1000);
      expect(f.validate(), isEmpty); // original account is the fallback
      expect(f.buildRequest(), isNull);
    });

    test('sends only changed fields + products + payments', () {
      final f = SaveSalesFormController.edit(
        _sale(payments: [_paid(1, 1000, 5, PaymentMethod.cash)]),
      )..description.text = 'new note';
      final req = f.buildRequest()!;
      expect(req.id, 77);
      expect(req.description, 'new note');
      expect(req.saleDate, isNull);
      expect(req.staffId, isNull);
      expect(req.clientPhone, isNull);
      expect(req.address, isNull);
      expect(req.discountAmount, isNull);
      expect(req.products, hasLength(1));
      expect(req.payments, [
        const SalesPaymentRequestEntity(id: 1, accountId: 5, amount: 1000),
      ]);
      expect(req.stockCountDecrease, isNull);
    });

    test('changed phone is sent; cleared phone is sent as empty', () {
      SaveSalesFormController form() => SaveSalesFormController.edit(
        _sale(payments: [_paid(1, 1000, 5, PaymentMethod.cash)]),
      );
      final changed = form()
        ..client.prefill(phone1E164: '+919999988888', address: 'MG Road');
      expect(changed.buildRequest()!.clientPhone, '+919999988888');

      final cleared = form()..client.prefill(address: 'MG Road');
      expect(cleared.isDirty, isTrue);
      expect(cleared.buildRequest()!.clientPhone, '');
    });

    test('changed discount is sent', () {
      final f = SaveSalesFormController.edit(
        _sale(payments: [_paid(1, 1000, 5, PaymentMethod.cash)]),
      )..discount.text = '100';
      final req = f.buildRequest()!;
      expect(req.discountAmount, 100);
      expect(req.payments!.single.amount, 900);
      expect(req.clientPhone, isNull);
    });

    test('cleared discount is sent as 0; empty stays unchanged', () {
      final cleared = SaveSalesFormController.edit(
        _sale(discount: 100, payments: [_paid(1, 900, 5, PaymentMethod.cash)]),
      );
      expect(cleared.discount.text, '100');
      cleared.discount.clear();
      expect(cleared.buildRequest()!.discountAmount, 0);

      final typedZero = SaveSalesFormController.edit(
        _sale(discount: 100, payments: [_paid(1, 900, 5, PaymentMethod.cash)]),
      )..discount.text = '0';
      expect(typedZero.buildRequest()!.discountAmount, 0);

      final untouched = SaveSalesFormController.edit(
        _sale(payments: [_paid(1, 1000, 5, PaymentMethod.cash)]),
      )..discount.text = '0';
      expect(
        untouched.isDirty,
        isFalse,
        reason: 'no discount → 0 is no change',
      );
    });

    test('create-only flags never make an edit dirty', () {
      final f =
          SaveSalesFormController.edit(
              _sale(payments: [_paid(1, 1000, 5, PaymentMethod.cash)]),
            )
            ..setSendInvoice(true)
            ..setDecreaseStockForPastDate(true);
      expect(f.isDirty, isFalse);
    });

    test('sale date is sent as dd-MM-yyyy', () {
      final f = SaveSalesFormController.edit(
        _sale(payments: [_paid(1, 1000, 5, PaymentMethod.cash)]),
      )..setSaleDate(DateTime(2026, 3, 9));
      expect(f.buildRequest()!.saleDate, '09-03-2026');
    });

    test('split sale keeps its shape and payment ids', () {
      final f = SaveSalesFormController.edit(
        _sale(
          payments: [
            _paid(2, 600, 6, PaymentMethod.upi),
            _paid(1, 400, 5, PaymentMethod.cash),
          ],
        ),
      );
      expect(f.payment.isSplit, isTrue);
      expect(f.payment.isSplitLocked, isTrue);
      expect(f.payment.amount.text, '400');
      expect(f.values.payments, [
        const SalesPaymentRequestEntity(id: 1, accountId: 5, amount: 400),
        const SalesPaymentRequestEntity(id: 2, accountId: 6, amount: 600),
      ]);
      f.payment.setSplit(false); // locked → ignored
      expect(f.payment.isSplit, isTrue);
    });
  });
}
