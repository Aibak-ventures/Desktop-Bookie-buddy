import 'dart:async';

import 'package:bookie_buddy_shared/core/core/common/models/pagination_model/pagination_model.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/booking_status_enums.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/payment_method_enums.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_details_entity/booking_details_entity.dart';
import 'package:bookie_buddy_web/core/common/changes/paging_position.dart';
import 'package:bookie_buddy_web/core/constants/enums/booking_list_filter_enum.dart';
import 'package:bookie_buddy_web/features/booking/domain/booking_changes.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_entity/booking_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/desktop_booking_item_entity/desktop_booking_item_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/status_counts_entity/status_counts_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/load_desktop_bookings_pagination_usecase.dart';
import 'package:bookie_buddy_web/features/booking/presentation/all_booking/bloc/all_booking_bloc/all_booking_bloc.dart';
import 'package:bookie_buddy_web/features/dashboard/domain/entities/desktop_dashboard_carousel_entity/desktop_dashboard_carousel_entity.dart';
import 'package:bookie_buddy_web/features/dashboard/domain/entities/desktop_dashboard_entity/desktop_dashboard_entity.dart';
import 'package:bookie_buddy_web/features/dashboard/domain/usecases/get_dashboard_desktop_data_usecase.dart';
import 'package:bookie_buddy_web/features/dashboard/presentation/bloc/dashboard_bloc/dashboard_bloc.dart';
import 'package:bookie_buddy_web/features/global_search/domain/entities/global_search_entity/global_search_entity.dart';
import 'package:bookie_buddy_web/features/global_search/domain/usecases/get_global_search_usecase.dart';
import 'package:bookie_buddy_web/features/global_search/presentation/bloc/global_search_bloc/global_search_bloc.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_entity/product_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_monthly_data_entity/product_monthly_data_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/usecases/add_product_variants_usecase.dart';
import 'package:bookie_buddy_web/features/product/domain/usecases/delete_product_usecase.dart';
import 'package:bookie_buddy_web/features/product/domain/usecases/get_product_bookings_usecase.dart';
import 'package:bookie_buddy_web/features/product/domain/usecases/get_product_growth_data_usecase.dart';
import 'package:bookie_buddy_web/features/product/domain/usecases/get_product_info_usecase.dart';
import 'package:bookie_buddy_web/features/product/domain/usecases/update_variant_usecase.dart';
import 'package:bookie_buddy_web/features/product/presentation/product_details/bloc/product_details_cubit/product_details_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

class _Details extends Fake implements BookingDetailsEntity {
  _Details(this.id);
  @override
  final int id;
  @override
  BookingStatus get bookingStatus => BookingStatus.upcoming;
  @override
  DeliveryStatus get deliveryStatus => DeliveryStatus.returned;
  @override
  PaymentStatus get paymentStatus => PaymentStatus.completed;
  @override
  String get returnDate => '01-01-2026';
  @override
  int get paidAmount => 100;
  @override
  int get balanceAmount => 0;
}

DesktopBookingItemEntity _row(int id) => DesktopBookingItemEntity(
  id: id,
  shopBookingId: '$id',
  client: 'c',
  pickupDate: '01-01-2026',
  returnDate: '01-01-2026',
  paymentStatus: false,
  deliveryStatus: DeliveryStatus.booked,
  createdAt: '01-01-2026',
  bookedItems: '',
  advanceAmount: 0,
  remainingAmount: 100,
  totalAmount: 100,
);

BookingEntity _bookingRow(int id) => BookingEntity(
  id: id,
  clientName: 'c',
  bookingStatus: BookingStatus.upcoming,
  deliveryStatus: DeliveryStatus.booked,
  paymentStatus: PaymentStatus.pending,
);

/// The backend's bookings, two to a page.
class _Server {
  List<int> ids = [1, 2, 3, 4, 5];
  final pages = <int>[];
  bool isOffline = false;

  /// Holds back the responses of calls made while it is set.
  Completer<void>? gate;

  ({List<int> ids, int? next}) page(int page) {
    pages.add(page);
    if (isOffline) throw 'offline';
    return (
      ids: ids.skip((page - 1) * 2).take(2).toList(),
      next: ids.length > page * 2 ? page + 1 : null,
    );
  }

  String? url(int? page) =>
      page == null ? null : 'https://x/list?a=b&page=$page';
}

