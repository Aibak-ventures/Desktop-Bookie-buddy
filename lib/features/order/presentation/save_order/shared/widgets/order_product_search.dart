import 'package:bookie_buddy_shared/core/core/constants/enums/main_service_type_enums.dart';
import 'package:bookie_buddy_shared/core/features/service/domain/entities/service_entity/service_entity.dart';
import 'package:bookie_buddy_web/core/common/widgets/zoomable_image_dialog.dart';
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
    this.onTabOut,
    this.onArrowDownOut,
    this.trailing,
    super.key,
  });

  /// Shows sale prices in the results.
  final bool isSales;
  final String? Function(ProductEntity product, ProductVariantEntity variant)
  onAdd;

  /// The search field's focus.
  final FocusNode? focusNode;

  /// Tab on the filter button, the last stop of the search.
  final VoidCallback? onTabOut;

  /// ↓ in the field while the results are closed (or empty), e.g. to focus
  /// the selected products.
  final VoidCallback? onArrowDownOut;

  /// Shown after the filter button.
  final Widget? trailing;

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

  /// One focus node per result row, by index, for the arrow keys.
  final _itemFocus = <FocusNode>[];

  /// The text was cleared after an add, so the old results don't match it.
  bool _isStale = false;

  /// The applied filter's label, shown at the end of the search field.
  late final _filterLabel = ValueNotifier<String?>(_cubit.filter.label);

  FocusNode _itemNode(int index) {
    while (_itemFocus.length <= index) {
      _itemFocus.add(
        FocusNode(debugLabel: 'search result ${_itemFocus.length}'),
      );
    }
    return _itemFocus[index];
  }

  OrderProductSearchCubit get _cubit => context.read<OrderProductSearchCubit>();

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_loadMoreNearEnd);
    widget.focusNode?.addListener(_onFocusChanged);
  }

  @override
  void didUpdateWidget(OrderProductSearch old) {
    super.didUpdateWidget(old);
    if (old.focusNode == widget.focusNode) return;
    old.focusNode?.removeListener(_onFocusChanged);
    widget.focusNode?.addListener(_onFocusChanged);
  }

  /// Set while a result's image is shown: focus is in its dialog, and the
  /// results come back after it, so focus leaving mustn't close them.
  bool _isShowingImage = false;

  /// Set while focus returns from the results on purpose (Escape / ↑), so
  /// they stay closed.
  bool _keepClosed = false;

  /// The results show as soon as the field gets focus (Tab, Enter from the
  /// dates, or after a line is done), so the user can arrow straight in.
  void _onFocusChanged() {
    if (!(widget.focusNode?.hasFocus ?? false)) return;
    if (_keepClosed) {
      _keepClosed = false;
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && (widget.focusNode?.hasFocus ?? false)) _open();
    });
  }

  @override
  void dispose() {
    widget.focusNode?.removeListener(_onFocusChanged);
    _debouncer.cancel();
    _query.dispose();
    _scroll.dispose();
    _isLoading.dispose();
    _products.dispose();
    _filterLabel.dispose();
    for (final node in _itemFocus) {
      node.dispose();
    }
    super.dispose();
  }

  void _open() {
    if (!_popup.isShowing) _popup.show();
    if (_isStale || !_cubit.state.hasSearched) {
      _isStale = false;
      _cubit.search(_query.text);
    }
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
    // Ready for the next product: an empty field, focused again by the
    // panel once the new line is done.
    _query.clear();
    _isStale = true;
  }

  /// Closes the results and goes back to typing.
  void _backToField() {
    _popup.hide();
    _keepClosed = true;
    widget.focusNode?.requestFocus();
  }

  /// The product's full image, zoomable. The results close while it shows
  /// (they'd sit above the dialog) and come back when it's closed, with
  /// focus back where it was (the result, when opened with Space).
  Future<void> _showImage(String imageUrl, String? title) async {
    final focused = FocusManager.instance.primaryFocus;
    _isShowingImage = true;
    _popup.hide();
    await ZoomableImageDialog.show(context, imageUrl: imageUrl, title: title);
    if (!mounted) return;
    _popup.show();
    // After the results are rebuilt, so a result's node is attached again.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _isShowingImage = false;
      if (!mounted) return;
      final back = focused != null && _itemFocus.contains(focused)
          ? focused
          : widget.focusNode;
      if (back == null || back.hasFocus) return;
      // The results are already open: the field's focus listener needn't
      // open (and search) them again.
      if (back == widget.focusNode) _keepClosed = true;
      back.requestFocus();
    });
  }

  /// Opens the filter dialog with the current filter; Apply searches again
  /// and shows the results.
  void _openFilter() {
    _popup.hide();
    final filter = _cubit.filter;
    final serviceBloc = context.read<ServiceBloc>();
    // Nothing else loads the services on this screen; without this the
    // first dialog opened with an empty service list.
    serviceBloc.add(const ServiceEvent.loadServices(force: false));
    // Materials are not sold or booked from this form.
    List<ServiceEntity> servicesIn(ServiceState state) =>
        [...?state.whenOrNull(loaded: (s) => s)]
            .where((s) => !s.mainServiceType.isMaterial)
            .toList();
    ServiceEntity? serviceOf(int? id) =>
        servicesIn(serviceBloc.state).where((s) => s.id == id).firstOrNull;

    showDialog<void>(
      context: context,
      // Rebuilt when the services arrive, so the list fills in while open.
      builder: (_) => BlocBuilder<ServiceBloc, ServiceState>(
        bloc: serviceBloc,
        builder: (_, state) => OrderProductFilterDialog(
          services: servicesIn(state),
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
                final applied = OrderProductFilter(
                  service: serviceOf(serviceId),
                  searchTypeIndex: searchTypeIndex,
                  priceRange: isPriceFilterEnabled ? priceRange : null,
                  maxPrice: maxPrice,
                );
                _filterLabel.value = applied.label;
                _cubit.applyFilter(applied);
                _popup.show();
              },
        ),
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
        // The results are below it in the focus tree too, so this hears
        // focus leave both the field and the results (e.g. Tab to the next
        // field, a click elsewhere): the results then close.
        child: Focus(
          canRequestFocus: false,
          skipTraversal: true,
          onFocusChange: (hasFocus) {
            if (!hasFocus && !_isShowingImage) _popup.hide();
          },
          child: OverlayPortal(
            controller: _popup,
            // In the field's tap region: otherwise a mouse press on a result
            // counts as a tap outside the field, which unfocuses it and
            // closes the results before the click lands.
            overlayChildBuilder: (_) => TextFieldTapRegion(
              child: OrderProductSearchPopup(
                layerLink: _layerLink,
                isLoading: _isLoading,
                products: _products,
                scrollController: _scroll,
                onDismiss: _popup.hide,
                itemBuilder: (product, index, count) => OrderProductSearchItem(
                  product: product,
                  isSales: widget.isSales,
                  onAddProduct: (variant) => _add(product, variant),
                  focusNode: _itemNode(index),
                  onArrowDown: index + 1 < count
                      ? _itemNode(index + 1).requestFocus
                      : null,
                  onArrowUp: index > 0
                      ? _itemNode(index - 1).requestFocus
                      : _backToField,
                  onEscape: _backToField,
                  onImageTap: _showImage,
                ),
              ),
            ),
            child: OrderProductSearchBar(
              controller: _query,
              focusNode: widget.focusNode,
              layerLink: _layerLink,
              onFilterTap: _openFilter,
              trailing: widget.trailing,
              filterLabel: _filterLabel,
              onTabOut: widget.onTabOut,
              onEscape: () {
                if (!_popup.isShowing) return false;
                _popup.hide();
                return true;
              },
              onArrowDown: () {
                final out = widget.onArrowDownOut;
                if (out == null ||
                    (_popup.isShowing && _products.value.isNotEmpty)) {
                  return false;
                }
                _popup.hide();
                out();
                return true;
              },
              onTap: _open,
              overlayProducts: _products,
              getOverlayItemFocusNode: _itemNode,
              onChanged: _onChanged,
            ),
          ),
        ),
      );
}
