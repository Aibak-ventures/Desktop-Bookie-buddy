import 'dart:async';

import 'package:bookie_buddy_shared/core/core/common/models/pagination_model/pagination_model.dart';
import 'package:bookie_buddy_shared/core/features/client/domain/usecases/get_client_details_usecase.dart';
import 'package:bookie_buddy_shared/core/features/client/domain/usecases/get_clients_usecase.dart';
import 'package:bookie_buddy_shared/core/features/sales/domain/entities/sale_details_entity/sale_details_entity.dart';
import 'package:bookie_buddy_web/core/app/bloc/details_drawer_cubit/details_drawer_cubit.dart';
import 'package:bookie_buddy_web/core/app/my_app.dart';
import 'package:bookie_buddy_web/core/common/entities/user_entity/user_entity.dart';
import 'package:bookie_buddy_web/core/constants/enums/app_premium_features_enum.dart';
import 'package:bookie_buddy_web/core/di/app_dependencies.dart';
import 'package:bookie_buddy_web/features/accounts/presentation/common/bloc/accounts_cubit/accounts_cubit.dart';
import 'package:bookie_buddy_web/features/auth/presentation/bloc/user_cubit/user_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/pages/save_order_screen.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/sales/widgets/save_sales_form.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/cubit/order_product_scan_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_products_panel.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_entity/product_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_variant_entity/product_variant_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/usecases/find_variant_id_by_external_code_usecase.dart';
import 'package:bookie_buddy_web/features/product/domain/usecases/get_available_products_paginated_usecase.dart';
import 'package:bookie_buddy_web/features/product/domain/usecases/search_and_filter_products_usecase.dart';
import 'package:bookie_buddy_web/features/sales/domain/entities/sales_request_entity/sales_request_entity.dart';
import 'package:bookie_buddy_web/features/sales/domain/sale_changes.dart';
import 'package:bookie_buddy_web/features/sales/domain/usecases/create_sale_usecase.dart';
import 'package:bookie_buddy_web/features/sales/domain/usecases/update_sale_usecase.dart';
import 'package:bookie_buddy_web/features/staff/domain/entities/staff_entity/staff_entity.dart';
import 'package:bookie_buddy_web/features/staff/domain/usecases/get_staffs_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _User extends Cubit<UserEntity?> implements UserCubit {
  _User() : super(null);

  @override
  bool hasFeature(AppPremiumFeatures feature, {bool isUserSpecific = false}) =>
      true;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Accounts extends Cubit<AccountsState> implements AccountsCubit {
  _Accounts() : super(const AccountsState.initial());

  @override
  Future<void> loadAccounts({bool forceRefresh = false}) async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Staffs extends Fake implements GetStaffsUseCase {
  @override
  Future<PaginationModel<StaffEntity>> call({int page = 1}) async =>
      PaginationModel(data: const []);
}

class _Clients extends Fake implements GetClientsUseCase {}

class _ClientDetails extends Fake implements GetClientDetailsUseCase {}

class _CreateSale extends Fake implements CreateSaleUseCase {}

class _FindVariant extends Fake implements FindVariantIdByExternalCodeUseCase {}

class _Search extends Fake implements SearchAndFilterProductsUseCase {}

class _UpdateSale implements UpdateSaleUseCase {
  final requests = <SalesRequestEntity>[];

  @override
  Future<void> call(SalesRequestEntity salesRequest) async =>
      requests.add(salesRequest);
}

/// Has variant 20, once [gate] is completed.
class _Available implements GetAvailableProductsPaginatedUseCase {
  final gate = Completer<void>();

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
    await gate.future;
    return PaginationModel(
      data: const [
        ProductEntity(
          id: 2,
          name: 'Belt',
          description: null,
          salePrice: 200,
          variants: [ProductVariantEntity(id: 20, attribute: '', stock: 3)],
        ),
      ],
    );
  }
}

const _sale = SaleDetailsEntity(
  id: 77,
  clientPhone: '',
  staffId: 3,
  staffName: 'Ravi',
  address: '',
  invoiceId: 'S-1',
  description: '',
  saleDate: '05-03-2026',
  totalAmount: 500,
  discountAmount: 0,
  paidAmount: 500,
  productTotal: 500,
  balanceDueAmount: 0,
  createdAt: '',
  products: [
    ProductSaleInfoEntity(
      id: 10,
      productId: 1,
      variantId: 10,
      name: 'Shirt',
      quantity: 1,
      fabricLength: 0,
      price: 500,
      subtotal: 500,
    ),
  ],
  payments: [],
);

void main() {
  tearDown(getIt.reset);

  /// The edit screen of [_sale].
  Future<void> open(
    WidgetTester tester, {
    required _Available available,
    required _UpdateSale update,
  }) async {
    tester.view.physicalSize = const Size(1600, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    getIt
      ..registerSingleton<GetStaffsUseCase>(_Staffs())
      ..registerSingleton<GetClientsUseCase>(_Clients())
      ..registerSingleton<GetClientDetailsUseCase>(_ClientDetails())
      ..registerSingleton<CreateSaleUseCase>(_CreateSale())
      ..registerSingleton<UpdateSaleUseCase>(update)
      ..registerSingleton(SaleChanges())
      ..registerSingleton<FindVariantIdByExternalCodeUseCase>(_FindVariant())
      ..registerSingleton<SearchAndFilterProductsUseCase>(_Search())
      ..registerSingleton<GetAvailableProductsPaginatedUseCase>(available);
    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider<UserCubit>(create: (_) => _User()),
          BlocProvider<AccountsCubit>(create: (_) => _Accounts()),
          BlocProvider(create: (_) => DetailsDrawerCubit()),
        ],
        child: MaterialApp(
          navigatorKey: navigatorKey,
          // The test font is wider than the app's, too wide for the details.
          builder: (context, child) => MediaQuery.withClampedTextScaling(
            maxScaleFactor: 0.8,
            minScaleFactor: 0.8,
            child: child!,
          ),
          home: const SaveOrderScreen(editSale: _sale),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('Confirm waits for a product still being looked up', (
    tester,
  ) async {
    final available = _Available();
    final update = _UpdateSale();
    await open(tester, available: available, update: update);

    final form = tester.widget<SaveSalesForm>(find.byType(SaveSalesForm));
    final scan = tester
        .element(find.byType(OrderProductsPanel))
        .read<OrderProductScanCubit>();
    final adding = scan.addByCode('S1-P2-V20');
    form.onConfirm();
    await tester.pump();
    expect(find.textContaining('Still finding a scanned'), findsOneWidget);
    expect(update.requests, isEmpty);

    available.gate.complete();
    expect(await adding, 'Belt added');
    await tester.pump(const Duration(seconds: 5));
    expect(form.form.cart.products, hasLength(2));
    form.onConfirm();
    await tester.pump();
    expect(find.textContaining('Still finding a scanned'), findsNothing);
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('the same failure again is told again', (tester) async {
    await open(tester, available: _Available(), update: _UpdateSale());
    final scan = tester
        .element(find.byType(OrderProductsPanel))
        .read<OrderProductScanCubit>();
    final popup = find.descendant(
      of: find.byType(Overlay),
      matching: find.textContaining('"A.1"'),
    );
    for (var i = 0; i < 2; i++) {
      await scan.addByCode('A.1');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(popup, findsNWidgets(2), reason: 'banner and popup, time $i');
      await tester.pump(const Duration(seconds: 6));
      await tester.pumpAndSettle();
      expect(popup, findsOneWidget, reason: 'only the banner is left');
    }
  });
}
