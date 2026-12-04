import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_discount_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_discount_field.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  late OrderDiscountController discount;
  var base = 200;

  setUp(() {
    base = 200;
    discount = OrderDiscountController(base: () => base);
  });
  tearDown(() => discount.dispose());

  Future<void> pump(WidgetTester tester) => tester.pumpWidget(
    MaterialApp(
      home: Scaffold(body: OrderDiscountField(controller: discount)),
    ),
  );

  testWidgets('shows the other form and switches the mode', (tester) async {
    discount.text = '50';
    await pump(tester);
    expect(find.text('≈ 25%'), findsOneWidget);

    await tester.tap(find.byType(PopupMenuButton<bool>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Percentage (%)'));
    await tester.pumpAndSettle();
    expect(discount.isPercentage, isTrue);
    expect(discount.text, '25');
    expect(find.text('Discount %'), findsWidgets);
  });

  testWidgets('a percentage shows its amount', (tester) async {
    base = 905;
    discount
      ..setPercentage(true)
      ..text = '10';
    await pump(tester);
    expect(find.text('≈ ₹91'), findsOneWidget);
  });

  testWidgets('typing: whole ₹ for an amount, 2 decimals for a %', (
    tester,
  ) async {
    await pump(tester);
    await tester.enterText(find.byType(TextField), '12.5');
    expect(discount.text, '125');

    discount.setPercentage(true);
    await tester.pump();
    await tester.enterText(find.byType(TextField), '12.567');
    expect(discount.text, '12.56');
    expect(discount.amount, 25);
  });
}
