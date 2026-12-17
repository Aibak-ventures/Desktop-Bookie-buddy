import 'dart:async';

import 'package:bookie_buddy_shared/core/core/common/models/pagination_model/pagination_model.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/main_service_type_enums.dart';
import 'package:bookie_buddy_web/core/app/bloc/details_drawer_cubit/details_drawer_cubit.dart';
import 'package:bookie_buddy_web/core/app/my_app.dart';
import 'package:bookie_buddy_web/features/booking/domain/rules/booking_date_rules.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_product_cart_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/cubit/order_product_scan_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/cubit/order_product_search_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/helpers/order_product_rules.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_type.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_products_panel.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_entity/product_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_variant_entity/product_variant_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/usecases/find_variant_id_by_external_code_usecase.dart';
import 'package:bookie_buddy_web/features/product/domain/usecases/get_available_products_paginated_usecase.dart';
import 'package:bookie_buddy_web/features/product/domain/usecases/search_and_filter_products_usecase.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Knows one external code, 8901, on variant 10.
class _FakeFindVariant implements FindVariantIdByExternalCodeUseCase {
  final calls = <String>[];

  @override
  Future<int?> call(String code) async {
    calls.add(code);
    return code == '8901' ? 10 : null;
  }
}

/// Has variant 10, with [stock] in the shop and [remaining] on the dates.
class _FakeAvailable implements GetAvailableProductsPaginatedUseCase {
  int stock = 5;
  int remaining = 5;
  MainServiceType? service;
  final calls = <({String pickupDate, int? bookingId, List<int>? variants})>[];

  /// Holds the answers back until completed.
  Completer<void>? gate;

  @override
  Future<PaginationModel<ProductEntity>> call({
    int? serviceId,
    required String pickupDate,
    required String returnDate,
    required String? nextPageUrl,
    String? query,
    String? type,
    int? startPrice,
    int? endPrice,
    TimeOfDay? pickupTime,
    TimeOfDay? returnTime,
    int? bookingId,
    List<int>? variantIds,
  }) async {
    calls.add((
      pickupDate: pickupDate,
      bookingId: bookingId,
      variants: variantIds,
    ));
    final (stock, remaining) = (this.stock, this.remaining);
    await gate?.future;
    return PaginationModel(
      data: [
        if (variantIds?.single == 10)
          ProductEntity(
            id: 1,
            name: 'Saree',
            description: null,
            mainServiceType: service,
            price: 300,
            salePrice: 900,
            variants: [
              ProductVariantEntity(
                id: 10,
                attribute: 'M',
                stock: stock,
                remainingStock: remaining,
              ),
            ],
          ),
      ],
    );
  }
}

class _FakeSearch implements SearchAndFilterProductsUseCase {
  @override
  Future<PaginationModel<ProductEntity>> call({
    int? serviceId,
    required String? query,
    required String? type,
    required int? startPrice,
    required int? endPrice,
    int page = 1,
    bool includeInStockOnly = true,
  }) async => PaginationModel(data: const []);
}

BookingAvailabilityWindow _window(int day) => (
  pickupDate: DateTime(2030, 1, day),
  pickupTime: null,
  returnDate: DateTime(2030, 1, day + 1),
  returnTime: null,
);

