import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_details_side_panel.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('moving on from the last visible field goes to the next field, '
      'scrolled out of view, before the footer', (tester) async {
    final fields = List.generate(8, (i) => FocusNode(debugLabel: 'field $i'));
    final footer = FocusNode(debugLabel: 'footer');
    addTearDown(() {
      for (final node in [...fields, footer]) {
        node.dispose();
      }
    });
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            height: 300,
            child: OrderDetailsSidePanel(
              footer: TextButton(
                focusNode: footer,
                onPressed: () {},
                child: const Text('Save'),
              ),
              children: [
                for (final node in fields)
                  SizedBox(height: 120, child: TextField(focusNode: node)),
              ],
            ),
          ),
        ),
      ),
    );
    // Only the first field is visible; the rest are scrolled under the footer.
    final firstField = fields[0];
    firstField.requestFocus();
    await tester.pump();
    for (var i = 1; i < fields.length; i++) {
      FocusManager.instance.primaryFocus!.nextFocus();
      await tester.pumpAndSettle();
      expect(fields[i].hasFocus, isTrue, reason: 'field $i');
    }
    FocusManager.instance.primaryFocus!.nextFocus();
    await tester.pumpAndSettle();
    expect(footer.hasFocus, isTrue);
  });
}
