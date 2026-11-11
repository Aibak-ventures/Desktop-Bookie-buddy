import 'package:bookie_buddy_web/core/app/bloc/details_drawer_cubit/details_drawer_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_type.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_created_dialog.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Opens the dialog; [result] completes with what `show` returned.
Future<({DetailsDrawerCubit drawer, Future<bool> result})> _open(
  WidgetTester tester, {
  int? id = 5,
}) async {
  final drawer = DetailsDrawerCubit();
  addTearDown(drawer.close);
  late Future<bool> result;
  await tester.pumpWidget(
    BlocProvider.value(
      value: drawer,
      child: MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => result = OrderCreatedDialog.show(
              context,
              type: OrderType.sales,
              id: id,
            ),
            child: const Text('open'),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
  return (drawer: drawer, result: result);
}

void main() {
  testWidgets('shows the old success design with three actions', (
    tester,
  ) async {
    await _open(tester);
    expect(find.text('Successful!'), findsOneWidget);
    expect(find.text('Sale has been successfully created.'), findsOneWidget);
    expect(find.text('Close'), findsOneWidget);
    expect(find.text('View Invoice'), findsOneWidget);
    expect(find.text('View Sale'), findsOneWidget);
  });

  testWidgets('without an id only Close is offered', (tester) async {
    await _open(tester, id: null);
    expect(find.text('Close'), findsOneWidget);
    expect(find.text('View Invoice'), findsNothing);
    expect(find.text('View Sale'), findsNothing);
  });

  testWidgets('Close returns false', (tester) async {
    final opened = await _open(tester);
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();
    expect(await opened.result, isFalse);
    expect(find.text('Successful!'), findsNothing);
  });

  testWidgets('View Sale opens the sales drawer and returns true', (
    tester,
  ) async {
    final opened = await _open(tester);
    await tester.tap(find.text('View Sale'));
    await tester.pumpAndSettle();
    expect(await opened.result, isTrue);
    expect(opened.drawer.state.isOpenFor(DetailsDrawerType.sales), isTrue);
    expect(opened.drawer.state.selectedId, 5);
  });

  testWidgets('closes itself after 10 seconds', (tester) async {
    final opened = await _open(tester);
    expect(find.text('Auto-closing in 10 seconds...'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Auto-closing in 9 seconds...'), findsOneWidget);
    await tester.pump(const Duration(seconds: 8));
    expect(find.text('Auto-closing in 1 second...'), findsOneWidget);
    expect(find.text('Successful!'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.text('Successful!'), findsNothing);
    expect(await opened.result, isFalse);
  });
}
