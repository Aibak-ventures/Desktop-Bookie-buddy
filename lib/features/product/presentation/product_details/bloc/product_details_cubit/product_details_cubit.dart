import 'dart:developer';

import 'package:bookie_buddy_shared/core/core/common/models/pagination_model/pagination_model.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/booking_status_enums.dart';
import 'package:bookie_buddy_web/features/booking/domain/booking_changes.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_entity/booking_entity.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/bloc/booking_list_mixin.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_entity/product_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_monthly_data_entity/product_monthly_data_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/usecases/add_product_variants_usecase.dart';
import 'package:bookie_buddy_web/features/product/domain/usecases/delete_product_usecase.dart';
import 'package:bookie_buddy_web/features/product/domain/usecases/get_product_bookings_usecase.dart';
import 'package:bookie_buddy_web/features/product/domain/usecases/get_product_growth_data_usecase.dart';
import 'package:bookie_buddy_web/features/product/domain/usecases/get_product_info_usecase.dart';
import 'package:bookie_buddy_web/features/product/domain/usecases/update_variant_usecase.dart';
import 'package:bookie_buddy_web/utils/extensions/list_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_details_state.dart';
part 'product_details_cubit.freezed.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState>
    with BookingListMixin<ProductDetailsState> {
  final GetProductInfoUseCase _getProductInfo;
  final GetProductBookingsUseCase _getProductBookings;
  final GetProductGrowthDataUseCase _getProductGrowthData;
  final AddProductVariantsUseCase _addProductVariants;
  final UpdateVariantUseCase _updateVariant;
  final DeleteProductUseCase _deleteProduct;

  ProductDetailsCubit({
    required GetProductInfoUseCase getProductInfo,
    required GetProductBookingsUseCase getProductBookings,
    required GetProductGrowthDataUseCase getProductGrowthData,
    required AddProductVariantsUseCase addProductVariants,
    required UpdateVariantUseCase updateVariant,
    required DeleteProductUseCase deleteProduct,
    required BookingChanges bookingChanges,
  }) : _getProductInfo = getProductInfo,
       _getProductBookings = getProductBookings,
       _getProductGrowthData = getProductGrowthData,
       _addProductVariants = addProductVariants,
       _updateVariant = updateVariant,
       _deleteProduct = deleteProduct,
       super(const ProductDetailsState.initial()) {
    listenToBookingChanges(
      bookingChanges,
      (change) => applyBookingChange(change, emit),
    );
  }

  @override
  void reloadBookings() {
    final productId = _productId;
    if (productId == null) return;
    loadProductDetails(
      productId,
      bookingStatus: _bookingStatus,
      isRefresh: true,
    );
  }

  @override
  ProductDetailsState? stateAfter(BookingChange change) => state.mapOrNull(
    loaded: (s) => s.copyWith(bookings: s.bookings.afterBookingChange(change)),
  );

  /// What is on screen.
  int? _productId;
  BookingStatus? _bookingStatus;

  /// Counts the loads, so only the latest one reaches the screen.
  int _loadCount = 0;

  bool _isOutdated(int loadCount) => isClosed || loadCount != _loadCount;

  _Loaded? get _loaded => state.mapOrNull(loaded: (s) => s);

  /// Stops paging while the bookings reload: a page loaded meanwhile would not
  /// fit the new list.
  void _stopPaging() {
    final s = _loaded;
    if (s == null) return;
    emit(s.copyWith(nextPageUrl: null, isPaginatingBookings: false));
  }

  /// [isRefresh] reloads quietly: loaded data stays on screen meanwhile, and
  /// whatever fails to reload is kept as it was.
  Future<void> loadProductDetails(
    int productId, {
    BookingStatus? bookingStatus,
    bool isRefresh = false,
  }) async {
    _productId = productId;
    _bookingStatus = bookingStatus;
    final loadCount = ++_loadCount;
    final old = isRefresh ? _loaded : null;
    try {
      old == null ? emit(const ProductDetailsState.loading()) : _stopPaging();

      final results = await Future.wait([
        _getProductInfo(productId),
        _getProductBookings(
          productId: productId,
          page: 1,
          status: bookingStatus,
        ).then<dynamic>((v) => v).catchError((e) {
          log('Error loading bookings: $e');
          return null;
        }),
        _getProductGrowthData(productId)
            .then<dynamic>((v) => v)
            .catchError((e) {
              log('Error loading monthly summary: $e');
              return old?.monthlySummary ?? <ProductMonthlyDataEntity>[];
            }),
      ]);

      if (_isOutdated(loadCount)) return;

      final product = results[0] as ProductEntity;
      final bookingsData = results[1] as PaginationModel<BookingEntity>?;
      if (bookingsData != null) havePagesShifted = false;
      final monthlyData = results[2] as List<ProductMonthlyDataEntity>;

      emit(
        ProductDetailsState.loaded(
          product: product,
          bookings: bookingsData?.data ?? old?.bookings ?? [],
          monthlySummary: monthlyData,
          nextPageUrl: bookingsData == null
              ? old?.nextPageUrl
              : bookingsData.nextPageUrl,
        ),
      );
    } catch (e) {
      log('Error loading product details: $e');
      if (_isOutdated(loadCount)) return;
      emit(
        _loaded?.copyWith(nextPageUrl: old?.nextPageUrl) ??
            ProductDetailsState.error(message: 'An error occurred: $e'),
      );
    }
  }

  Future<void> reloadBookingsWithStatus(
    int productId,
    BookingStatus? status,
  ) async {
    _bookingStatus = status;
    final loadCount = ++_loadCount;
    _stopPaging();
    try {
      final result = await _getProductBookings(
        productId: productId,
        page: 1,
        status: status,
      );
      final latest = _loaded;
      if (latest == null || _isOutdated(loadCount)) return;
      havePagesShifted = false;
      emit(
        latest.copyWith(bookings: result.data, nextPageUrl: result.nextPageUrl),
      );
    } catch (e) {
      log('Error reloading bookings: $e');
      if (_isOutdated(loadCount)) return;
      // The rows on screen belong to the other status.
      emit(ProductDetailsState.error(message: 'An error occurred: $e'));
    }
  }

  /// Loads the next page of the bookings on screen.
  Future<void> loadMoreBookings() async {
    final productId = _productId;
    final s = _loaded;
    if (productId == null || s == null) return;
    if (s.isPaginatingBookings || s.nextPageUrl == null) return;

    final loadCount = _loadCount;
    final status = _bookingStatus;
    emit(s.copyWith(isPaginatingBookings: true));
    var pages = <PaginationModel<BookingEntity>>[];
    try {
      final nextPage = PaginationModel.getPageFromUrl(s.nextPageUrl);
      pages = await loadNextPage(
        (pagesBack) => _getProductBookings(
          productId: productId,
          page: nextPage - pagesBack,
          status: status,
        ),
      );
    } catch (e) {
      // Keep the rows; scrolling on tries again.
      log('Error loading more bookings: $e');
    }

    if (_isOutdated(loadCount)) return;
    final latest = _loaded;
    if (latest == null) return;
    emit(
      latest.copyWith(
        bookings: [
          ...latest.bookings,
          for (final page in pages) ...page.data,
        ].uniqueBy((row) => row.id),
        nextPageUrl: pages.isEmpty
            ? latest.nextPageUrl
            : pages.last.nextPageUrl,
        isPaginatingBookings: false,
      ),
    );
  }

  Future<void> addProductVariant({
    required int productId,
    required String attribute,
    required int stock,
  }) async {
    try {
      await _addProductVariants(
        productId: productId,
        attribute: attribute,
        stock: stock,
      );
      await loadProductDetails(productId, bookingStatus: _bookingStatus);
    } catch (e) {
      log('Error adding product variant: $e');
      rethrow;
    }
  }

  Future<void> updateProductVariant({
    required int productId,
    required int variantId,
    required String attribute,
    required int stock,
    String? externalQrCode,
  }) async {
    try {
      await _updateVariant(
        productId: productId,
        variantId: variantId,
        updatedAttribute: attribute,
        updatedStock: stock,
        externalQrCode: externalQrCode,
      );
      await loadProductDetails(productId, bookingStatus: _bookingStatus);
    } catch (e) {
      log('Error updating product variant: $e');
      rethrow;
    }
  }

  Future<void> deleteProductVariant({
    required int productId,
    required int variantId,
  }) async {
    try {
      await _deleteProduct(productId: productId, variantId: variantId);
      await loadProductDetails(productId, bookingStatus: _bookingStatus);
    } catch (e) {
      log('Error deleting product variant: $e');
      rethrow;
    }
  }

  Future<void> deleteProduct(int productId) async {
    try {
      await _deleteProduct(productId: productId);
    } catch (e) {
      log('Error deleting product: $e');
      rethrow;
    }
  }
}
