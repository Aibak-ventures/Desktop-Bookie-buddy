import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_dropdown_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_product_search_bar.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_two_panel_layout.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('order dropdown: Enter opens, arrows move, Enter chooses', (
    tester,
  ) async {
    final focus = FocusNode();
    addTearDown(focus.dispose);
    final picked = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 300,
            child: OrderDropdownField<String>(
              focusNode: focus,
              hintText: 'Select',
              items: const ['a', 'b'],
              itemLabelBuilder: (s) => s,
              onChanged: picked.add,
            ),
          ),
        ),
      ),
    );
    focus.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.text('b'), findsOneWidget, reason: 'Enter opens the list');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(picked, hasLength(1));
  });

  testWidgets('Tab in the search field hands focus to the details panel', (
    tester,
  ) async {
    final query = TextEditingController();
    final searchFocus = FocusNode();
    final staffFocus = FocusNode(debugLabel: 'staff');
    addTearDown(() {
      query.dispose();
      searchFocus.dispose();
      staffFocus.dispose();
    });
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: OrderTwoPanelLayout(
            left: Builder(
              builder: (context) => OrderProductSearchBar(
                controller: query,
                focusNode: searchFocus,
                layerLink: LayerLink(),
                onFilterTap: () {},
                onTabOut: OrderTwoPanelLayout.focusDetailsOf(context),
              ),
            ),
            right: Column(
              children: [
                TextField(focusNode: staffFocus),
                const TextField(),
              ],
            ),
          ),
        ),
      ),
    );
    searchFocus.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    expect(searchFocus.hasFocus, isFalse);
    expect(staffFocus.hasFocus, isTrue, reason: 'search → details');
  });
}
