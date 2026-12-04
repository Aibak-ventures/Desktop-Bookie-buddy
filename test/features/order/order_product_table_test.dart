import 'package:bookie_buddy_shared/core/core/constants/enums/booking_status_enums.dart';
import 'package:bookie_buddy_shared/core/features/product/domain/entities/product_info_entity/product_info_entity.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_product_cart_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_rental_days.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_type.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_product_table.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_entity/product_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_selected_entity/product_selected_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_variant_entity/product_variant_entity.dart';
import 'package:bookie_buddy_web/utils/extensions/number_extensions.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _product = ProductEntity(
  id: 1,
  name: 'Shirt',
  description: null,
  salePrice: 500,
  variants: [],
);
const _variant = ProductVariantEntity(id: 10, attribute: 'M', stock: 9);

/// [days] rental days for every line.
class _Days extends ChangeNotifier implements OrderRentalDays {
  int days = 3;

  @override
  int daysFor(_) => days;

  void set(int value) {
    days = value;
    notifyListeners();
  }
}

Future<OrderProductCartController> _pumpTable(
  WidgetTester tester, {
  required double width,
  ValueNotifier<int?>? quantityFocusRequest,
  OrderRentalDays? days,
  VoidCallback? onNavigatePastStart,
}) async {
  final cart = OrderProductCartController(
    type: days == null ? OrderType.sales : OrderType.booking,
  )..add(_product, _variant);
  addTearDown(cart.dispose);
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Center(
          child: SizedBox(
            width: width,
            height: 400,
            child: OrderProductTable(
              cart: cart,
              days: days,
              quantityFocusRequest: quantityFocusRequest,
              onNavigatePastStart: onNavigatePastStart,
            ),
          ),
        ),
      ),
    ),
  );
  return cart;
}

