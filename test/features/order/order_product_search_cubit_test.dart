import 'package:bookie_buddy_shared/core/core/common/models/pagination_model/pagination_model.dart';
import 'package:bookie_buddy_shared/core/features/service/domain/entities/service_entity/service_entity.dart';
import 'package:bookie_buddy_web/core/common/entities/clock_time_entity/clock_time_entity.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/cubit/order_product_search_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_product_filter.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_type.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_entity/product_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/usecases/get_available_products_paginated_usecase.dart';
import 'package:bookie_buddy_web/features/product/domain/usecases/search_and_filter_products_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Records the arguments of each search.
class _FakeSearch implements SearchAndFilterProductsUseCase {
  final calls = <Map<String, Object?>>[];
  final pages = <int>[];

  /// The link each call answers with.
  String? nextPageUrl;

  @override
  Future<PaginationModel<ProductEntity>> call({
    int? serviceId,
    required String? query,
    required String? type,
    required int? startPrice,
    required int? endPrice,
    int page = 1,
    bool includeInStockOnly = true,
  }) async {
    pages.add(page);
    calls.add({
      'serviceId': serviceId,
      'query': query,
      'type': type,
      'startPrice': startPrice,
      'endPrice': endPrice,
    });
    return PaginationModel(data: const [], nextPageUrl: nextPageUrl);
  }
}

/// Records the arguments of each availability search.
class _FakeAvailable implements GetAvailableProductsPaginatedUseCase {
  final calls = <Map<String, Object?>>[];

  /// Pages to answer with a "next page" link.
  int morePages = 0;

  /// Fails the next call.
  bool failNext = false;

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
    calls.add({
      'serviceId': serviceId,
      'nextPageUrl': nextPageUrl,
      'pickupDate': pickupDate,
      'returnDate': returnDate,
      'pickupTime': pickupTime,
      'returnTime': returnTime,
      'query': query,
      'bookingId': bookingId,
      'variantIds': variantIds,
    });
    if (failNext) {
      failNext = false;
      throw 'offline';
    }
    final hasMore = calls.length <= morePages;
    return PaginationModel(
      data: const [],
      nextPageUrl: hasMore ? 'page-${calls.length + 1}' : null,
    );
  }
}

const _dress = ServiceEntity(
  id: 7,
  name: 'Dresses',
  description: '',
  mainServiceName: 'dress',
);

