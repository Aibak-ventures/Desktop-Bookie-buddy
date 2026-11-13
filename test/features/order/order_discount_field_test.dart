import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_discount_field.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  late TextEditingController discount;

  setUp(() => discount = TextEditingController());
  tearDown(() => discount.dispose());

  Future<void> pump(WidgetTester tester, OrderDiscountField field) =>
      tester.pumpWidget(MaterialApp(home: Scaffold(body: field)));

  testWidgets('without a mode switch it is a plain amount field', (
    tester,
  ) async {
    discount.text = '50';
    await pump(tester, OrderDiscountField(controller: discount, base: 200));
    expect(find.text('Discount amount'), findsWidgets);
    expect(find.byType(PopupMenuButton<bool>), findsNothing);
    expect(find.textContaining('≈'), findsNothing);
  });

  testWidgets('shows the other form and switches the mode', (tester) async {
    discount.text = '50';
    final picked = <bool>[];
    await pump(
      tester,
      OrderDiscountField(
        controller: discount,
        base: 200,
        onPercentageChanged: picked.add,
      ),
    );
    expect(find.text('≈ 25%'), findsOneWidget);

    await tester.tap(find.byType(PopupMenuButton<bool>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Percentage (%)'));
    await tester.pumpAndSettle();
    expect(picked, [true]);
  });

  testWidgets('a percentage shows its amount', (tester) async {
    discount.text = '10';
    await pump(
      tester,
      OrderDiscountField(
        controller: discount,
        base: 905,
        isPercentage: true,
        onPercentageChanged: (_) {},
      ),
    );
    expect(find.text('Discount %'), findsWidgets);
    expect(find.text('≈ ₹91'), findsOneWidget);
  });
}