void main() {
  for (final width in [500.0, 900.0, 1600.0]) {
    testWidgets('lays out without overflow at ${width}px', (tester) async {
      await _pumpTable(tester, width: width);
      expect(tester.takeException(), isNull);
      // The row total sits under the Total header.
      final header = tester.getTopLeft(find.text('Total')).dx;
      final rowTotal = tester.getCenter(find.text('₹500')).dx;
      expect(rowTotal, greaterThan(header));
    });
  }

  group('rental days', () {
    testWidgets('multiply the total and follow its changes', (tester) async {
      final days = _Days();
      addTearDown(days.dispose);
      final cart = await _pumpTable(tester, width: 1200, days: days);
      final amount = cart.products.single.amount;
      expect(find.text((amount * 3).toCurrency()), findsOneWidget);

      days.set(5);
      await tester.pump();
      expect(find.text((amount * 5).toCurrency()), findsOneWidget);
    });

    testWidgets('the table has no Days column', (tester) async {
      final days = _Days();
      addTearDown(days.dispose);
      await _pumpTable(tester, width: 1200, days: days);
      expect(find.text('Days'), findsNothing);
      expect(find.byIcon(Icons.add), findsOneWidget, reason: 'quantity +');
    });
  });

  testWidgets('+ adds one to the quantity', (tester) async {
    final cart = await _pumpTable(tester, width: 1200);
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(cart.products.single.quantity, 2);
  });

  testWidgets('+ / − on the focused quantity change it, down to 1', (
    tester,
  ) async {
    final cart = await _pumpTable(tester, width: 1200);
    final field = find.widgetWithText(TextField, '1');
    await tester.tap(field);
    await tester.pump();
    final node = tester.widget<TextField>(field).focusNode!;
    for (final key in [
      LogicalKeyboardKey.numpadAdd,
      LogicalKeyboardKey.numpadAdd,
    ]) {
      await tester.sendKeyEvent(key);
      await tester.pump();
    }
    expect(cart.products.single.quantity, 3);
    expect(find.widgetWithText(TextField, '3'), findsOneWidget);
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.numpadSubtract);
      await tester.pump();
    }
    expect(cart.products.single.quantity, 1, reason: 'stops at 1');
    expect(node.hasFocus, isTrue);
  });

  testWidgets('arrows move between rows and between quantity and price', (
    tester,
  ) async {
    var wentUp = 0;
    final cart = await _pumpTable(
      tester,
      width: 1200,
      onNavigatePastStart: () => wentUp++,
    );
    cart.add(
      _product,
      const ProductVariantEntity(id: 11, attribute: 'L', stock: 9),
    );
    await tester.pump();
    final fields = find.byType(TextField);
    await tester.tap(fields.first);
    await tester.pump();

    // → opens the first row's price.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    await tester.pump();
    expect(find.widgetWithText(TextField, '500'), findsOneWidget);

    // ↓ saves it and opens the second row's price.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    await tester.pump();
    final secondPrice = tester
        .widgetList<TextField>(find.byType(TextField))
        .last
        .focusNode!;
    expect(secondPrice.hasFocus, isTrue);

    // ← moves the cursor, and at its start goes to the quantity.
    tester
        .widget<TextField>(find.byType(TextField).last)
        .controller!
        .selection = const TextSelection.collapsed(
      offset: 0,
    );
    await tester.pump();
    // ← to the second row's quantity, ↑ to the first's, ↑ out of the table.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pump();
    await tester.pump();
    final quantities = tester
        .widgetList<TextField>(find.byType(TextField))
        .toList();
    expect(quantities[1].focusNode!.hasFocus, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump();
    await tester.pump();
    expect(quantities[0].focusNode!.hasFocus, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump();
    expect(wentUp, 1);
  });

  testWidgets('Tab from the quantity keeps it and goes to the price', (
    tester,
  ) async {
    final cart = await _pumpTable(tester, width: 1200);
    await tester.enterText(find.widgetWithText(TextField, '1'), '4');
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    expect(cart.products.single.quantity, 4);
  });

  testWidgets('tapping the price edits it inline', (tester) async {
    final cart = await _pumpTable(tester, width: 1200);
    await tester.tap(find.byIcon(Icons.edit_outlined));
    await tester.pump();
    await tester.pump();
    await tester.enterText(find.widgetWithText(TextField, '500'), '650');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    expect(cart.products.single.amount, 650);
    expect(find.byIcon(Icons.edit_outlined), findsOneWidget);
  });

  testWidgets('pressing Enter saves an edited price', (tester) async {
    final cart = await _pumpTable(tester, width: 1200);
    await tester.tap(find.byIcon(Icons.edit_outlined));
    await tester.pump();
    await tester.pump();
    await tester.enterText(find.widgetWithText(TextField, '500'), '650');
    // Like the browser: the text field only gets "submit" when no key
    // handler claimed the Enter press.
    final claimed = await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    expect(claimed, isFalse);
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    expect(cart.products.single.amount, 650);
    expect(find.byIcon(Icons.edit_outlined), findsOneWidget);
  });

  testWidgets('clicking outside saves an edited price', (tester) async {
    final cart = await _pumpTable(tester, width: 1200);
    await tester.tap(find.byIcon(Icons.edit_outlined));
    await tester.pump();
    await tester.pump();
    await tester.enterText(find.widgetWithText(TextField, '500'), '700');
    await tester.tapAt(const Offset(5, 5));
    await tester.pump();
    expect(cart.products.single.amount, 700);
    expect(find.byIcon(Icons.edit_outlined), findsOneWidget);
  });

  testWidgets('Enter on a typed quantity saves it and opens the price', (
    tester,
  ) async {
    final cart = await _pumpTable(tester, width: 1200);
    await tester.enterText(find.widgetWithText(TextField, '1'), '3');
    final claimed = await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    expect(claimed, isFalse);
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    await tester.pump();
    expect(cart.products.single.quantity, 3);
    expect(find.widgetWithText(TextField, '500'), findsOneWidget);
  });

  testWidgets('a focus request leads quantity, Enter, price, Enter', (
    tester,
  ) async {
    final request = ValueNotifier<int?>(null);
    addTearDown(request.dispose);
    final cart = await _pumpTable(
      tester,
      width: 1200,
      quantityFocusRequest: request,
    );

    // As after adding from search: the new line's quantity gets focus with
    // its text selected.
    request.value = _variant.id;
    await tester.pump();
    final quantity = tester.widget<TextField>(
      find.widgetWithText(TextField, '1'),
    );
    expect(quantity.focusNode!.hasFocus, isTrue);
    expect(quantity.controller!.selection.textInside('1'), '1');

    Future<void> pressEnter() async {
      expect(await tester.sendKeyEvent(LogicalKeyboardKey.enter), isFalse);
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();
      await tester.pump();
    }

    await tester.enterText(find.widgetWithText(TextField, '1'), '4');
    await pressEnter();
    expect(cart.products.single.quantity, 4);
    final price = tester.widget<TextField>(
      find.widgetWithText(TextField, '500'),
    );
    expect(price.focusNode!.hasFocus, isTrue);

    await tester.enterText(find.widgetWithText(TextField, '500'), '450');
    await pressEnter();
    expect(cart.products.single.amount, 450);
    // Finished: the price shows as text again and nothing in the row keeps
    // focus.
    expect(find.byIcon(Icons.edit_outlined), findsOneWidget);
    expect(price.focusNode!.hasFocus, isFalse);
  });

  testWidgets('focusing a line does not move the page or sideways scroll', (
    tester,
  ) async {
    final cart = OrderProductCartController(type: OrderType.sales)
      ..add(_product, _variant);
    final request = ValueNotifier<int?>(null);
    final pages = PageController();
    addTearDown(cart.dispose);
    addTearDown(request.dispose);
    addTearDown(pages.dispose);
    // Like the app shell: tabs in a PageView, and a table narrow enough to
    // scroll sideways.
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PageView(
            controller: pages,
            children: [
              Center(
                child: SizedBox(
                  width: 500,
                  height: 400,
                  child: OrderProductTable(
                    cart: cart,
                    quantityFocusRequest: request,
                  ),
                ),
              ),
              const SizedBox(),
            ],
          ),
        ),
      ),
    );
    final sideways = tester
        .widgetList<Scrollable>(find.byType(Scrollable))
        .firstWhere(
          (s) =>
              s.axisDirection == AxisDirection.right && s.controller != pages,
        );

    request.value = _variant.id;
    await tester.pumpAndSettle();

    expect(pages.page, 0);
    expect(sideways.controller!.offset, 0);
    expect(
      tester
          .widget<TextField>(find.widgetWithText(TextField, '1'))
          .focusNode!
          .hasFocus,
      isTrue,
    );
  });

  testWidgets('focusing the last of many lines scrolls to it', (tester) async {
    final cart = OrderProductCartController(type: OrderType.sales);
    for (var id = 1; id <= 60; id++) {
      cart.add(
        _product,
        ProductVariantEntity(id: id, attribute: 'M', stock: 9),
      );
    }
    final request = ValueNotifier<int?>(null);
    addTearDown(cart.dispose);
    addTearDown(request.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 1200,
              height: 400,
              child: OrderProductTable(
                cart: cart,
                quantityFocusRequest: request,
              ),
            ),
          ),
        ),
      ),
    );
    // Far below the visible rows, so not built yet.
    expect(find.text('60'), findsNothing);

    request.value = 60;
    await tester.pumpAndSettle();

    expect(find.text('60'), findsOneWidget);
    // The focused field is a quantity input on the same row as Sl. No. 60.
    final focusedField = find.byWidgetPredicate(
      (w) => w is TextField && w.focusNode!.hasFocus,
    );
    expect(focusedField, findsOneWidget);
    expect(tester.widget<TextField>(focusedField).controller!.text, '1');
    expect(
      tester.getCenter(focusedField).dy,
      moreOrLessEquals(tester.getCenter(find.text('60')).dy, epsilon: 2),
    );
  });

  testWidgets('numpad digits are typed, not used as arrows', (tester) async {
    final request = ValueNotifier<int?>(null);
    addTearDown(request.dispose);
    final cart = await _pumpTable(
      tester,
      width: 1200,
      quantityFocusRequest: request,
    );
    request.value = _variant.id;
    await tester.pump();
    await tester.pump();

    for (final key in [
      LogicalKeyboardKey.numpad2,
      LogicalKeyboardKey.numpad4,
      LogicalKeyboardKey.numpad6,
      LogicalKeyboardKey.numpad8,
    ]) {
      // No handler in the table may claim it, so the field receives it.
      expect(await tester.sendKeyEvent(key), isFalse);
    }
    await tester.pump();
    expect(cart.products.single.quantity, 1);
  });

  group('returned lines', () {
    ProductSelectedEntity line(int id, {bool returned = false}) =>
        ProductSelectedEntity(
          variant: ProductInfoEntity(
            id: id,
            productId: id,
            variantId: id,
            name: 'Item $id',
            thumbnailImage: null,
            quantity: 2,
            fabricLength: 0,
            amount: 0,
            stock: 9,
            deliveryStatus: returned
                ? ProductDeliveryStatus.returned
                : ProductDeliveryStatus.notReturned,
          ),
          quantity: 2,
          amount: 300,
        );

    test('the cart only lets their quantity go down', () {
      final returned = line(1, returned: true);
      final cart = OrderProductCartController(type: OrderType.booking)
        ..prefill([returned]);
      addTearDown(cart.dispose);
      const error = OrderProductCartController.returnedError;
      expect(cart.increment(returned), error);
      expect(cart.setQuantity(returned, 3), error);
      cart.remove(returned);
      expect(cart.products.single, returned);

      cart.decrement(returned);
      expect(cart.products.single.quantity, 1);
      cart.decrement(cart.products.single);
      expect(cart.products.single.quantity, 1);
      expect(cart.setQuantity(cart.products.single, 2), isNull);
      expect(cart.increment(cart.products.single), error);

      expect(cart.setPrice(cart.products.single, 10), isNull);
      expect(cart.products.single.amount, 10);
    });

    testWidgets('show a check instead of remove', (tester) async {
      final cart = OrderProductCartController(type: OrderType.booking)
        ..prefill([line(1), line(2, returned: true), line(3)]);
      addTearDown(cart.dispose);
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 1200,
              height: 400,
              child: OrderProductTable(cart: cart),
            ),
          ),
        ),
      );
      expect(find.byIcon(Icons.check_circle), findsOneWidget);
      expect(find.byIcon(Icons.close), findsNWidgets(2));
      expect(find.byType(TextField), findsNWidgets(3), reason: 'quantities');
    });
  });
}
