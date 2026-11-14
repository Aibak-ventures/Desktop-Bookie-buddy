import 'package:bookie_buddy_shared/core/core/constants/enums/main_service_type_enums.dart';
import 'package:bookie_buddy_shared/core/features/service/domain/entities/service_entity/service_entity.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/cubit/order_product_search_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_product_filter.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_product_filter_dialog.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_product_search_bar.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_product_search_item.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_product_search_popup.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_entity/product_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_variant_entity/product_variant_entity.dart';
import 'package:bookie_buddy_web/features/shop/presentation/bloc/service_bloc/service_bloc.dart';
import 'package:bookie_buddy_web/utils/debouncer.dart';
import 'package:bookie_buddy_web/utils/extensions/context_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Search box with a results popup; picking a variant calls [onAdd].
///
/// Reads [OrderProductSearchCubit] from the context. [onAdd] returns an
/// error message when the product can't be added (e.g. out of stock).
class OrderProductSearch extends StatefulWidget {
  const OrderProductSearch({
    required this.isSales,
    required this.onAdd,
    this.focusNode,
    super.key,
  });

  /// Shows sale prices in the results.
  final bool isSales;
  final String? Function(ProductEntity product, ProductVariantEntity variant)
  onAdd;

  /// The search field's focus.
  final FocusNode? focusNode;

  @override
  State<OrderProductSearch> createState() => _OrderProductSearchState();
}

class _OrderProductSearchState extends State<OrderProductSearch> {
  final _query = TextEditingController();
  final _layerLink = LayerLink();
  final _popup = OverlayPortalController();
  final _scroll = ScrollController();
  final _debouncer = Debouncer(delay: const Duration(milliseconds: 350));

  // The reused popup listens to notifiers; they mirror the cubit's state.
  final _isLoading = ValueNotifier(false);
  final _products = ValueNotifier(<ProductEntity>[]);

  OrderProductSearchCubit get _cubit => context.read<OrderProductSearchCubit>();

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_loadMoreNearEnd);
  }

  @override
  void dispose() {
    _debouncer.cancel();
    _query.dispose();
    _scroll.dispose();
    _isLoading.dispose();
    _products.dispose();
    super.dispose();
  }

  void _open() {
    if (!_popup.isShowing) _popup.show();
    if (!_cubit.state.hasSearched) _cubit.search(_query.text);
  }

  void _onChanged(String text) {
    if (!_popup.isShowing) _popup.show();
    _debouncer.run(() => _cubit.search(text));
  }

  void _add(ProductEntity product, ProductVariantEntity variant) {
    final error = widget.onAdd(product, variant);
    if (error != null) {
      context.showSnackBar(error, isError: true);
      return;
    }
    _popup.hide();
  }

  /// Opens the filter dialog with the current filter; Apply searches again
  /// and shows the results.
  void _openFilter() {
    _popup.hide();
    final filter = _cubit.filter;
    // Materials are not sold or booked from this form.
    final services = [
      ...?context.read<ServiceBloc>().state.whenOrNull(loaded: (s) => s),
    ].where((s) => !s.mainServiceType.isMaterial);
    ServiceEntity? serviceOf(int? id) =>
        services.where((s) => s.id == id).firstOrNull;

    showDialog<void>(
      context: context,
      builder: (_) => OrderProductFilterDialog(
        services: services.toList(),
        searchTypes: filter.searchTypes,
        initialServiceId: filter.service?.id,
        initialSearchTypeIndex: filter.searchTypeIndex,
        initialPriceRange:
            filter.priceRange ?? RangeValues(0, _maxPriceFor(filter)),
        initialMaxPrice: _maxPriceFor(filter),
        initialIsPriceFilterEnabled: filter.priceRange != null,
        computeSearchTypes: (id) =>
            OrderProductFilter.searchTypesFor(serviceOf(id)?.mainServiceType),
        onApply:
            ({
              required serviceId,
              required searchTypeIndex,
              required priceRange,
              required maxPrice,
              required isPriceFilterEnabled,
            }) {
              _cubit.applyFilter(
                OrderProductFilter(
                  service: serviceOf(serviceId),
                  searchTypeIndex: searchTypeIndex,
                  priceRange: isPriceFilterEnabled ? priceRange : null,
                  maxPrice: maxPrice,
                ),
              );
              _popup.show();
            },
      ),
    );
  }

  /// The price slider's upper bound: the filter's, raised to the highest
  /// price among the loaded results.
  double _maxPriceFor(OrderProductFilter filter) {
    var max = filter.maxPrice;
    for (final product in _cubit.state.products) {
      for (final price in [
        product.price,
        for (final variant in product.variants) variant.price,
      ]) {
        if (price != null && price > max) max = price.toDouble();
      }
    }
    return max;
  }

  void _loadMoreNearEnd() {
    if (_scroll.position.extentAfter < 200) _cubit.loadMore();
  }

  @override
  Widget build(BuildContext context) =>
      BlocListener<OrderProductSearchCubit, OrderProductSearchState>(
        listener: (_, state) {
          _isLoading.value = state.isLoading;
          _products.value = state.products;
        },
        child: OverlayPortal(
          controller: _popup,
          overlayChildBuilder: (_) => OrderProductSearchPopup(
            layerLink: _layerLink,
            isLoading: _isLoading,
            products: _products,
            scrollController: _scroll,
            onDismiss: _popup.hide,
            itemBuilder: (product, _, _) => OrderProductSearchItem(
              product: product,
              isSales: widget.isSales,
              onAddProduct: (variant) => _add(product, variant),
            ),
          ),
          child: OrderProductSearchBar(
            controller: _query,
            focusNode: widget.focusNode,
            layerLink: _layerLink,
            onFilterTap: _openFilter,
            onTap: _open,
            onChanged: _onChanged,
          ),
        ),
      );
}
