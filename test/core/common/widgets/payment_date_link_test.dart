import 'package:bookie_buddy_web/core/common/widgets/keyboard_navigable_date_picker.dart';
import 'package:bookie_buddy_web/core/common/widgets/payment_date_link.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  final picked = <DateTime>[];
  setUp(picked.clear);

  Future<KeyboardNavigableDatePicker> open(
    WidgetTester tester, {
    required DateTime date,
    DateTime? firstDate,
    DateTime? lastDate,
  }) async {
    // The test font is wide enough to overflow the picker's month title.
    tester.platformDispatcher.textScaleFactorTestValue = 0.5;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: PaymentDateLink(
              label: 'Paid on',
              date: date,
              firstDate: firstDate,
              lastDate: lastDate,
              onChanged: picked.add,
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.textContaining('Paid on'));
    await tester.pumpAndSettle();
    return tester.widget(find.byType(KeyboardNavigableDatePicker));
  }

  testWidgets('reports the picked date', (tester) async {
    await open(
      tester,
      date: DateTime(2026, 1, 9),
      firstDate: DateTime(2026, 1, 5),
      lastDate: DateTime(2026, 1, 10),
    );
    await tester.tap(find.text('4'));
    await tester.pumpAndSettle();
    expect(picked, isEmpty);
    await tester.tap(find.text('6'));
    await tester.pumpAndSettle();
    expect(picked, [DateTime(2026, 1, 6)]);
  });

  testWidgets('cancelling reports nothing', (tester) async {
    await open(tester, date: DateTime(2026), lastDate: DateTime(2026, 1, 10));
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(picked, isEmpty);
  });

  testWidgets('moves a date outside the range to its nearest end', (
    tester,
  ) async {
    await open(
      tester,
      date: DateTime(2025, 12, 1),
      firstDate: DateTime(2026, 1, 5),
      lastDate: DateTime(2026, 1, 10),
    );
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(picked, [DateTime(2026, 1, 5)]);
  });

  testWidgets('goes back five years without a usable first date', (
    tester,
  ) async {
    final picker = await open(
      tester,
      date: DateTime(2026, 1, 9),
      firstDate: DateTime(2026, 2, 1),
      lastDate: DateTime(2026, 1, 10),
    );
    expect(picker.firstDate, DateTime(2021));
  });

  testWidgets('ends today by default', (tester) async {
    final before = DateTime.now();
    final picker = await open(tester, date: DateTime(2026));
    expect(picker.lastDate.isBefore(before), isFalse);
    expect(picker.lastDate.isAfter(DateTime.now()), isFalse);
  });
}
