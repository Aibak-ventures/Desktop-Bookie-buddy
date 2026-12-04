import 'package:bookie_buddy_shared/core/core/constants/enums/cooling_period_mode_enum.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_schedule_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/widgets/save_booking_schedule_section.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_date_picker_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_two_panel_layout.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Opening an order form always focuses its first field.
void main() {
  setUp(() {
    final binding = TestWidgetsFlutterBinding.ensureInitialized();
    binding.platformDispatcher.views.first
      ..physicalSize = const Size(1400, 800)
      ..devicePixelRatio = 1;
  });
  tearDown(
    () => TestWidgetsFlutterBinding.instance.platformDispatcher.views.first
        .reset(),
  );

  /// The form inside a screen that also has a field of its own (like the
  /// shell's search), focused before the form opens.
  Future<void> pump(
    WidgetTester tester,
    Widget left, {
    Key? formKey,
    FocusNode? outside,
  }) => tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Column(
          children: [
            TextField(focusNode: outside),
            Expanded(
              child: OrderTwoPanelLayout(
                key: formKey,
                left: left,
                right: const TextField(),
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Element focused() => FocusManager.instance.primaryFocus!.context! as Element;

  /// Whether the focused widget sits inside a widget matching [test].
  bool focusIsIn(WidgetTester tester, bool Function(Widget w) test) {
    var found = false;
    focused().visitAncestorElements((e) {
      found = test(e.widget);
      return !found;
    });
    return found;
  }

  testWidgets('a booking opens on its pickup date, not the booked date link', (
    tester,
  ) async {
    final schedule = SaveBookingScheduleController.create(
      coolingDays: 0,
      coolingMode: CoolingPeriodMode.after,
    );
    addTearDown(schedule.dispose);
    await pump(tester, SaveBookingScheduleSection(schedule: schedule));
    await tester.pump();
    expect(
      focusIsIn(
        tester,
        (w) => w is OrderDatePickerField && w.label == 'Pickup date',
      ),
      isTrue,
    );
  });

  testWidgets('an old booking opens on its booked date', (tester) async {
    final schedule = SaveBookingScheduleController.oldBooking();
    addTearDown(schedule.dispose);
    await pump(tester, SaveBookingScheduleSection(schedule: schedule));
    await tester.pump();
    expect(
      focusIsIn(
        tester,
        (w) => w.runtimeType.toString() == '_OptionalBookedDateField',
      ),
      isTrue,
    );
  });

  testWidgets('without dates (sales) it opens on the top-left field', (
    tester,
  ) async {
    final first = FocusNode();
    addTearDown(first.dispose);
    await pump(
      tester,
      Column(
        children: [
          TextField(focusNode: first),
          const TextField(),
        ],
      ),
    );
    await tester.pump();
    expect(first.hasFocus, isTrue);
  });

  testWidgets('focuses the first field even when something else had focus '
      '(reopening, or starting over after a save)', (tester) async {
    final outside = FocusNode();
    final first = FocusNode();
    addTearDown(outside.dispose);
    addTearDown(first.dispose);
    Widget left() => Column(children: [TextField(focusNode: first)]);

    await pump(tester, left(), formKey: const ValueKey(1), outside: outside);
    await tester.pump();
    outside.requestFocus();
    await tester.pump();
    expect(outside.hasFocus, isTrue);

    // A new form (as after a save or a type switch).
    await pump(tester, left(), formKey: const ValueKey(2), outside: outside);
    await tester.pump();
    expect(first.hasFocus, isTrue);
  });
}
