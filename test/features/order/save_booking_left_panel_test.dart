import 'package:bookie_buddy_shared/core/core/common/models/pagination_model/pagination_model.dart';
import 'package:bookie_buddy_shared/core/core/common/utils/date_time_extensions.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/booking_rental_unit_enum.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/booking_status_enums.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/cooling_period_mode_enum.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/main_service_type_enums.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/payment_method_enums.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_details_entity/booking_details_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_other_details_entity/booking_other_details_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_payment_history_entity/booking_payment_history_entity.dart';
import 'package:bookie_buddy_shared/core/features/client/domain/entities/client_entity/client_entity.dart';
import 'package:bookie_buddy_shared/core/features/product/domain/entities/product_info_entity/product_info_entity.dart';
import 'package:bookie_buddy_web/core/app/bloc/details_drawer_cubit/details_drawer_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_form_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/widgets/save_booking_left_panel.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/widgets/save_booking_schedule_section.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/cubit/order_product_scan_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/cubit/order_product_search_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_type.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_entity/product_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_variant_entity/product_variant_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/usecases/find_variant_id_by_external_code_usecase.dart';
import 'package:bookie_buddy_web/features/product/domain/usecases/get_available_products_paginated_usecase.dart';
import 'package:bookie_buddy_web/features/product/domain/usecases/search_and_filter_products_usecase.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

final _today = DateTime.now().dateOnly;

ProductEntity _product({int stock = 1}) => ProductEntity(
  id: 1,
  name: 'Saree',
  description: null,
  price: 300,
  variants: [ProductVariantEntity(id: 10, attribute: 'M', stock: stock)],
);

String _ymd(DateTime d) => d.format(reverse: true);

/// Booking 40 with one vehicle (variant 10), picked up tomorrow.
BookingDetailsEntity _booking() => BookingDetailsEntity(
  id: 40,
  invoiceId: 'B-1',
  createdAt: _ymd(_today),
  bookedDate: _ymd(_today),
  pickupDate: _ymd(_today.add(const Duration(days: 1))),
  returnDate: _ymd(_today.add(const Duration(days: 3))),
  totalAmount: 0,
  totalAmountWithSecurity: 0,
  paidAmount: 0,
  paidAmountWithSecurity: 0,
  totalPayable: 0,
  purchaseMode: PurchaseMode.normal,
  bookingStatus: BookingStatus.upcoming,
  paymentStatus: PaymentStatus.pending,
  deliveryStatus: DeliveryStatus.booked,
  staffId: 3,
  staffName: 'Ravi',
  otherDetails: const BookingOtherDetailsEntity(),
  client: const ClientEntity(id: 9, name: 'Afnan', phone1: '+919876543210'),
  bookedItems: const [
    ProductInfoEntity(
      id: 1,
      variantId: 10,
      productId: 1,
      name: 'Car',
      thumbnailImage: null,
      quantity: 1,
      fabricLength: 0,
      amount: 600,
      mainServiceType: MainServiceType.vehicle,
    ),
  ],
  securityTransactionSummary: const BookingSecuritySummaryEntity(
    totalSecurityAmount: 0,
    totalRefunded: 0,
    totalDeducted: 0,
    pendingDeposit: 0,
  ),
  isSecurityPaid: false,
  pickupTime: null,
  returnTime: null,
  refundTotal: 0,
  refundableBalance: 0,
  documents: const [],
  rentalUnit: BookingRentalUnit.daily,
  balanceAmount: 0,
);