void main() {
  group('OrderProductSearchCubit filter', () {
    late _FakeSearch search;
    late OrderProductSearchCubit cubit;

    setUp(() {
      search = _FakeSearch();
      cubit = OrderProductSearchCubit(
        type: OrderType.sales,
        searchProducts: search,
        availableProducts: _FakeAvailable(),
      );
    });
    tearDown(() => cubit.close());

    test('without a filter: name search, no service or price', () async {
      await cubit.search('red');
      expect(search.calls.single, {
        'serviceId': null,
        'query': 'red',
        'type': 'name',
        'startPrice': null,
        'endPrice': null,
      });
    });

    test('applying a filter searches again with it', () async {
      await cubit.search('m');
      await cubit.applyFilter(
        const OrderProductFilter(
          service: _dress,
          searchTypeIndex: 3,
          priceRange: RangeValues(100, 900),
        ),
      );
      expect(search.calls.last, {
        'serviceId': 7,
        'query': 'm',
        'type': 'size',
        'startPrice': 100,
        'endPrice': 900,
      });
    });

    test('the next page number comes from the link', () async {
      search.nextPageUrl = 'https://api.test/x/?page=2';
      await cubit.search('');
      search.nextPageUrl = null;
      await cubit.loadMore();
      await cubit.loadMore();
      expect(search.pages, [1, 2]);
    });
  });

  group('OrderProductFilter', () {
    test('labels without a service match the old screen', () {
      expect(const OrderProductFilter().searchTypes, [
        'Name',
        'Category',
        'Model',
        'Color',
      ]);
    });

    test('a dress service searches size in the last slot', () {
      const filter = OrderProductFilter(service: _dress, searchTypeIndex: 3);
      expect(filter.searchTypes.last, 'Size');
      expect(filter.apiSearchType, 'size');
    });
  });

  group('OrderProductSearchCubit booking availability', () {
    late _FakeSearch search;
    late _FakeAvailable available;
    late OrderProductSearchCubit cubit;
    final window = (
      pickupDate: DateTime(2026, 3, 5),
      pickupTime: const ClockTimeEntity(hour: 10, minute: 30),
      returnDate: DateTime(2026, 3, 7),
      returnTime: null,
    );

    setUp(() {
      search = _FakeSearch();
      available = _FakeAvailable();
      cubit = OrderProductSearchCubit(
        type: OrderType.booking,
        bookingId: 40,
        searchProducts: search,
        availableProducts: available,
      );
    });
    tearDown(() => cubit.close());

    test('searches the products free for the booking dates', () async {
      cubit.setWindow(window);
      await cubit.search('saree');
      expect(search.calls, isEmpty);
      expect(available.calls.single, {
        'serviceId': null,
        'nextPageUrl': null,
        'pickupDate': '05-03-2026',
        'returnDate': '07-03-2026',
        'pickupTime': const TimeOfDay(hour: 10, minute: 30),
        'returnTime': null,
        'query': 'saree',
        'bookingId': 40,
        'variantIds': null,
      });
    });

    test('new dates drop the results without a call; the next search '
        'uses them', () async {
      cubit.setWindow(window);
      await cubit.search('');
      expect(available.calls, hasLength(1));
      cubit.setWindow((
        pickupDate: DateTime(2026, 3, 6),
        pickupTime: null,
        returnDate: DateTime(2026, 3, 8),
        returnTime: null,
      ));
      expect(cubit.state.hasSearched, isFalse);
      expect(available.calls, hasLength(1), reason: 'no call for new dates');

      await cubit.search('');
      expect(available.calls.last['pickupDate'], '06-03-2026');
    });

    test('a search still loading for old dates is dropped', () async {
      cubit.setWindow(window);
      final loading = cubit.search('');
      cubit.setWindow((
        pickupDate: DateTime(2026, 3, 6),
        pickupTime: null,
        returnDate: DateTime(2026, 3, 8),
        returnTime: null,
      ));
      await loading;
      expect(cubit.state.hasSearched, isFalse);
    });

    List<Object?> links() => [
      for (final c in available.calls) c['nextPageUrl'],
    ];

    test('each page follows the last link, until there is none', () async {
      available.morePages = 2;
      cubit.setWindow(window);
      await cubit.search('');
      await cubit.loadMore();
      await cubit.loadMore();
      await cubit.loadMore();
      expect(links(), [null, 'page-2', 'page-3']);
    });

    test('loads one page at a time', () async {
      available.morePages = 5;
      cubit.setWindow(window);
      await cubit.search('');
      await Future.wait([cubit.loadMore(), cubit.loadMore()]);
      expect(links(), [null, 'page-2']);
    });

    test('a failed page is asked for again', () async {
      available.morePages = 5;
      cubit.setWindow(window);
      await cubit.search('');
      available.failNext = true;
      await cubit.loadMore();
      await cubit.loadMore();
      expect(links(), [null, 'page-2', 'page-2']);
    });

    test('a new filter starts over and drops a page still loading', () async {
      available.morePages = 5;
      cubit.setWindow(window);
      await cubit.search('');
      final stalePage = cubit.loadMore();
      final filtered = cubit.applyFilter(
        const OrderProductFilter(service: _dress),
      );
      await Future.wait([stalePage, filtered]);
      await cubit.loadMore();
      // The third call answered the new filter with a link to page 4.
      expect(links(), [null, 'page-2', null, 'page-4']);
    });

    test('checks the cart lines for the dates, whatever is searched', () async {
      cubit.setWindow(window);
      await cubit.applyFilter(const OrderProductFilter(service: _dress));
      await cubit.search('saree');
      available.calls.clear();
      available.morePages = 1;

      await cubit.availabilityOf([11, 12]);
      expect(available.calls, hasLength(2), reason: 'every page is read');
      final first = available.calls.first;
      expect(first['variantIds'], [11, 12]);
      expect(first['bookingId'], 40);
      expect(first['query'], isNull);
      expect(first['serviceId'], isNull);
      expect(available.calls.last['nextPageUrl'], 'page-2');
    });
  });
}
