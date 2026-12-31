import 'dart:developer';

import 'package:bookie_buddy_shared/core/core/common/models/pagination_model/pagination_model.dart';
import 'package:bookie_buddy_shared/core/core/common/utils/date_time_extensions.dart';
import 'package:bookie_buddy_web/core/di/app_dependencies.dart';
import 'package:bookie_buddy_web/features/booking/domain/rules/booking_date_rules.dart';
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

    /// The backend's link to the next page; `null` on the last one.
    required String? nextPageUrl,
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
  BookingAvailabilityWindow? get window => _window;
  BookingAvailabilityWindow? _window;

  String _query = '';

  /// The current filter; applied to every search and page.
  OrderProductFilter get filter => _filter;
  OrderProductFilter _filter = const OrderProductFilter();
  bool _isLoadingMore = false;

  /// First page for [query] (empty = everything).
  Future<void> search(String query) async {
    _query = query.trim();
    final (searched, filter, window) = (_query, _filter, _window);
    // A newer search, filter or dates may come while this one loads.
    bool isOutdated() =>
        isClosed ||
        searched != _query ||
        filter != _filter ||
        window != _window;
    emit(const OrderProductSearchState.loading());
    try {
      final result = await _fetch();
      if (isOutdated()) return;
      emit(
        OrderProductSearchState.loaded(
          products: result.data,
          nextPageUrl: result.nextPageUrl,
        ),
      );
    } catch (e, stack) {
      log('Product search failed: $e', stackTrace: stack);
      if (isOutdated()) return;
      emit(OrderProductSearchState.error(e.toString()));
    }
  }

  /// Sets the booking's dates. Results for the old dates are dropped, not
  /// searched again: the next time the search opens it finds none and
  /// searches for these dates — so changing dates costs no call by itself.
  void setWindow(BookingAvailabilityWindow window) {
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
    do {
      final result = await _available(
        window,
        nextPageUrl: nextPageUrl,
        variantIds: variantIds,
      );
      products.addAll(result.data);
      nextPageUrl = result.nextPageUrl;
    } while (nextPageUrl != null);
    return products;
  }

  /// The product of [variantId] with only that variant, or `null` when the
  /// shop has none (e.g. for a scanned code). A booking gets the stock for
  /// its dates, other types the plain stock.
  ///
  /// Other types have no dates, but this is still the one call that answers
  /// by variant with the price, service and stock, also when out of stock.
  Future<ProductEntity?> productOfVariant(int variantId) async {
    final window = _window;
    final today = DateTime.now();
    final result = await _available(
      window ??
          (
            pickupDate: today,
            pickupTime: null,
            returnDate: today,
            returnTime: null,
          ),
      variantIds: [variantId],
    );
    for (final product in result.data) {
      for (final variant in product.variants) {
        if (variant.id != variantId) continue;
        return product.copyWith(
          variants: [
            // Without dates, what's free today doesn't matter.
            window == null ? variant.copyWith(remainingStock: null) : variant,
          ],
        );
      }
    }
    return null;
  }

  /// Replaces the filter and searches again with the current query.
  Future<void> applyFilter(OrderProductFilter filter) {
    _filter = filter;
    return search(_query);
  }

  /// Appends the next page, if there is one. After a failure the next call
  /// asks for the same page again.
  Future<void> loadMore() async {
    final current = state;
    if (current is! _Loaded || current.nextPageUrl == null || _isLoadingMore) {
      return;
    }
    _isLoadingMore = true;
    try {
      final result = await _fetch(nextPageUrl: current.nextPageUrl);
      // The list started over meanwhile: this page belongs to the old one.
      if (isClosed || !identical(state, current)) return;
      emit(
        current.copyWith(
          products: [...current.products, ...result.data],
          nextPageUrl: result.nextPageUrl,
        ),
      );
    } catch (e, stack) {
      log('Loading more products failed: $e', stackTrace: stack);
    } finally {
      _isLoadingMore = false;
    }
  }

  /// The first page, or the one [nextPageUrl] links to.
  Future<PaginationModel<ProductEntity>> _fetch({String? nextPageUrl}) {
    final window = _window;
    final serviceId = _filter.service?.id;
    final query = _query.isEmpty ? null : _query;
    final searchType = query == null ? null : _filter.apiSearchType;
    final startPrice = _filter.priceRange?.start.round();
    final endPrice = _filter.priceRange?.end.round();

    if (type == OrderType.booking && window != null) {
      return _available(
        window,
        nextPageUrl: nextPageUrl,
        serviceId: serviceId,
        query: query,
        searchType: searchType,
        startPrice: startPrice,
        endPrice: endPrice,
      );
    }
    return _searchProducts(
      // The catalogue goes by page number (1 without a link).
      page: PaginationModel.getPageFromUrl(nextPageUrl),
      serviceId: serviceId,
      query: query,
      type: searchType,
      startPrice: startPrice,
      endPrice: endPrice,
      // Only what's in stock can be sold.
      includeInStockOnly: type == OrderType.sales,
    );
  }

  /// What's free in [window], without counting [bookingId]'s own products.
  Future<PaginationModel<ProductEntity>> _available(
    BookingAvailabilityWindow window, {
    String? nextPageUrl,
    List<int>? variantIds,
    int? serviceId,
    String? query,
    String? searchType,
    int? startPrice,
    int? endPrice,
  }) => _availableProducts(
    nextPageUrl: nextPageUrl,
    pickupDate: window.pickupDate.format(),
    returnDate: window.returnDate.format(),
    pickupTime: window.pickupTime?.timeOfDay,
    returnTime: window.returnTime?.timeOfDay,
    bookingId: bookingId,
    variantIds: variantIds,
    serviceId: serviceId,
    query: query,
    type: searchType,
    startPrice: startPrice,
    endPrice: endPrice,
  );
}
