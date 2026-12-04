import 'package:bookie_buddy_web/core/common/widgets/custom_phone_number_field.dart';
import 'package:bookie_buddy_web/core/theme/app_field_theme.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_date_picker_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_two_panel_layout.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Tab stays in the details panel: date → phone → place', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final date = FocusNode(debugLabel: 'date');
    final phone = FocusNode(debugLabel: 'phone');
    final place = FocusNode(debugLabel: 'place');
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: OrderTwoPanelLayout(
            left: Column(
              children: [
                const TextField(),
                const SizedBox(height: 200),
                Focus(debugLabel: 'row', child: Container(height: 40)),
              ],
            ),
            right: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 80),
                  OrderDatePickerField(
                    label: 'Sale date',
                    value: DateTime(2026),
                    onChanged: (_) {},
                    firstDate: DateTime(2025),
                    lastDate: DateTime(2027),
                    focusNode: date,
                  ),
                  const SizedBox(height: 30),
                  CustomPhoneNumberField(
                    hintText: 'Phone',
                    isRequired: false,
                    focusNode: phone,
                    theme: AppFieldTheme.order,
                  ),
                  TextField(focusNode: place),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    date.requestFocus();
    await tester.pump();
    final stops = <String?>[];
    for (var i = 0; i < 3; i++) {
      stops.add(FocusManager.instance.primaryFocus?.debugLabel);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
    }
    expect(stops, ['date', 'phone', 'place']);
  });
}
