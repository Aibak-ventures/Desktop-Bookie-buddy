import 'package:bookie_buddy_shared/core/core/common/utils/date_time_extensions.dart';
import 'package:bookie_buddy_shared/core/core/common/utils/date_time_pattern_extensions.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_schedule_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/widgets/save_booking_schedule_section.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_two_panel_layout.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// The schedule card in its old-booking layout.
void main() {
  late SaveBookingScheduleController schedule;
  setUp(() => schedule = SaveBookingScheduleController.oldBooking());
  tearDown(() => schedule.dispose());

  Future<void> pump(WidgetTester tester, {double width = 1300}) async {
    tester.view.physicalSize = Size(width, 600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: SaveBookingScheduleSection(schedule: schedule),
          ),
        ),
      ),
    );
  }

  for (final width in [400.0, 800.0, 1300.0]) {
    testWidgets('lays out without overflow at ${width}px', (tester) async {
      await pump(tester, width: width);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('dates and days only: no times, cooling or booked link', (
    tester,
  ) async {
    await pump(tester);
    expect(find.text('Booked date (optional)'), findsOneWidget);
    expect(find.text('Pickup date'), findsOneWidget);
    expect(find.text('Return date'), findsOneWidget);
    expect(find.text('Days'), findsOneWidget);
    expect(find.text('Pickup time'), findsNothing);
    expect(find.text('Cooling period'), findsNothing);
    expect(find.text('Booked date: '), findsNothing);
  });

  testWidgets('booked date: a placeholder until set; ✕ empties it', (
    tester,
  ) async {
    await pump(tester);
    expect(find.text('Select booked date'), findsOneWidget);
    expect(find.byTooltip('Clear'), findsNothing);

    final booked = DateTime.now().dateOnly.subtract(const Duration(days: 5));
    schedule.setBookedDate(booked);
    await tester.pump();
    expect(find.text(booked.uiFormat()), findsOneWidget);

    await tester.tap(find.byTooltip('Clear'));
    await tester.pump();
    expect(schedule.bookedDateOrNull, isNull);
    expect(find.text('Select booked date'), findsOneWidget);
  });

  testWidgets('opens with the booked date focused, not the pickup date', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1300, 600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: OrderTwoPanelLayout(
            left: SaveBookingScheduleSection(schedule: schedule),
            right: const TextField(),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
    final focused = FocusManager.instance.primaryFocus!.context!;
    final field = find.ancestor(
      of: find.byElementPredicate((e) => e == focused),
      matching: find.byWidgetPredicate(
        (w) => w.runtimeType.toString() == '_OptionalBookedDateField',
      ),
    );
    expect(field, findsOneWidget);
  });
}