void main() {
  late _FakeFindVariant findVariant;
  late _FakeAvailable available;
  late OrderProductSearchCubit search;
  late OrderProductCartController cart;
  late OrderProductScanCubit scanner;
  late DetailsDrawerCubit drawer;
  var isSaving = false;

  setUp(() {
    findVariant = _FakeFindVariant();
    available = _FakeAvailable();
    drawer = DetailsDrawerCubit();
    isSaving = false;
  });

  // Not awaited: a stream closed inside a test only finishes on that test's
  // clock, which has stopped by now.
  tearDown(() {
    unawaited(scanner.close());
    unawaited(search.close());
    unawaited(drawer.close());
    cart.dispose();
  });

  Future<void> show(WidgetTester tester, Widget panel) => tester.pumpWidget(
    MaterialApp(
      navigatorKey: navigatorKey,
      home: Scaffold(
        body: MultiBlocProvider(
          providers: [
            BlocProvider.value(value: search),
            BlocProvider.value(value: scanner),
            BlocProvider.value(value: drawer),
          ],
          child: panel,
        ),
      ),
    ),
  );

  Future<void> pump(
    WidgetTester tester, {
    OrderType type = OrderType.booking,
    int? bookingId,
    bool isEdit = false,
  }) async {
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    search = OrderProductSearchCubit(
      type: type,
      bookingId: bookingId,
      searchProducts: _FakeSearch(),
      availableProducts: available,
    );
    if (type == OrderType.booking) search.setWindow(_window(1));
    cart = OrderProductCartController(type: type);
    scanner = OrderProductScanCubit(
      cart: cart,
      search: search,
      isSaving: () => isSaving,
      findVariantId: findVariant,
    );
    await show(
      tester,
      OrderProductsPanel(
        cart: cart,
        isSales: type == OrderType.sales,
        isEdit: isEdit,
      ),
    );
  }

  Future<void> turnOn(WidgetTester tester) async {
    await tester.tap(find.widgetWithIcon(IconButton, Icons.qr_code_scanner));
    await tester.pump();
  }

  const keys = {
    'S': LogicalKeyboardKey.keyS,
    'P': LogicalKeyboardKey.keyP,
    'V': LogicalKeyboardKey.keyV,
    '-': LogicalKeyboardKey.minus,
    '0': LogicalKeyboardKey.digit0,
    '1': LogicalKeyboardKey.digit1,
    '3': LogicalKeyboardKey.digit3,
    '8': LogicalKeyboardKey.digit8,
    '9': LogicalKeyboardKey.digit9,
  };

  Future<void> scan(WidgetTester tester, String code) async {
    for (final c in code.split('')) {
      await tester.sendKeyEvent(keys[c]!, character: c);
    }
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    await tester.pump();
  }

  /// Lets the snackbars close.
  Future<void> settle(WidgetTester tester) =>
      tester.pumpAndSettle(const Duration(seconds: 5));

  testWidgets('a label adds its product; again adds one, without a lookup', (
    tester,
  ) async {
    await pump(tester, bookingId: 40);
    await turnOn(tester);
    await scan(tester, 'S3-P1-V10');
    expect(cart.products.single.quantity, 1);
    expect(available.calls.single.variants, [10]);
    expect(available.calls.single.bookingId, 40);
    expect(find.text('Saree (M) added'), findsOneWidget);

    await scan(tester, 'S3-P1-V10');
    expect(cart.products.single.quantity, 2);
    expect(available.calls, hasLength(1));
    expect(findVariant.calls, isEmpty);
    await settle(tester);
  });

  testWidgets('a scanned product does not take the focus', (tester) async {
    await pump(tester);
    await turnOn(tester);
    await scan(tester, 'S3-P1-V10');
    await tester.pump();
    expect(
      FocusManager.instance.primaryFocus?.context?.widget,
      isNot(isA<EditableText>()),
      reason: 'a new line must not take the next scan',
    );
    await settle(tester);
  });

  testWidgets('repeats while the first lookup runs all count', (tester) async {
    available.gate = Completer();
    await pump(tester);
    await turnOn(tester);
    for (var i = 0; i < 3; i++) {
      await scan(tester, '8901');
    }
    expect(cart.isEmpty, isTrue);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    available.gate!.complete();
    await tester.pump();
    await tester.pump();
    expect(cart.products.single.quantity, 3);
    expect(findVariant.calls, ['8901']);
    expect(available.calls, hasLength(1));
    await settle(tester);
  });

  testWidgets('dates changed during a lookup: uses the new ones', (
    tester,
  ) async {
    final gate = available.gate = Completer();
    await pump(tester);
    await turnOn(tester);
    await scan(tester, 'S3-P1-V10');
    available.remaining = 0;
    search.setWindow(_window(5));
    gate.complete();
    await tester.pump();
    await tester.pump();
    expect(available.calls, hasLength(2));
    expect(cart.isEmpty, isTrue);
    expect(find.text('Saree: This item is out of stock'), findsOneWidget);
    await settle(tester);
  });

  testWidgets('sales: sale price and the plain stock', (tester) async {
    available.remaining = 0;
    await pump(tester, type: OrderType.sales);
    await turnOn(tester);
    await scan(tester, '8901');
    expect(cart.products.single.amount, 900);
    await settle(tester);
  });

  testWidgets('old booking: adds what is out of stock', (tester) async {
    available
      ..stock = 0
      ..remaining = 0;
    await pump(tester, type: OrderType.oldBooking);
    await turnOn(tester);
    await scan(tester, 'S3-P1-V10');
    await scan(tester, 'S3-P1-V10');
    expect(cart.products.single.quantity, 2);
    await settle(tester);
  });

  testWidgets('unknown codes and materials are refused', (tester) async {
    await pump(tester);
    await turnOn(tester);
    await scan(tester, '8888');
    expect(find.text('No product found for code "8888"'), findsOneWidget);
    await scan(tester, 'S3-P1-V99');
    expect(
      find.textContaining('No product found for code "S3-P1-V99"'),
      findsOneWidget,
    );
    available.service = MainServiceType.values.firstWhere((t) => t.isMaterial);
    await scan(tester, 'S3-P1-V10');
    expect(cart.isEmpty, isTrue);
    await settle(tester);
  });

  testWidgets('stock is asked again, not remembered', (tester) async {
    available.remaining = 0;
    await pump(tester);
    expect(await scanner.addByCode('8901'), isNull);
    available.remaining = 1;
    expect(await scanner.addByCode('8901'), 'Saree (M) added');
    expect(findVariant.calls, ['8901'], reason: 'its variant is known');
    // Used up by now, then one more comes free.
    expect(await scanner.addByCode('S3-P1-V10'), isNull);
    available.remaining = 2;
    expect(await scanner.addByCode('S3-P1-V10'), 'Saree (M): quantity 2');
  });

  testWidgets('a line takes over the stock it was added with', (tester) async {
    available.remaining = 1;
    await pump(tester);
    await scanner.addByCode('S3-P1-V10');
    available.remaining = 4;
    await scanner.addByCode('S3-P1-V10');
    final line = cart.products.single;
    expect(OrderProductRules.exceedsStock(OrderType.booking, line), isFalse);
    expect(cart.isAtMaxQuantity(line), isFalse);
    expect(cart.setQuantity(line, 4), isNull);
    expect(cart.setQuantity(line, 5), isNotNull);
  });

  testWidgets('still added when the panel goes away meanwhile', (tester) async {
    final gate = available.gate = Completer();
    await pump(tester);
    await turnOn(tester);
    await scan(tester, '8901');
    await show(tester, const SizedBox());
    gate.complete();
    await tester.pump();
    expect(cart.products.single.quantity, 1);
    expect(scanner.state.isLookingUp, isFalse);
  });

  testWidgets('dropped when the form goes away meanwhile', (tester) async {
    final gate = available.gate = Completer();
    await pump(tester);
    final adding = scanner.addByCode('8901');
    unawaited(scanner.close());
    gate.complete();
    expect(await adding, isNull);
    expect(cart.isEmpty, isTrue);
  });

  testWidgets('nothing is added while saving', (tester) async {
    await pump(tester);
    isSaving = true;
    expect(await scanner.addByCode('8901'), isNull);
    expect(cart.isEmpty, isTrue);
    expect(scanner.state.errors.single, contains('being saved'));
  });

  testWidgets('codes the backend cannot look up are refused', (tester) async {
    await pump(tester);
    expect(await scanner.addByCode('ABC.01'), isNull);
    expect(findVariant.calls, isEmpty);
    expect(scanner.state.errors.single, contains('"ABC.01"'));
  });

  testWidgets('errors stay through later scans until dismissed', (
    tester,
  ) async {
    await pump(tester);
    await turnOn(tester);
    await scan(tester, '8888');
    await scan(tester, '8901');
    expect(cart.products, hasLength(1));
    expect(find.text('No product found for code "8888"'), findsOneWidget);
    await tester.tap(find.byTooltip('Dismiss'));
    await tester.pump();
    expect(find.text('No product found for code "8888"'), findsNothing);
    await settle(tester);
  });

  testWidgets('no scans under the details drawer, except on edit', (
    tester,
  ) async {
    for (final isEdit in [false, true]) {
      await pump(tester, isEdit: isEdit);
      await turnOn(tester);
      drawer.openBooking(7);
      await tester.pump();
      await scan(tester, 'S3-P1-V10');
      expect(cart.products, hasLength(isEdit ? 1 : 0));
      await settle(tester);
      if (!isEdit) {
        drawer.closeDrawer();
        await tester.pumpWidget(const SizedBox());
        unawaited(scanner.close());
        unawaited(search.close());
        cart.dispose();
      }
    }
  });

  testWidgets('the code dialog keeps the error of an earlier code', (
    tester,
  ) async {
    await pump(tester);
    await tester.tap(
      find.widgetWithIcon(IconButton, Icons.keyboard_alt_outlined),
    );
    await tester.pumpAndSettle();
    final dialog = find.byType(AlertDialog);
    final field = find.descendant(of: dialog, matching: find.byType(TextField));
    for (final code in ['8888', '8901']) {
      await tester.enterText(field, code);
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();
    }
    await tester.pumpAndSettle();
    Finder inDialog(String text) =>
        find.descendant(of: dialog, matching: find.text(text));
    expect(inDialog('Saree (M) added'), findsOneWidget);
    expect(inDialog('No product found for code "8888"'), findsOneWidget);
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.text('No product found for code "8888"'), findsOneWidget);
  });

  testWidgets('the code dialog adds one code after another', (tester) async {
    await pump(tester);
    await tester.tap(
      find.widgetWithIcon(IconButton, Icons.keyboard_alt_outlined),
    );
    await tester.pumpAndSettle();
    final field = find.descendant(
      of: find.byType(AlertDialog),
      matching: find.byType(TextField),
    );
    for (final (code, message) in [
      ('8901', 'Saree (M) added'),
      ('8901', 'Saree (M): quantity 2'),
      ('8888', 'No product found for code "8888"'),
    ]) {
      await tester.enterText(field, code);
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      expect(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.text(message),
        ),
        findsOneWidget,
      );
      expect(tester.widget<TextField>(field).focusNode!.hasFocus, isTrue);
    }
    expect(cart.products.single.quantity, 2);
  });
}