class _LoadOrders extends Fake implements LoadDesktopBookingsPaginationUseCase {
  _LoadOrders(this.server);
  final _Server server;

  /// The filters of each call.
  final queries = <Object>[];

  @override
  Future<
    ({
      PaginationModel<DesktopBookingItemEntity> pagination,
      StatusCountsEntity? statusCounts,
    })
  >
  call({
    required BookingListFilter status,
    String? startDate,
    String? endDate,
    String? searchQuery,
    PurchaseMode? purchaseMode,
    int page = 1,
  }) async {
    queries.add((status, startDate, endDate, searchQuery, purchaseMode));
    final p = server.page(page);
    await server.gate?.future;
    return (
      pagination: PaginationModel(
        data: p.ids.map(_row).toList(),
        nextPageUrl: server.url(p.next),
      ),
      statusCounts: null,
    );
  }
}

class _Search extends Fake implements GetGlobalSearchUseCase {
  _Search(this.server);
  final _Server server;

  @override
  Future<PaginationModel<GlobalSearchEntity>> call({
    int page = 1,
    String? searchQuery,
    String? startDate,
    String? endDate,
  }) async {
    final p = server.page(page);
    return PaginationModel(
      data: [for (final id in p.ids) GlobalSearchEntity(booking: _row(id))],
      nextPageUrl: server.url(p.next),
    );
  }
}

class _LoadDashboard extends Fake implements GetDashboardDesktopDataUseCase {
  _LoadDashboard(this.server);
  final _Server server;

  @override
  Future<DesktopDashboardEntity> call({
    DashboardNextPageEntity? nextPage,
  }) async {
    final p = server.page(nextPage?.upcomingPage ?? 1);
    return DesktopDashboardEntity(
      upcoming: [for (final id in p.ids) _bookingRow(id)],
      ongoingBookings: const [],
      carouselData: DesktopDashboardCarouselEntity.empty(),
      nextPage: p.next == null
          ? null
          : DashboardNextPageEntity(
              upcomingPage: p.next!,
              ongoingPage: 1,
              hasMoreUpcoming: true,
              hasMoreOngoing: false,
            ),
    );
  }
}

class _Product extends Fake implements ProductEntity {}

class _ProductInfo extends Fake implements GetProductInfoUseCase {
  @override
  Future<ProductEntity> call(int productId) async => _Product();
}

class _ProductGrowth extends Fake implements GetProductGrowthDataUseCase {
  @override
  Future<List<ProductMonthlyDataEntity>> call(int productId) async => [];
}

class _ProductBookings extends Fake implements GetProductBookingsUseCase {
  _ProductBookings(this.server);
  final _Server server;

  @override
  Future<PaginationModel<BookingEntity>> call({
    required int productId,
    int page = 1,
    BookingStatus? status,
  }) async {
    final p = server.page(page);
    await server.gate?.future;
    return PaginationModel(
      data: p.ids.map(_bookingRow).toList(),
      nextPageUrl: server.url(p.next),
    );
  }
}

class _AddVariants extends Fake implements AddProductVariantsUseCase {}

class _UpdateVariant extends Fake implements UpdateVariantUseCase {}

class _DeleteProduct extends Fake implements DeleteProductUseCase {}

