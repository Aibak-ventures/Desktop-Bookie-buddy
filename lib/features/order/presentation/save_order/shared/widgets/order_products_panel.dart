import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_product_cart_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/helpers/order_product_rules.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_rental_days.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_product_scan_actions.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_product_scan_errors.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_product_search.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_product_table.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_two_panel_layout.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_entity/product_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_variant_entity/product_variant_entity.dart';
import 'package:material_ui/material_ui.dart';

/// The left panel of an order form: "Select Products (n)", the product
/// search and the products table of [cart].
///
/// Adding a product closes the search popup and focuses the new line's
/// quantity, so the user can type the quantity, Enter, then the price,
/// Enter: the search is focused again, for the next product. ↓ from the
/// search (results closed, e.g. after Escape) goes to the first line, and the
/// arrows then move around the table; ↑ on the first line comes back. Tab from the
/// filter button moves on to the details panel.
///
/// Scanned products ([OrderProductScanActions]) don't move the focus, so the
/// next one can be scanned right away.
class OrderProductsPanel extends StatefulWidget {
  const OrderProductsPanel({
    required this.cart,
    required this.isSales,
    required this.isEdit,
    this.days,
    this.searchFocusNode,
    super.key,
  });

  final OrderProductCartController cart;

  /// Shows sale prices in the search results.
  final bool isSales;

  /// Whether a saved order is being edited.
  final bool isEdit;

  /// The table's Days column (bookings).
  final OrderRentalDays? days;

  /// The search field's focus, e.g. to move to it from the dates.
  final FocusNode? searchFocusNode;

  @override
  State<OrderProductsPanel> createState() => _OrderProductsPanelState();
}

class _OrderProductsPanelState extends State<OrderProductsPanel> {
  final _quantityFocusRequest = ValueNotifier<int?>(null);

  /// Used when the form doesn't give the search a node of its own.
  final _ownSearchFocus = FocusNode(debugLabel: 'product search');

  FocusNode get _searchFocus => widget.searchFocusNode ?? _ownSearchFocus;

  @override
  void dispose() {
    _ownSearchFocus.dispose();
    _quantityFocusRequest.dispose();
    super.dispose();
  }

  String? _add(ProductEntity product, ProductVariantEntity variant) {
    final error = widget.cart.add(product, variant);
    if (error == null) {
      // A new line's key is its variant id. Reset first so adding the same
      // product again still notifies.
      _quantityFocusRequest
        ..value = null
        ..value = variant.id;
    }
    return error;
  }

  /// Focuses the first line's quantity, e.g. on ↓ from a closed search.
  void _focusFirstLine() {
    final first = widget.cart.products.firstOrNull;
    if (first == null) return;
    _quantityFocusRequest
      ..value = null
      ..value = OrderProductRules.keyOf(first);
  }

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.02),
          blurRadius: 10,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListenableBuilder(
          listenable: widget.cart,
          builder: (_, _) => Text(
            'Select Products (${widget.cart.products.length})',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade800,
            ),
          ),
        ),
        const SizedBox(height: 5),
        OrderProductSearch(
          isSales: widget.isSales,
          onAdd: _add,
          focusNode: _searchFocus,
          onTabOut: OrderTwoPanelLayout.focusDetailsOf(context),
          onArrowDownOut: _focusFirstLine,
          trailing: OrderProductScanActions(isEdit: widget.isEdit),
        ),
        const OrderProductScanErrors(),
        const SizedBox(height: 5),
        Expanded(
          child: OrderProductTable(
            cart: widget.cart,
            days: widget.days,
            quantityFocusRequest: _quantityFocusRequest,
            // A finished line: back to the search for the next product.
            onLineDone: _searchFocus.requestFocus,
            // ↑ on the first line: back to the search.
            onNavigatePastStart: _searchFocus.requestFocus,
          ),
        ),
      ],
    ),
  );
}
