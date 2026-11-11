import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_product_cart_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/helpers/order_product_rules.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_selected_entity/product_selected_entity.dart';
import 'package:bookie_buddy_web/utils/extensions/context_extensions.dart';
import 'package:bookie_buddy_web/utils/extensions/number_extensions.dart';
import 'package:bookie_buddy_web/utils/extensions/string_extensions.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// The selected products: price and quantity are editable per line.
class OrderProductTable extends StatelessWidget {
  const OrderProductTable({required this.cart, super.key});

  final OrderProductCartController cart;

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.grey.shade200),
    ),
    child: ListenableBuilder(
      listenable: cart,
      builder: (context, _) => Column(
        children: [
          const _HeaderRow(),
          const Divider(height: 1),
          Expanded(
            child: cart.isEmpty
                ? Center(
                    child: Text(
                      'Search and add products',
                      style: TextStyle(color: Colors.grey.shade500),
                    ),
                  )
                : ListView.separated(
                    itemCount: cart.products.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (_, i) {
                      final line = cart.products[i];
                      return _LineRow(
                        key: ValueKey(OrderProductRules.keyOf(line)),
                        line: line,
                        cart: cart,
                      );
                    },
                  ),
          ),
        ],
      ),
    ),
  );
}

/// Column widths shared by the header and the rows.
abstract final class _Cols {
  static const price = 110.0;
  static const quantity = 130.0;
  static const total = 110.0;
  static const remove = 40.0;
}

class _HeaderRow extends StatelessWidget {
  const _HeaderRow();

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w600,
      color: Colors.grey.shade600,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Expanded(child: Text('Product', style: style)),
          SizedBox(
            width: _Cols.price,
            child: Text('Price', style: style),
          ),
          SizedBox(
            width: _Cols.quantity,
            child: Text('Qty', style: style, textAlign: TextAlign.center),
          ),
          SizedBox(
            width: _Cols.total,
            child: Text('Total', style: style, textAlign: TextAlign.end),
          ),
          const SizedBox(width: _Cols.remove),
        ],
      ),
    );
  }
}

/// One cart line. Keeps its own price/quantity field text while typing and
/// commits it to the cart on submit or when the field loses focus.
class _LineRow extends StatefulWidget {
  const _LineRow({required this.line, required this.cart, super.key});

  final ProductSelectedEntity line;
  final OrderProductCartController cart;

  @override
  State<_LineRow> createState() => _LineRowState();
}

class _LineRowState extends State<_LineRow> {
  late final _price = TextEditingController(text: '${widget.line.amount}');
  late final _quantity = TextEditingController(text: '${widget.line.quantity}');
  final _priceFocus = FocusNode();
  final _quantityFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    _priceFocus.addListener(() {
      if (!_priceFocus.hasFocus) _commitPrice();
    });
    _quantityFocus.addListener(() {
      if (!_quantityFocus.hasFocus) _commitQuantity();
    });
  }

  /// The cart changed the line (e.g. +/-): show it unless the user is typing.
  @override
  void didUpdateWidget(_LineRow old) {
    super.didUpdateWidget(old);
    if (!_priceFocus.hasFocus) _price.text = '${widget.line.amount}';
    if (!_quantityFocus.hasFocus) _quantity.text = '${widget.line.quantity}';
  }

  @override
  void dispose() {
    _price.dispose();
    _quantity.dispose();
    _priceFocus.dispose();
    _quantityFocus.dispose();
    super.dispose();
  }

  void _show(String? error) {
    if (error != null) context.showSnackBar(error, isError: true);
  }

  void _commitPrice() {
    final price = _price.text.toIntOrNull();
    final error = price == null
        ? 'Please enter a valid product price'
        : widget.cart.setPrice(widget.line, price);
    if (error != null) _price.text = '${widget.line.amount}';
    _show(error);
  }

  void _commitQuantity() {
    final error = widget.cart.setQuantity(
      widget.line,
      _quantity.text.toIntOrDefault(),
    );
    if (error != null) _quantity.text = '${widget.line.quantity}';
    _show(error);
  }

  @override
  Widget build(BuildContext context) {
    final line = widget.line;
    final variant = line.variant;
    final attribute = variant.variantAttribute;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: [
                _Thumbnail(url: variant.thumbnailImage ?? variant.productImage),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        variant.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      if (attribute != null && attribute.isNotEmpty)
                        Text(
                          attribute,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade600,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: _Cols.price,
            child: _NumberField(
              controller: _price,
              focusNode: _priceFocus,
              onSubmitted: _commitPrice,
            ),
          ),
          SizedBox(
            width: _Cols.quantity,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  tooltip: 'One less',
                  icon: const Icon(Icons.remove, size: 16),
                  onPressed: () => widget.cart.decrement(line),
                ),
                SizedBox(
                  width: 44,
                  child: _NumberField(
                    controller: _quantity,
                    focusNode: _quantityFocus,
                    onSubmitted: _commitQuantity,
                    textAlign: TextAlign.center,
                  ),
                ),
                IconButton(
                  tooltip: 'One more',
                  icon: const Icon(Icons.add, size: 16),
                  onPressed: () => _show(widget.cart.increment(line)),
                ),
              ],
            ),
          ),
          SizedBox(
            width: _Cols.total,
            child: Text(
              (line.amount * line.quantity).toCurrency(),
              textAlign: TextAlign.end,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          SizedBox(
            width: _Cols.remove,
            child: IconButton(
              tooltip: 'Remove',
              icon: Icon(
                Icons.delete_outline,
                size: 18,
                color: Colors.red.shade400,
              ),
              onPressed: () => widget.cart.remove(line),
            ),
          ),
        ],
      ),
    );
  }
}

class _NumberField extends StatelessWidget {
  const _NumberField({
    required this.controller,
    required this.focusNode,
    required this.onSubmitted,
    this.textAlign = TextAlign.start,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final VoidCallback onSubmitted;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    focusNode: focusNode,
    textAlign: textAlign,
    keyboardType: TextInputType.number,
    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
    onSubmitted: (_) => onSubmitted(),
    style: const TextStyle(fontSize: 13),
    decoration: InputDecoration(
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
    ),
  );
}

class _Thumbnail extends StatelessWidget {
  const _Thumbnail({required this.url});

  final String? url;

  @override
  Widget build(BuildContext context) {
    final placeholder = Icon(
      Icons.image_outlined,
      size: 18,
      color: Colors.grey.shade400,
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: Container(
        width: 36,
        height: 36,
        color: Colors.grey.shade100,
        child: url == null || url!.isEmpty
            ? placeholder
            : Image.network(
                url!,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => placeholder,
              ),
      ),
    );
  }
}