void main() {
  late _Server server;
  late BookingChanges changes;

  setUp(() {
    server = _Server();
    changes = BookingChanges();
  });

  Future<void> change(BookingChange change) {
    changes.notify(change);
    return pumpEventQueue();
  }

  group('orders', () {
    late AllBookingBloc bloc;
    late _LoadOrders loadOrders;
    setUp(() {
      loadOrders = _LoadOrders(server);
      bloc = AllBookingBloc(
        loadDesktopBookings: loadOrders,
        bookingChanges: changes,
      );
    });
    tearDown(() => bloc.close());

    List<DesktopBookingItemEntity>? rows() =>
        bloc.state.mapOrNull(loaded: (s) => s.bookings);
    List<int>? ids() => rows()?.map((row) => row.id).toList();
    Future<void> load([BookingListFilter status = BookingListFilter.upcoming]) {
      bloc.add(AllBookingEvent.loadBookings(status: status));
      return pumpEventQueue();
    }

    Future<void> nextPage() {
      bloc.add(const AllBookingEvent.loadNextPageBookings());
      return pumpEventQueue();
    }

    test('an unopened list makes no call', () async {
      await change(const BookingChange.listsOutdated());
      expect(server.pages, isEmpty);
    });

    test('next pages keep the filters', () async {
      bloc.add(
        const AllBookingEvent.loadBookings(
          status: BookingListFilter.completed,
          startDate: '01-01-2026',
          endDate: '31-01-2026',
          searchQuery: 'abc',
          purchaseMode: PurchaseMode.normal,
        ),
      );
      await pumpEventQueue();
      await nextPage();
      expect(server.pages, [1, 2]);
      expect(loadOrders.queries.last, loadOrders.queries.first);
    });

    test('a change updates its row in place without a call', () async {
      await load();
      await nextPage();
      await change(BookingChange.updated(_Details(3)));
      expect(server.pages, [1, 2]);
      expect(ids(), [1, 2, 3, 4]);
      expect(rows()![2].deliveryStatus, DeliveryStatus.returned);
      expect(rows()![2].remainingAmount, 0);
      expect(rows()![1], _row(2));
    });

    test('the page after a delete skips no booking', () async {
      await load();
      server.ids.remove(1);
      await change(const BookingChange.deleted(1));
      expect(ids(), [2]);
      await nextPage();
      expect(ids(), [2, 3, 4, 5]);
    });

    test('completing removes the row, except under All', () async {
      await load();
      await change(const BookingChange.statusChanged(1));
      expect(ids(), [2]);
      await load(BookingListFilter.all);
      await change(const BookingChange.statusChanged(1));
      expect(ids(), [1, 2]);
    });

    test('coming back reloads only after a change', () async {
      await load();
      bloc.reloadIfOutdated();
      await pumpEventQueue();
      expect(server.pages, [1]);
      await change(BookingChange.updated(_Details(1)));
      bloc.reloadIfOutdated();
      await pumpEventQueue();
      expect(server.pages, [1, 1]);
    });

    test('a page still loading when the tab changes is dropped', () async {
      await load();
      final gate = server.gate = Completer();
      await nextPage();
      server
        ..gate = null
        ..ids = [7, 8];
      await load(BookingListFilter.completed);
      gate.complete();
      await pumpEventQueue();
      expect(ids(), [7, 8]);
    });

    test('a failed next page keeps the rows, and scrolling retries', () async {
      await load();
      server.ids.remove(1);
      await change(const BookingChange.deleted(1));
      server.isOffline = true;
      await nextPage();
      expect(ids(), [2]);
      server.isOffline = false;
      // Next pages are throttled.
      await Future<void>.delayed(const Duration(milliseconds: 550));
      await nextPage();
      expect(ids(), [2, 3, 4, 5]);
    });

    test('a failed next page is recognised, a loaded one is not', () async {
      await load();
      Future<bool> failsNextPage() async {
        final paging = bloc.stream.map((s) => s.paging).take(2).toList();
        await nextPage();
        final [before, after] = await paging;
        return before.hasFailedIn(after);
      }

      server.isOffline = true;
      expect(await failsNextPage(), isTrue);
      server.isOffline = false;
      // Next pages are throttled.
      await Future<void>.delayed(const Duration(milliseconds: 550));
      expect(await failsNextPage(), isFalse);
    });

    test('a failed reload does not bring back a deleted row', () async {
      await load();
      server
        ..gate = Completer()
        ..ids.remove(1);
      await change(const BookingChange.listsOutdated());
      await change(const BookingChange.deleted(1));
      server.gate!.completeError('offline');
      await pumpEventQueue();
      expect(ids(), [2]);
      server.gate = null;
      await nextPage();
      expect(ids(), [2, 3, 4, 5]);
    });

    test('a failed reload keeps the rows', () async {
      await load();
      server.isOffline = true;
      await change(const BookingChange.listsOutdated());
      expect(server.pages, [1, 1]);
      expect(ids(), [1, 2]);
    });
  });

  test('dashboard updates in place, and pages on without a gap', () async {
    final bloc = DashboardBloc(
      getDashboardDesktopDataUseCase: _LoadDashboard(server),
      bookingChanges: changes,
    )..add(const DashboardEvent.loadDashboardData());
    addTearDown(bloc.close);
    await pumpEventQueue();
    List<BookingEntity>? rows() =>
        bloc.state.mapOrNull(loaded: (s) => s.upcomingGrouped['upcoming']);

    await change(BookingChange.updated(_Details(2)));
    expect(rows()!.last.deliveryStatus, DeliveryStatus.returned);
    server.ids.remove(1);
    await change(const BookingChange.statusChanged(1));
    expect(server.pages, [1]);
    bloc.add(const DashboardEvent.loadDashboardNextPageData());
    await pumpEventQueue();
    expect(rows()!.map((row) => row.id), [2, 3, 4, 5]);

    server.isOffline = true;
    await change(const BookingChange.listsOutdated());
    expect(rows(), hasLength(4));
  });

  test('dashboard keeps its rows when the next page fails', () async {
    final bloc = DashboardBloc(
      getDashboardDesktopDataUseCase: _LoadDashboard(server),
      bookingChanges: changes,
    )..add(const DashboardEvent.loadDashboardData());
    addTearDown(bloc.close);
    await pumpEventQueue();
    server.isOffline = true;
    bloc.add(const DashboardEvent.loadDashboardNextPageData());
    await pumpEventQueue();
    final loaded = bloc.state.mapOrNull(loaded: (s) => s)!;
    expect(loaded.upcomingGrouped['upcoming'], hasLength(2));
    expect(loaded.isPaginating, isFalse);
  });

  test('search updates in place, and pages on without a gap', () async {
    final bloc = GlobalSearchBloc(
      getGlobalSearchUseCase: _Search(server),
      bookingChanges: changes,
    )..add(const GlobalSearchEvent.search('c'));
    addTearDown(bloc.close);
    await pumpEventQueue();
    List<DesktopBookingItemEntity?>? rows() => bloc.state.mapOrNull(
      loaded: (s) => [for (final row in s.searchData) row.booking],
    );

    await change(BookingChange.updated(_Details(2)));
    expect(rows()!.last!.paymentStatus, isTrue);
    server.ids.remove(1);
    await change(const BookingChange.deleted(1));
    expect(server.pages, [1]);
    bloc.add(const GlobalSearchEvent.loadNextSearchResults('c'));
    await pumpEventQueue();
    expect(rows()!.map((row) => row!.id), [2, 3, 4, 5]);

    bloc.add(const GlobalSearchEvent.reset());
    await pumpEventQueue();
    final calls = server.pages.length;
    await change(const BookingChange.listsOutdated());
    expect(server.pages, hasLength(calls));
  });

  test('product details updates in place, and reloads when outdated', () async {
    final cubit = ProductDetailsCubit(
      getProductInfo: _ProductInfo(),
      getProductBookings: _ProductBookings(server),
      getProductGrowthData: _ProductGrowth(),
      addProductVariants: _AddVariants(),
      updateVariant: _UpdateVariant(),
      deleteProduct: _DeleteProduct(),
      bookingChanges: changes,
    );
    addTearDown(cubit.close);
    List<BookingEntity>? rows() =>
        cubit.state.mapOrNull(loaded: (s) => s.bookings);

    await change(const BookingChange.listsOutdated());
    expect(server.pages, isEmpty);

    await cubit.loadProductDetails(1, bookingStatus: BookingStatus.upcoming);
    await change(BookingChange.updated(_Details(2)));
    expect(rows()!.last.deliveryStatus, DeliveryStatus.returned);
    await change(const BookingChange.statusChanged(1));
    expect(rows()!.map((row) => row.id), [2]);
    expect(server.pages, [1]);

    await change(const BookingChange.listsOutdated());
    expect(rows(), hasLength(2));
    expect(server.pages, [1, 1]);

    server.isOffline = true;
    await cubit.loadMoreBookings();
    expect(rows(), hasLength(2));
    server
      ..isOffline = false
      ..ids.remove(1);
    await change(const BookingChange.deleted(1));
    await cubit.loadMoreBookings();
    expect(rows()!.map((row) => row.id), [2, 3, 4, 5]);

    // A page still loading when the tab changes is dropped.
    await cubit.loadProductDetails(1, bookingStatus: BookingStatus.upcoming);
    final gate = server.gate = Completer();
    final oldPage = cubit.loadMoreBookings();
    server
      ..gate = null
      ..ids = [7, 8];
    await cubit.reloadBookingsWithStatus(1, BookingStatus.completed);
    gate.complete();
    await oldPage;
    expect(rows()!.map((row) => row.id), [7, 8]);

    // The other tab's rows don't stay when its own can't be loaded.
    server.isOffline = true;
    await cubit.reloadBookingsWithStatus(1, BookingStatus.upcoming);
    expect(rows(), isNull);
  });
}
