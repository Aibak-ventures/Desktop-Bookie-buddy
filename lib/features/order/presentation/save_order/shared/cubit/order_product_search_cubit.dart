import 'dart:developer';

import 'package:bookie_buddy_shared/core/core/common/models/pagination_model/pagination_model.dart';
import 'package:bookie_buddy_shared/core/core/common/utils/date_time_extensions.dart';
import 'package:bookie_buddy_web/core/di/app_dependencies.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_availability_window.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_product_filter.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_type.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_entity/product_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/usecases/get_available_products_paginated_usecase.dart';
import 'package:bookie_buddy_web/features/product/domain/usecases/search_and_filter_products_usecase.dart';
import 'package:bookie_buddy_web/utils/extensions/clock_time_extensions.dart';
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
/// - Sales search the catalogue (in-stock only).
/// - Booking searches what is free for its dates ([setWindow]), with each
///   variant's stock for those dates. On edit, [bookingId] keeps the
///   booking's own products from counting against it.
/// - Old booking searches the whole catalogue.
class OrderProductSearchCubit extends Cubit<OrderProductSearchState> {
  OrderProductSearchCubit({
    required this.type,
    this.bookingId,
    SearchAndFilterProductsUseCase? searchProducts,
    GetAvailableProductsPaginatedUseCase? availableProducts,
  }) : _searchProducts = searchProducts ?? getIt(),
       _availableProducts = availableProducts ?? getIt(),
       super(const OrderProductSearchState.idle());

  final OrderType type;

  /// The booking being edited, if any.
  final int? bookingId;
  final SearchAndFilterProductsUseCase _searchProducts;
  final GetAvailableProductsPaginatedUseCase _availableProducts;

  /// The booking's dates; `null` until set (and always for other types).
  OrderAvailabilityWindow? get window => _window;
  OrderAvailabilityWindow? _window;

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
    final window = _window;
    emit(const OrderProductSearchState.loading());
    try {
      final result = await _fetch(page: 1);
      // A newer search, or new dates, may have come while this one loaded.
      if (query.trim() != _query || window != _window) return;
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

  /// Sets the booking's dates. Results for the old dates are dropped, not
  /// searched again: the next time the search opens it finds none and
  /// searches for these dates — so changing dates costs no call by itself.
  void setWindow(OrderAvailabilityWindow window) {
    if (window == _window) return;
    _window = window;
    if (state.hasSearched) emit(const OrderProductSearchState.idle());
  }

  /// The [variantIds]' products with their stock for the booking's dates
  /// (e.g. to re-check the cart after the dates changed).
  ///
  /// Asks for just those variants — without the search or filter, which
  /// would leave cart lines out of the answer (and a missing line reads as
  /// unavailable) — and reads every page.
  Future<List<ProductEntity>> availabilityOf(List<int> variantIds) async {
    final window = _window;
    if (window == null || variantIds.isEmpty) return const [];
    final products = <ProductEntity>[];
    String? nextPageUrl;
    var page = 1;
    do {
      final result = await _availableProducts(
        page: page++,
        nextPageUrl: nextPageUrl,
        pickupDate: window.pickupDate.format(),
        returnDate: window.returnDate.format(),
        pickupTime: window.pickupTime?.timeOfDay,
        returnTime: window.returnTime?.timeOfDay,
        bookingId: bookingId,
        variantIds: variantIds,
      );
      products.addAll(result.data);
      nextPageUrl = result.nextPageUrl;
    } while (nextPageUrl != null);
    return products;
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

  Future<PaginationModel<ProductEntity>> _fetch({required int page}) {
    final window = _window;
    if (type == OrderType.booking && window != null) {
      return _available(window, page: page);
    }
    return _searchProducts(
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

  Future<PaginationModel<ProductEntity>> _available(
    OrderAvailabilityWindow window, {
    required int page,
  }) => _availableProducts(
    serviceId: _filter.service?.id,
    page: page,
    pickupDate: window.pickupDate.format(),
    returnDate: window.returnDate.format(),
    pickupTime: window.pickupTime?.timeOfDay,
    returnTime: window.returnTime?.timeOfDay,
    nextPageUrl: null,
    query: _query.isEmpty ? null : _query,
    type: _query.isEmpty ? null : _filter.apiSearchType,
    startPrice: _filter.priceRange?.start.round(),
    endPrice: _filter.priceRange?.end.round(),
    bookingId: bookingId,
  );
}
