import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_form_widgets.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<List<bool>> pump(WidgetTester tester, {double width = 360}) async {
    final changes = <bool>[];
    var value = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: width,
              child: StatefulBuilder(
                builder: (_, setState) => OrderFormWidgets.checkRow(
                  label: 'Decrease stock quantity',
                  hint:
                      'If unchecked, the stock quantity will not be '
                      'decreased from the inventory',
                  icon: Icons.inventory_2_outlined,
                  value: value,
                  onChanged: (v) => setState(() {
                    value = v;
                    changes.add(v);
                  }),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    return changes;
  }

  testWidgets('tapping anywhere on the card toggles it', (tester) async {
    final changes = await pump(tester);
    await tester.tap(find.text('Decrease stock quantity'));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.check_rounded), findsOneWidget);
    await tester.tap(find.byIcon(Icons.inventory_2_outlined));
    await tester.pumpAndSettle();
    expect(changes, [true, false]);
  });

  testWidgets('Space and Enter toggle it from the keyboard', (tester) async {
    final changes = await pump(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(changes, [true, false]);
  });

  testWidgets('a long hint wraps without overflow when narrow', (tester) async {
    await pump(tester, width: 220);
    expect(tester.takeException(), isNull);
  });

  testWidgets('tax: the old switch row; the whole row toggles it', (
    tester,
  ) async {
    var value = true;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: StatefulBuilder(
            builder: (_, setState) => OrderFormWidgets.taxOption(
              value: value,
              onChanged: (v) => setState(() => value = v),
              itemName: 'sale',
            ),
          ),
        ),
      ),
    );
    expect(find.text('Apply Tax'), findsOneWidget);
    expect(find.textContaining('out of this sale'), findsOneWidget);
    expect(tester.widget<Switch>(find.byType(Switch)).value, isTrue);

    await tester.tap(find.text('Apply Tax'));
    await tester.pump();
    expect(value, isFalse);
    await tester.tap(find.byType(Switch));
    await tester.pump();
    expect(value, isTrue);
  });
}
