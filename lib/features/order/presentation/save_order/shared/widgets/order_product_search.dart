import 'package:bookie_buddy_web/features/booking/presentation/common/widgets/product_list_search_bar.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/widgets/product_search_overlay_popup.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/widgets/search_overlay_result_widget.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/cubit/order_product_search_cubit.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_entity/product_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_variant_entity/product_variant_entity.dart';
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
    super.key,
  });

  /// Shows sale prices in the results.
  final bool isSales;
  final String? Function(ProductEntity product, ProductVariantEntity variant)
  onAdd;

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
    if (error != null) context.showSnackBar(error, isError: true);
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
          overlayChildBuilder: (_) => ProductSearchOverlayPopup(
            layerLink: _layerLink,
            isLoading: _isLoading,
            products: _products,
            scrollController: _scroll,
            onDismiss: _popup.hide,
            itemBuilder: (product, _, _) => OverlaySearchItem(
              product: product,
              isSales: widget.isSales,
              onAddProduct: (variant) => _add(product, variant),
            ),
          ),
          child: ProductListSearchBarWidget(
            controller: _query,
            layerLink: _layerLink,
            // Filters (service, price) arrive with the booking form.
            onFilterTap: () {},
            onTap: _open,
            onChanged: _onChanged,
          ),
        ),
      );
}
