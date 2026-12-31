import 'dart:developer';

import 'package:bookie_buddy_shared/core/core/constants/enums/main_service_type_enums.dart';
import 'package:bookie_buddy_web/core/di/app_dependencies.dart';
import 'package:bookie_buddy_web/features/booking/domain/rules/booking_date_rules.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_product_cart_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/cubit/order_product_search_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/helpers/order_product_rules.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_entity/product_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_scan_code_entity/product_scan_code_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_selected_entity/product_selected_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/usecases/find_variant_id_by_external_code_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_product_scan_cubit.freezed.dart';

@freezed
abstract class OrderProductScanState with _$OrderProductScanState {
  const OrderProductScanState._();

  const factory OrderProductScanState({
    /// Scanner mode: what a barcode scanner types is read as product codes.
    @Default(false) bool isScannerOn,

    /// Codes still waiting for their product.
    @Default(0) int pendingCodes,

    /// Why codes weren't added, newest first, until dismissed: whoever
    /// scans isn't looking at the screen.
    @Default([]) List<String> errors,

    /// How many codes weren't added so far. Goes up even when [errors] stays
    /// the same, so a repeated failure is noticed too.
    @Default(0) int failureCount,
  }) = _OrderProductScanState;

  bool get isLookingUp => pendingCodes > 0;
}

/// Adds products to an order's [cart] by their code, scanned or typed.
///
/// Lives as long as the form, not the scan buttons, so a code being looked
/// up is still added while e.g. the customization is open.
class OrderProductScanCubit extends Cubit<OrderProductScanState> {
  OrderProductScanCubit({
    required this.cart,
    required this.search,
    required this.isSaving,
    bool isScannerOn = false,
    FindVariantIdByExternalCodeUseCase? findVariantId,
  }) : _findVariantId = findVariantId ?? getIt(),
       super(OrderProductScanState(isScannerOn: isScannerOn));

  final OrderProductCartController cart;

  /// Finds the products, for the booking's current dates.
  final OrderProductSearchCubit search;

  /// Whether the order is being saved: nothing can be added then.
  final bool Function() isSaving;

  final FindVariantIdByExternalCodeUseCase _findVariantId;

  /// The variant of each external code found so far.
  final _externalVariantIds = <String, int>{};

  /// Lookups still running, by code and dates: the same code scanned again
  /// meanwhile waits for the same answer. Answers aren't kept, as their
  /// stock gets old.
  final _running =
      <(String, BookingAvailabilityWindow?), Future<ProductEntity?>>{};

  void toggleScanner() => emit(state.copyWith(isScannerOn: !state.isScannerOn));

  void dismissErrors() => emit(state.copyWith(errors: const []));

  /// Adds the product of [value], or one more of it. Returns what was added,
  /// to show ("Dress (M) added"); `null` when nothing was, with the reason
  /// in [OrderProductScanState.errors].
  Future<String?> addByCode(String value) async {
    final code = ProductScanCodeEntity.parse(value);
    if (isSaving()) {
      _fail('The order is being saved, so "${code.raw}" was not added');
      return null;
    }
    if (!code.isSupported) {
      _fail('Codes with "." or "/" aren\'t supported: "${code.raw}"');
      return null;
    }
    // Already in the cart: no need to look it up, unless its stock is used
    // up, which may have changed.
    if (_variantIdOf(code) case final id?) {
      final line = _lineOf(id);
      if (line != null && cart.increment(line) == null) return _addedLabel(id);
    }

    emit(state.copyWith(pendingCodes: state.pendingCodes + 1));
    try {
      final product = await _find(code);
      // The form is gone, and its cart with it.
      if (isClosed) return null;
      final error = switch (product) {
        null => 'No product found for code "${code.raw}"',
        ProductEntity(:final mainServiceType?)
            when mainServiceType.isMaterial =>
          "${product.name} is a material, so it can't be added",
        // Names the product: the error may be read several scans later.
        _ => switch (cart.add(product, product.variants.single)) {
          final refused? => '${product.name}: $refused',
          null => null,
        },
      };
      if (error == null) return _addedLabel(product!.variants.single.id);
      _fail(error);
    } catch (e, stack) {
      log('Adding by code failed: $e', stackTrace: stack);
      if (!isClosed) _fail('"${code.raw}" was not added: $e');
    } finally {
      if (!isClosed) {
        emit(state.copyWith(pendingCodes: state.pendingCodes - 1));
      }
    }
    return null;
  }

  /// The product of [code]. Asked again when the dates change meanwhile, so
  /// its stock is always for the current ones.
  Future<ProductEntity?> _find(ProductScanCodeEntity code) async {
    ProductEntity? product;
    BookingAvailabilityWindow? window;
    do {
      window = search.window;
      final key = (code.raw, window);
      product = await (_running[key] ??= _lookUp(code).whenComplete(() {
        _running.remove(key);
      }));
    } while (!isClosed && window != search.window);
    return product;
  }

  Future<ProductEntity?> _lookUp(ProductScanCodeEntity code) async {
    final id = _variantIdOf(code) ?? await _findVariantId(code.raw);
    if (id == null) return null;
    if (code.variantId == null) _externalVariantIds[code.raw] = id;
    return search.productOfVariant(id);
  }

  int? _variantIdOf(ProductScanCodeEntity code) =>
      code.variantId ?? _externalVariantIds[code.raw];

  ProductSelectedEntity? _lineOf(int variantId) => cart.products
      .where((line) => OrderProductRules.keyOf(line) == variantId)
      .firstOrNull;

  String? _addedLabel(int variantId) {
    final line = _lineOf(variantId);
    if (line == null) return null;
    final label = OrderProductRules.labelOf(line);
    return line.quantity == 1
        ? '$label added'
        : '$label: quantity ${line.quantity}';
  }

  /// The same error again moves to the front instead of repeating.
  void _fail(String error) => emit(
    state.copyWith(
      failureCount: state.failureCount + 1,
      errors: [
        error,
        for (final e in state.errors)
          if (e != error) e,
      ],
    ),
  );
}
