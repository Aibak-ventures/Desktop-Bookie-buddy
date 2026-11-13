import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_product_cart_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_rental_days.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_type.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_product_table.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_entity/product_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_variant_entity/product_variant_entity.dart';
import 'package:bookie_buddy_web/utils/extensions/number_extensions.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _product = ProductEntity(
  id: 1,
  name: 'Shirt',
  description: null,
  salePrice: '500',
  variants: [],
);
const _variant = ProductVariantEntity(id: 10, attribute: 'M', stock: 9);

/// 3 rental days plus [extra]; every line is multiplied by them.
class _Days extends ChangeNotifier implements OrderRentalDays {
  _Days({required this.canChangeExtraDays});

  @override
  final bool canChangeExtraDays;
  int extra = 0;

  @override
  int get effectiveRentalDays => 3 + extra;
  @override
  int daysFor(_) => effectiveRentalDays;
  @override
  bool get canRemoveExtraDay => extra > 0;
  @override
  void addExtraDay() {
    extra++;
    notifyListeners();
  }

  @override
  void removeExtraDay() {
    extra--;
    notifyListeners();
  }
}

Future<OrderProductCartController> _pumpTable(
  WidgetTester tester, {
  required double width,
  ValueNotifier<int?>? quantityFocusRequest,
  OrderRentalDays? days,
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

  group('Days column', () {
    FocusNode node(WidgetTester tester, String label) => tester
        .widget<Focus>(
          find.byWidgetPredicate(
            (w) => w is Focus && w.focusNode?.debugLabel == label,
          ),
        )
        .focusNode!;

    testWidgets('− / + change the extra days and the total follows', (
      tester,
    ) async {
      final days = _Days(canChangeExtraDays: true);
      addTearDown(days.dispose);
      final cart = await _pumpTable(tester, width: 1200, days: days);
      final lineTotal = cart.products.single.amount * 3;
      expect(find.text('Days'), findsOneWidget);
      expect(find.text('3'), findsOneWidget);
      expect(find.text(lineTotal.toCurrency()), findsOneWidget);

      await tester.tap(find.byIcon(Icons.add).last);
      await tester.pump();
      expect(days.extra, 1);
      expect(find.text('4'), findsOneWidget);
      expect(
        find.text((cart.products.single.amount * 4).toCurrency()),
        findsOneWidget,
      );

      await tester.tap(find.byIcon(Icons.remove).last);
      await tester.pump();
      await tester.tap(find.byIcon(Icons.remove).last);
      await tester.pump();
      expect(days.extra, 0, reason: '− stops at the rental days');
    });

    testWidgets('keys: Enter and up/down on the day controls', (tester) async {
      final days = _Days(canChangeExtraDays: true);
      addTearDown(days.dispose);
      await _pumpTable(tester, width: 1200, days: days);

      node(tester, 'daysPlus focus node').requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pump();
      expect(days.extra, 2);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump();
      expect(days.extra, 1);

      // Right from the day controls goes on to the price (it opens for
      // editing, so its pencil is gone).
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      await tester.pump();
      expect(find.byIcon(Icons.edit_outlined), findsNothing);
    });

    testWidgets('edit shows the days only', (tester) async {
      final days = _Days(canChangeExtraDays: false);
      addTearDown(days.dispose);
      await _pumpTable(tester, width: 1200, days: days);
      expect(find.text('3'), findsOneWidget);
      expect(find.byIcon(Icons.add), findsOneWidget, reason: 'quantity +');
    });

    testWidgets('sales has no Days column', (tester) async {
      await _pumpTable(tester, width: 1200);
      expect(find.text('Days'), findsNothing);
    });
  });

  testWidgets('+ adds one to the quantity', (tester) async {
    final cart = await _pumpTable(tester, width: 1200);
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(cart.products.single.quantity, 2);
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
}
