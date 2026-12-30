import 'package:bookie_buddy_shared/core/features/client/domain/entities/client_entity/client_entity.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_client_section_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_product_cart_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_staff_section_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/helpers/order_product_rules.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_type.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_entity/product_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_variant_entity/product_variant_entity.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:phone_form_field/phone_form_field.dart';

ProductEntity _product({int? price = 100, int? salePrice = 150}) =>
    ProductEntity(
      id: 1,
      name: 'Shirt',
      description: null,
      price: price,
      salePrice: salePrice,
      variants: const [],
    );

ProductVariantEntity _variant({int id = 10, int stock = 2, int? salePrice}) =>
    ProductVariantEntity(
      id: id,
      attribute: 'M',
      stock: stock,
      price: 120,
      salePrice: salePrice,
    );

List<OrderField> _fields(List<OrderFieldError> errors) =>
    errors.map((e) => e.field).toList();

void main() {
  group('OrderProductCartController', () {
    test('availability updates stock and lists unavailable lines', () {
      final cart = OrderProductCartController(type: OrderType.booking)
        ..add(_product(), _variant(id: 10))
        ..add(_product(), _variant(id: 11))
        ..add(_product(), _variant(id: 12));
      final unavailable = cart.applyAvailability([
        ProductEntity(
          id: 1,
          name: 'Shirt',
          description: null,
          price: 100,
          salePrice: null,
          variants: [_variant(id: 10, stock: 5), _variant(id: 11, stock: 0)],
        ),
      ]);
      expect(cart.products.first.variant.stock, 5);
      expect(unavailable.map((l) => l.variant.variantId), [11, 12]);
    });

    test('a line wanting more than the stock left is unavailable', () {
      final cart = OrderProductCartController(type: OrderType.booking)
        ..add(_product(), _variant(id: 10, stock: 5))
        ..add(_product(), _variant(id: 11, stock: 5));
      cart
        ..setQuantity(cart.products.first, 3)
        ..setQuantity(cart.products.last, 2);
      final unavailable = cart.applyAvailability([
        ProductEntity(
          id: 1,
          name: 'Shirt',
          description: null,
          price: 100,
          salePrice: null,
          variants: [_variant(id: 10, stock: 2), _variant(id: 11, stock: 2)],
        ),
      ]);
      expect(unavailable.map((l) => l.variant.variantId), [10]);
    });

    test('lines without a variant id are never checked', () {
      final cart = OrderProductCartController(type: OrderType.booking)
        ..add(_product(), _variant(id: 10));
      final line = cart.products.single;
      cart.prefill([
        line,
        line.copyWith(variant: line.variant.copyWith(id: 99, variantId: null)),
      ]);
      expect(cart.variantIds, [10]);
      expect(cart.applyAvailability(const []), [line]);
    });

    test('running kilometers are kept per line', () {
      final cart = OrderProductCartController(type: OrderType.booking)
        ..add(_product(), _variant(id: 10))
        ..add(_product(), _variant(id: 11));
      cart.setRunningKilometers(cart.products.first, ' 1200 ');
      expect(cart.products.map((p) => p.runningKilometers), ['1200', null]);
      cart.setRunningKilometers(cart.products.first, '');
      expect(cart.products.first.runningKilometers, '', reason: 'clears it');
    });

    test('booking uses rental price; sales uses sale price', () {
      final booking = OrderProductCartController(type: OrderType.booking)
        ..add(_product(), _variant());
      final sales = OrderProductCartController(type: OrderType.sales)
        ..add(_product(), _variant());
      expect(booking.products.single.amount, 120);
      expect(sales.products.single.amount, 150); // product sale price
    });

    test('sales without a sale price fall back to the rental price', () {
      final cart = OrderProductCartController(type: OrderType.sales)
        ..add(_product(salePrice: null), _variant());
      expect(cart.products.single.amount, 120, reason: "the variant's price");
    });

    test('adding again increments, capped by stock', () {
      final cart = OrderProductCartController(type: OrderType.booking);
      expect(cart.add(_product(), _variant()), isNull);
      expect(cart.add(_product(), _variant()), isNull);
      expect(cart.products.single.quantity, 2);
      expect(cart.add(_product(), _variant()), contains('Available stock: 2'));
      expect(cart.products.single.quantity, 2);
    });

    test('old booking ignores stock', () {
      final cart = OrderProductCartController(type: OrderType.oldBooking);
      expect(cart.add(_product(), _variant(stock: 0)), isNull);
      expect(cart.setQuantity(cart.products.single, 50), isNull);
      expect(cart.products.single.quantity, 50);
    });

    test('out of stock refused; decrement to zero removes', () {
      final cart = OrderProductCartController(type: OrderType.sales);
      expect(
        cart.add(_product(), _variant(stock: 0)),
        'This item is out of stock',
      );
      cart.add(_product(), _variant(stock: 5));
      cart.decrement(cart.products.single);
      expect(cart.isEmpty, isTrue);
      expect(_fields(cart.validate()), [OrderField.products]);
    });

    test('quantity/price guards, total, change notifications', () {
      var notified = 0;
      final cart = OrderProductCartController(type: OrderType.booking)
        ..addListener(() => notified++)
        ..add(_product(), _variant(stock: 5));
      final line = cart.products.single;
      expect(cart.setQuantity(line, 0), 'Quantity must be greater than 0');
      expect(cart.setQuantity(line, 6), contains('(5)'));
      expect(cart.setPrice(line, -1), isNotNull);
      cart
        ..setQuantity(line, 3)
        ..setPrice(line, 200);
      expect(cart.productTotal, 600);
      expect(notified, 3);
    });

    test('values compare by content', () {
      final a = OrderProductCartController(type: OrderType.booking)
        ..add(_product(), _variant());
      final b = OrderProductCartController(type: OrderType.booking)
        ..add(_product(), _variant());
      expect(a.values, b.values);
    });
  });

  group('OrderStaffSectionController', () {
    test('required unless turned off', () {
      expect(_fields(OrderStaffSectionController().validate()), [
        OrderField.staff,
      ]);
      final staff = OrderStaffSectionController(isRequired: false);
      expect(staff.validate(), isEmpty);
      staff.prefill(id: 4, name: 'Ravi');
      expect(staff.values, 4);
      staff.clear();
      expect(staff.values, isNull);
    });
  });

  group('OrderClientSectionController', () {
    const client = ClientEntity(id: 9, name: 'Asha', phone1: '+919876543210');

    test('empty form: booking requires name + phone, sales requires none', () {
      expect(_fields(OrderClientSectionController().validate()), [
        OrderField.clientName,
        OrderField.phone1,
      ]);
      expect(
        OrderClientSectionController(
          nameRequired: false,
          phone1Required: false,
        ).validate(),
        isEmpty,
      );
    });

    test('phones: invalid rejected, any valid country accepted', () {
      final section = OrderClientSectionController(nameRequired: false)
        ..prefill(phone1E164: '+911234', phone2E164: '+971501234567');
      expect(_fields(section.validate()), [OrderField.phone1]);
      section.prefill(phone1E164: '+14155552671');
      expect(section.validate(), isEmpty);
      expect(section.values.phone1, '+14155552671');
    });

    test('selecting a client fills fields and links it', () {
      final section = OrderClientSectionController()..selectClient(client);
      expect(section.values.id, 9);
      expect(section.values.name, 'Asha');
      expect(section.values.phone1, '+919876543210');
      expect(section.validate(), isEmpty);
    });

    test('editing name or phone unlinks the client once', () {
      var unlinked = 0;
      final section = OrderClientSectionController(
        onClientUnlinked: () => unlinked++,
      )..selectClient(client);
      section.address.text = 'MG Road'; // not part of the client identity
      expect(section.linkedClientId, 9);
      section.name.text = 'Asha K';
      expect(section.linkedClientId, isNull);
      section.name.text = 'Asha K.';
      expect(unlinked, 1);
    });

    test('prefill for edit keeps the link and the address', () {
      final section = OrderClientSectionController()
        ..prefill(
          clientId: 9,
          name: 'Asha',
          phone1E164: '+919876543210',
          address: 'MG Road',
        );
      expect(section.values.id, 9);
      expect(section.addressValue, 'MG Road');
      final same = OrderClientSectionController()
        ..prefill(
          clientId: 9,
          name: 'Asha',
          phone1E164: '+919876543210',
          address: 'MG Road',
        );
      expect(section.values, same.values);
    });

    group('GSTIN', () {
      const gstClient = ClientEntity(
        id: 9,
        name: 'Asha',
        phone1: '+919876543210',
        gstNumber: '27abcde1234f1z5',
      );

      test('is off unless the order supports it', () {
        expect(OrderClientSectionController().gstNumber, isNull);
        final section = OrderClientSectionController()..selectClient(gstClient);
        expect(section.values.gstNumber, isNull);
      });

      test('a picked client with a GSTIN shows it and stays linked', () {
        final section = OrderClientSectionController(hasGstNumber: true)
          ..selectClient(gstClient);
        expect(section.gstNumber!.isEnabled, isTrue);
        expect(section.gstNumber!.text, '27ABCDE1234F1Z5');
        expect(section.linkedClientId, 9);
        expect(section.values.gstNumber, isNull);
        expect(section.newClient, isNull);
      });

      test('editing the GSTIN unlinks so the order sends it', () {
        var unlinked = 0;
        final section = OrderClientSectionController(
          hasGstNumber: true,
          onClientUnlinked: () => unlinked++,
        )..selectClient(client);
        section.gstNumber!
          ..setEnabled(true)
          ..text = '27abcde1234f1z5';
        expect(section.linkedClientId, isNull);
        expect(unlinked, 1);
        expect(section.newClient?.gstNumber, '27ABCDE1234F1Z5');
      });

      test('a new client leaves out an empty GSTIN', () {
        final section = OrderClientSectionController(hasGstNumber: true)
          ..prefill(name: 'Ravi', phone1E164: '+919876543210');
        section.gstNumber!.setEnabled(true);
        expect(section.newClient?.gstNumber, isNull);
      });

      test("a new phone drops the picked client's GSTIN", () {
        final section = OrderClientSectionController(hasGstNumber: true)
          ..selectClient(gstClient);
        section.name.text = 'Someone Else';
        expect(section.newClient?.gstNumber, '27ABCDE1234F1Z5');

        section.phone1.value = PhoneNumber.parse('+919123456780');
        expect(section.linkedClientId, isNull);
        expect(section.gstNumber!.isEnabled, isFalse);
        expect(section.newClient?.name, 'Someone Else');
        expect(section.newClient?.gstNumber, isNull);

        section.phone1.value = PhoneNumber.parse(gstClient.phone1);
        expect(section.newClient?.gstNumber, '27ABCDE1234F1Z5');
      });

      test('a new phone keeps a typed GSTIN', () {
        final section = OrderClientSectionController(hasGstNumber: true)
          ..selectClient(gstClient);
        section.gstNumber!.text = 'XYZ';
        section.phone1.value = PhoneNumber.parse('+919123456780');
        expect(section.newClient?.gstNumber, 'XYZ');

        section.phone1.value = PhoneNumber.parse(gstClient.phone1);
        expect(section.newClient?.gstNumber, 'XYZ');
        expect(section.gstNumber!.hasSavedGstNumberNotifier.value, isTrue);
      });

      test('a cleared GSTIN stays cleared when the phone is retyped', () {
        final section = OrderClientSectionController(hasGstNumber: true)
          ..selectClient(gstClient);
        section.gstNumber!.text = '';
        section.phone1.value = PhoneNumber.parse('+91987654321');
        expect(section.newClient?.gstNumber, isNull);

        section.phone1.value = PhoneNumber.parse(gstClient.phone1);
        expect(section.gstNumber!.text, '');
        expect(section.gstNumber!.isEnabled, isTrue);
        expect(section.newClient?.gstNumber, '');
      });

      test('a GSTIN typed after clearing survives a new phone', () {
        final section = OrderClientSectionController(hasGstNumber: true)
          ..selectClient(gstClient);
        section.gstNumber!.text = '';
        section.phone1.value = PhoneNumber.parse('+919123456780');
        section.gstNumber!
          ..setEnabled(true)
          ..text = 'XYZ';
        section.phone1.value = PhoneNumber.parse('+919123456781');
        expect(section.newClient?.gstNumber, 'XYZ');

        section.phone1.value = PhoneNumber.parse(gstClient.phone1);
        expect(section.newClient?.gstNumber, 'XYZ');
      });

      test('picking a client after clearing loads their GSTIN', () {
        final section = OrderClientSectionController(hasGstNumber: true)
          ..selectClient(gstClient);
        section.gstNumber!.text = '';
        section.selectClient(
          const ClientEntity(
            id: 10,
            name: 'Ravi',
            phone1: '+919123456780',
            gstNumber: 'ABC',
          ),
        );
        expect(section.linkedClientId, 10);
        expect(section.gstNumber!.text, 'ABC');
      });

      test('a client saved without a phone keeps the GSTIN', () {
        final section = OrderClientSectionController(hasGstNumber: true)
          ..prefill(clientId: 9, name: 'Asha', gstNumber: 'ABC');
        section.phone1.value = PhoneNumber.parse('+919123456780');
        expect(section.newClient?.gstNumber, 'ABC');
      });

      test('picking another client replaces a typed GSTIN', () {
        final section = OrderClientSectionController(hasGstNumber: true)
          ..selectClient(gstClient);
        section.gstNumber!.text = 'XYZ';
        section.selectClient(
          const ClientEntity(id: 10, name: 'Ravi', phone1: '+919123456780'),
        );
        expect(section.linkedClientId, 10);
        expect(section.gstNumber!.isEnabled, isFalse);
        expect(section.request.gstNumber, isNull);
      });

      test("clearing a picked client's GSTIN sends it empty", () {
        final section = OrderClientSectionController(hasGstNumber: true)
          ..selectClient(gstClient);
        section.gstNumber!.text = '';
        expect(section.linkedClientId, isNull);
        expect(section.newClient?.gstNumber, '');
      });

      test('on edit, a cleared GSTIN is sent empty', () {
        final section = OrderClientSectionController(hasGstNumber: true)
          ..prefill(
            clientId: 9,
            name: 'Asha',
            phone1E164: '+919876543210',
            gstNumber: 'ABC',
          );
        expect(section.values.gstNumber, isNull);
        section.gstNumber!.text = '';
        expect(section.values.gstNumber, '');
        expect(section.request.gstNumber, '');
      });

      test('a saved GSTIN cannot be unticked', () {
        final section = OrderClientSectionController(hasGstNumber: true)
          ..selectClient(gstClient);
        section.gstNumber!
          ..text = 'XYZ'
          ..setEnabled(false);
        expect(section.gstNumber!.isEnabled, isTrue);
        expect(section.request.gstNumber, 'XYZ');
      });

      test('unticking discards an added GSTIN', () {
        final section = OrderClientSectionController(hasGstNumber: true);
        section.gstNumber!
          ..setEnabled(true)
          ..text = 'XYZ'
          ..setEnabled(false);
        expect(section.gstNumber!.text, '');
        expect(section.request.gstNumber, isNull);
      });

      test('clearing the client resets the GSTIN', () {
        final section = OrderClientSectionController(hasGstNumber: true)
          ..selectClient(gstClient)
          ..clear();
        expect(section.gstNumber!.isEnabled, isFalse);
        expect(section.gstNumber!.text, '');
      });
    });
  });

  test('a saved sale line keeps its unknown stock', () {
    const variant = ProductVariantEntity(id: 10, attribute: 'M', stock: 2);
    const product = ProductEntity(
      id: 1,
      name: 'Saree',
      description: null,
      variants: [variant],
    );
    final line = OrderProductRules.newLine(
      product: product,
      variant: variant,
      type: OrderType.sales,
    );
    final sale = OrderProductCartController(type: OrderType.sales)
      ..prefill([
        line.copyWith(
          variant: line.variant.copyWith(stock: null, remainingStock: null),
        ),
      ]);
    addTearDown(sale.dispose);
    expect(sale.add(product, variant), isNull);
    expect(sale.products.single.quantity, 2);
    expect(sale.isAtMaxQuantity(sale.products.single), isFalse);
  });
}
