import 'package:bookie_buddy_web/core/common/widgets/custom_drop_down_field.dart';
import 'package:bookie_buddy_web/core/theme/app_field_theme.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_text_field.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('a field theme gives the order look, full width; picking works', (
    tester,
  ) async {
    final picked = <String?>[];
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 320,
            child: CustomDropDownField<String>(
              fieldTheme: AppFieldTheme.order,
              expand: true,
              hintText: 'Select purchase type',
              items: const ['Normal', 'Online'],
              itemLabelBuilder: (s) => s,
              selectedValue: 'Normal',
              onChanged: picked.add,
            ),
          ),
        ),
      ),
    );
    final field = tester.widget<TextField>(find.byType(TextField));
    final order = AppFieldTheme.order;
    expect(field.style?.fontSize, order.textStyle.fontSize);
    expect(tester.getSize(find.byType(TextField)).width, 320);

    await tester.tap(find.byType(TextField));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Online').last);
    await tester.pumpAndSettle();
    expect(picked, ['Online']);
  });

  test('order fields and dropdowns share one decoration', () {
    final theme = AppFieldTheme.order;
    final decoration = theme.decoration(hintText: 'x');
    expect(decoration.border, theme.inputDecorationTheme.border);
    expect(decoration.contentPadding, theme.contentPadding);
    expect(decoration.fillColor, theme.fillColor);
    expect(theme.decoration(enabled: false).fillColor, theme.disabledFillColor);
  });

  testWidgets('the order dropdown is as tall as an order text field', (
    tester,
  ) async {
    final text = TextEditingController();
    addTearDown(text.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 320,
            child: Column(
              children: [
                OrderTextField(
                  key: const ValueKey('text'),
                  controller: text,
                  hintText: 'Place',
                  prefixIcon: Icons.location_on,
                ),
                CustomDropDownField<String>.order(
                  key: const ValueKey('dropdown'),
                  hintText: 'Select purchase type',
                  prefixIcon: const Icon(Icons.shopping_bag_outlined, size: 16),
                  items: const ['Normal', 'Online'],
                  itemLabelBuilder: (s) => s,
                  selectedValue: 'Normal',
                  onChanged: (_) {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
    double heightOf(String key) => tester
        .getSize(
          find.descendant(
            of: find.byKey(ValueKey(key)),
            matching: find.byType(InputDecorator),
          ),
        )
        .height;
    expect(heightOf('dropdown'), closeTo(heightOf('text'), 1));
  });
}