/// Answers every availability check with [stock] for variant 10.
class _FakeAvailable implements GetAvailableProductsPaginatedUseCase {
  int stock = 1;
  final checks = <List<int>?>[];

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
    checks.add(variantIds);
    return PaginationModel(data: [_product(stock: stock)]);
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

/// The scan buttons need it; nothing is scanned here.
class _FakeFindVariant implements FindVariantIdByExternalCodeUseCase {
  @override
  Future<int?> call(String code) async => null;
}

void main() {
  late _FakeAvailable available;
  late OrderProductSearchCubit search;
  late SaveBookingFormController form;

  setUp(() {
    available = _FakeAvailable();
    search = OrderProductSearchCubit(
      type: OrderType.booking,
      searchProducts: _FakeSearch(),
      availableProducts: available,
    );
    form = SaveBookingFormController.create(shop: null, settings: null);
    form.cart.add(_product(), _product().variants.single);
  });

  tearDown(() {
    search.close();
    form.dispose();
  });

  Future<void> pumpPanel(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1600, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MultiBlocProvider(
            providers: [
              BlocProvider.value(value: search),
              BlocProvider(create: (_) => DetailsDrawerCubit()),
              BlocProvider(
                create: (_) => OrderProductScanCubit(
                  cart: form.cart,
                  search: search,
                  isSaving: () => false,
                  findVariantId: _FakeFindVariant(),
                ),
              ),
            ],
            child: SaveBookingLeftPanel(form: form),
          ),
        ),
      ),
    );
  }

  testWidgets('starts the search on the booking dates', (tester) async {
    await pumpPanel(tester);
    expect(search.window, form.schedule.availabilityWindow);
    expect(available.checks, isEmpty, reason: 'create: nothing to check');
    expect(find.text('Days'), findsOneWidget);
  });

  testWidgets('new dates re-check the cart; unavailable lines can be removed', (
    tester,
  ) async {
    await pumpPanel(tester);
    available.stock = 0;
    form.schedule.setReturnDate(_today.add(const Duration(days: 4)));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(available.checks.single, [10]);
    expect(search.window, form.schedule.availabilityWindow);
    expect(find.text('Product is unavailable'), findsOneWidget);

    await tester.tap(find.text('Remove'));
    await tester.pumpAndSettle();
    expect(form.cart.products, isEmpty);
  });

  testWidgets('keeping unavailable lines keeps them, with the new stock', (
    tester,
  ) async {
    await pumpPanel(tester);
    available.stock = 0;
    form.schedule.setCoolingDays(2);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Keep selected'));
    await tester.pumpAndSettle();
    expect(form.cart.products.single.variant.stock, 0);
  });

  testWidgets('edit checks the cart once when it opens', (tester) async {
    form.dispose();
    form = SaveBookingFormController.edit(
      _booking(),
      fallbackCoolingMode: CoolingPeriodMode.after,
    );
    await pumpPanel(tester);
    await tester.pumpAndSettle();
    expect(available.checks.single, [10]);
    expect(find.text('Product is unavailable'), findsNothing);
    expect(find.byIcon(Icons.add), findsOneWidget, reason: 'no day controls');
  });

  testWidgets('extra days change the total but check nothing', (tester) async {
    await pumpPanel(tester);
    form.schedule.addExtraDay();
    await tester.pump(const Duration(milliseconds: 300));
    expect(available.checks, isEmpty);
  });

  group('schedule section', () {
    for (final width in [400.0, 800.0, 1300.0]) {
      testWidgets('lays out without overflow at ${width}px', (tester) async {
        tester.view.physicalSize = Size(width, 600);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: SingleChildScrollView(
                child: SaveBookingScheduleSection(schedule: form.schedule),
              ),
            ),
          ),
        );
        expect(tester.takeException(), isNull);
        expect(find.text('Pickup date'), findsOneWidget);
        expect(find.text('Cooling period'), findsOneWidget);
      });
    }

    Future<List<String>> pumpSection(
      WidgetTester tester, {
      required SaveBookingFormController form,
    }) async {
      final done = <String>[];
      tester.view.physicalSize = const Size(1600, 400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SaveBookingScheduleSection(
              schedule: form.schedule,
              onDone: () => done.add('done'),
            ),
          ),
        ),
      );
      return done;
    }

    testWidgets('create shows the booked date link', (tester) async {
      await pumpSection(tester, form: form);
      expect(find.text('Booked date: '), findsOneWidget);
      expect(find.text('None'), findsOneWidget);
    });

    FocusNode node(WidgetTester tester, String label) => tester
        .widget<Focus>(
          find.byWidgetPredicate(
            (w) => w is Focus && w.focusNode?.debugLabel == label,
          ),
        )
        .focusNode!;

    testWidgets('Enter on the days moves on; Enter on the cooling period '
        'opens its list and choosing moves on', (tester) async {
      final done = await pumpSection(tester, form: form);
      node(tester, 'rentalDays').requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      expect(done, ['done']);

      done.clear();
      node(tester, 'coolingPeriod').requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(done, isEmpty, reason: 'Enter only opens the list');
      await tester.tap(find.text('2 days').last);
      await tester.pumpAndSettle();
      expect(done, ['done']);
    });

    testWidgets('Tab on the cooling period moves on, like Enter', (
      tester,
    ) async {
      final done = await pumpSection(tester, form: form);
      node(tester, 'coolingPeriod').requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      expect(done, ['done']);
    });

    testWidgets('days: ← → change the added days like ↓ ↑', (tester) async {
      await pumpSection(tester, form: form);
      node(tester, 'rentalDays').requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      expect(form.schedule.extraDays, 2);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      expect(form.schedule.extraDays, 1);
    });

    testWidgets('days: − / + and up / down change the added days', (
      tester,
    ) async {
      await pumpSection(tester, form: form);
      final schedule = form.schedule;
      final base = schedule.effectiveRentalDays;

      await tester.tap(find.byIcon(Icons.add));
      await tester.pump();
      expect(schedule.extraDays, 1);
      expect(find.text('(+1 added)'), findsOneWidget);

      node(tester, 'rentalDays').requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pump();
      expect(schedule.effectiveRentalDays, base + 2);

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.tap(find.byIcon(Icons.remove));
      await tester.pump();
      await tester.tap(find.byIcon(Icons.remove));
      await tester.pump();
      expect(schedule.extraDays, 0, reason: '− stops at none added');
    });

    testWidgets('edit shows the days only; the cooling period moves on', (
      tester,
    ) async {
      form.dispose();
      form = SaveBookingFormController.edit(
        _booking(),
        fallbackCoolingMode: CoolingPeriodMode.after,
      );
      final done = await pumpSection(tester, form: form);
      expect(find.byIcon(Icons.add), findsNothing);
      expect(find.text('2 days'), findsOneWidget);

      node(tester, 'coolingPeriod').requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      await tester.tap(find.text('2 days').last);
      await tester.pumpAndSettle();
      expect(done, ['done']);
    });

    testWidgets('← → on the cooling period switch before / after', (
      tester,
    ) async {
      await pumpSection(tester, form: form);
      final before = form.schedule.coolingMode;
      node(tester, 'coolingPeriod').requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      expect(form.schedule.coolingMode, isNot(before));
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      expect(form.schedule.coolingMode, before);
      expect(node(tester, 'coolingPeriod').hasFocus, isTrue);
    });

    testWidgets('the mode toggle switches before / after', (tester) async {
      await pumpSection(tester, form: form);
      final before = form.schedule.coolingMode;
      await tester.tap(find.byType(TextButton));
      await tester.pump();
      expect(form.schedule.coolingMode, isNot(before));
    });
  });
}
