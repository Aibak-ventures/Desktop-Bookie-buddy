import 'dart:developer';

import 'package:bookie_buddy_shared/core/core/common/models/pagination_model/pagination_model.dart';
import 'package:bookie_buddy_web/core/di/app_dependencies.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_product_filter.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_type.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_entity/product_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/usecases/search_and_filter_products_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_product_search_cubit.freezed.dart';

@freezed
sealed class OrderProductSearchState with _$OrderProductSearchState {
  const OrderProductSearchState._();

  const factory OrderProductSearchState.idle() = _Idle;
  const factory OrderProductSearchState.loading() = _Loading;
  const factory OrderProductSearchState.loaded({
    required List<ProductEntity> products,
    required bool hasMore,
  }) = _Loaded;
  const factory OrderProductSearchState.error(String message) = _Error;

  bool get isLoading => this is _Loading;

  /// Whether a search has run (results, loading or an error).
  bool get hasSearched => this is! _Idle;

  List<ProductEntity> get products => switch (this) {
    _Loaded(:final products) => products,
    _ => const [],
  };
}

/// Product search for the order forms' search box, narrowed by [filter].
///
/// Sales search the catalogue (in-stock only). Booking's date-aware
/// availability search is added with the booking form.
class OrderProductSearchCubit extends Cubit<OrderProductSearchState> {
  OrderProductSearchCubit({
    required this.type,
    SearchAndFilterProductsUseCase? searchProducts,
  }) : _searchProducts = searchProducts ?? getIt(),
       super(const OrderProductSearchState.idle());

  final OrderType type;
  final SearchAndFilterProductsUseCase _searchProducts;

  String _query = '';

  /// The current filter; applied to every search and page.
  OrderProductFilter get filter => _filter;
  OrderProductFilter _filter = const OrderProductFilter();
  int _page = 1;
  bool _isLoadingMore = false;

  /// First page for [query] (empty = everything).
  Future<void> search(String query) async {
    _query = query.trim();
    _page = 1;
    emit(const OrderProductSearchState.loading());
    try {
      final result = await _fetch(page: 1);
      // A newer search may have started while this one was loading.
      if (query.trim() != _query) return;
      emit(
        OrderProductSearchState.loaded(
          products: result.data,
          hasMore: result.nextPageUrl != null,
        ),
      );
    } catch (e, stack) {
      log('Product search failed: $e', stackTrace: stack);
      emit(OrderProductSearchState.error(e.toString()));
    }
  }

  /// Replaces the filter and searches again with the current query.
  Future<void> applyFilter(OrderProductFilter filter) {
    _filter = filter;
    return search(_query);
  }

  /// Appends the next page, if there is one.
  Future<void> loadMore() async {
    final current = state;
    if (current is! _Loaded || !current.hasMore || _isLoadingMore) return;
    _isLoadingMore = true;
    try {
      final query = _query;
      final result = await _fetch(page: _page + 1);
      if (query != _query) return;
      _page++;
      emit(
        current.copyWith(
          products: [...current.products, ...result.data],
          hasMore: result.nextPageUrl != null,
        ),
      );
    } catch (e, stack) {
      log('Loading more products failed: $e', stackTrace: stack);
    } finally {
      _isLoadingMore = false;
    }
  }

  Future<PaginationModel<ProductEntity>> _fetch({required int page}) =>
      _searchProducts(
        serviceId: _filter.service?.id,
        query: _query.isEmpty ? null : _query,
        type: _query.isEmpty ? null : _filter.apiSearchType,
        startPrice: _filter.priceRange?.start.round(),
        endPrice: _filter.priceRange?.end.round(),
        page: page,
        // Only what's in stock can be sold.
        includeInStockOnly: type == OrderType.sales,
      );
}
