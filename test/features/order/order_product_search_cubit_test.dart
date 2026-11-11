import 'package:bookie_buddy_shared/core/core/common/models/pagination_model/pagination_model.dart';
import 'package:bookie_buddy_shared/core/features/service/domain/entities/service_entity/service_entity.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/cubit/order_product_search_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_product_filter.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_type.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_entity/product_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/usecases/search_and_filter_products_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Records the arguments of each search.
class _FakeSearch implements SearchAndFilterProductsUseCase {
  final calls = <Map<String, Object?>>[];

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
    calls.add({
      'serviceId': serviceId,
      'query': query,
      'type': type,
      'startPrice': startPrice,
      'endPrice': endPrice,
    });
    return PaginationModel(data: const []);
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
}
