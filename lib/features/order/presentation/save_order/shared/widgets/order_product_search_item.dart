import 'package:bookie_buddy_shared/core/core/constants/enums/main_service_type_enums.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_entity/product_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_variant_entity/product_variant_entity.dart';
import 'package:bookie_buddy_web/utils/extensions/string_extensions.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

// Stateful widget for overlay search item with variant selection
class OrderProductSearchItem extends StatefulWidget {
  final ProductEntity product;
  final Function(ProductVariantEntity) onAddProduct;
  /// Opens the product's full image; without one the image isn't
  /// clickable (no zoom cursor or hover hint).
  final Function(String imageUrl, String? title)? onImageTap;
  final bool isSales;
  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;
  final VoidCallback? onArrowDown;
  final VoidCallback? onArrowUp;
  final VoidCallback? onEscape;
  final bool isSelected;

  const OrderProductSearchItem({
    super.key,
    required this.product,
    required this.onAddProduct,
    this.onImageTap,
    this.isSales = false,
    this.focusNode,
    this.nextFocusNode,
    this.onArrowDown,
    this.onArrowUp,
    this.onEscape,
    this.isSelected = false,
  });

  @override
  State<OrderProductSearchItem> createState() => OrderProductSearchItemState();
}

class OrderProductSearchItemState extends State<OrderProductSearchItem> {
  /// The stock of a product without variants to choose (its one
  /// variant's remaining stock), or `null` for a multi-variant product or
  /// when unknown.
  int? get _singleStock {
    final product = widget.product;
    if (product.mainServiceType.isMultiVariantProductType) return null;
    final variant = product.variants.firstOrNull;
    return variant?.remainingStock ?? variant?.stock;
  }

  ProductVariantEntity? selectedVariant;
  bool _isImageHovered = false;
  final ScrollController _variantScrollController = ScrollController();

  @override
  void dispose() {
    _variantScrollController.dispose();
    super.dispose();
  }

  /// The small picture: the thumbnail, else the full image.
  String? get _thumbnailUrl =>
      widget.product.thumbnailImage.nullIfEmpty ??
      widget.product.image.nullIfEmpty;

  /// What the preview opens: the full image, else the thumbnail.
  String? get _previewUrl =>
      widget.product.image.nullIfEmpty ??
      widget.product.thumbnailImage.nullIfEmpty;

  /// Whether the image opens a preview (there's one, and a handler).
  bool get _canPreview => widget.onImageTap != null && _previewUrl != null;

  void _openPreview() {
    if (!_canPreview) return;
    widget.onImageTap!(_previewUrl!, widget.product.name);
  }

  void _setImageHovered(bool hovered) {
    if (_isImageHovered == hovered) return;
    setState(() => _isImageHovered = hovered);
  }

  void _handleKeyboardActivate() {
    final variantToAdd =
        selectedVariant ??
        (!widget.product.mainServiceType.isMultiVariantProductType &&
                widget.product.variants.isNotEmpty
            ? widget.product.variants.first
            : null);

    if (variantToAdd != null) {
      widget.onAddProduct(variantToAdd);
      return;
    }

    if (widget.product.variants.isNotEmpty) {
      setState(() {
        selectedVariant = widget.product.variants.first;
      });
    }
  }

  void _selectNextVariant() {
    final variants = widget.product.variants;
    if (variants.isEmpty) return;
    if (selectedVariant == null) {
      setState(() => selectedVariant = variants.first);
      return;
    }
    final i = variants.indexWhere((v) => v.id == selectedVariant!.id);
    setState(() => selectedVariant = variants[(i + 1) % variants.length]);
  }

  void _selectPrevVariant() {
    final variants = widget.product.variants;
    if (variants.isEmpty) return;
    if (selectedVariant == null) {
      setState(() => selectedVariant = variants.last);
      return;
    }
    final i = variants.indexWhere((v) => v.id == selectedVariant!.id);
    setState(
      () => selectedVariant =
          variants[(i - 1 + variants.length) % variants.length],
    );
  }

  @override
  void initState() {
    super.initState();

    // For non-multi-variant products, auto-select the first variant
    // For multi-variant products (dress, costume), user must explicitly select
    if (!widget.product.mainServiceType.isMultiVariantProductType &&
        widget.product.variants.isNotEmpty) {
      selectedVariant = widget.product.variants.first;
    } else {
      selectedVariant = null;
    }
  }

  @override
  void didUpdateWidget(covariant OrderProductSearchItem oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.product.id == widget.product.id) {
      return;
    }

    if (!widget.product.mainServiceType.isMultiVariantProductType &&
        widget.product.variants.isNotEmpty) {
      selectedVariant = widget.product.variants.first;
      return;
    }

    if (selectedVariant == null) {
      return;
    }

    final matchingIndex = widget.product.variants.indexWhere(
      (variant) => variant.id == selectedVariant!.id,
    );
    selectedVariant = matchingIndex >= 0
        ? widget.product.variants[matchingIndex]
        : null;
  }

  @override
  Widget build(BuildContext context) {
    // Show sale_price in sales mode, rent price in booking mode
    final price = widget.isSales
        ? (double.tryParse(widget.product.salePrice ?? '')?.toInt() ??
              widget.product.price ??
              0)
        : (widget.product.price ?? 0);
    final variants = widget.product.variants;
    // Define min width preventing squeeze/overflow
    const double minRowWidth = 760;

    return Focus(
      focusNode: widget.focusNode,
      onKeyEvent: (_, event) {
        if (event is KeyDownEvent &&
            (event.logicalKey == LogicalKeyboardKey.enter ||
                event.logicalKey == LogicalKeyboardKey.numpadEnter)) {
          _handleKeyboardActivate();
          return KeyEventResult.handled;
        }
        if (event is KeyDownEvent &&
            (event.logicalKey == LogicalKeyboardKey.arrowDown ||
                event.logicalKey == LogicalKeyboardKey.numpad2)) {
          widget.onArrowDown?.call();
          return KeyEventResult.handled;
        }
        if (event is KeyDownEvent &&
            (event.logicalKey == LogicalKeyboardKey.arrowUp ||
                event.logicalKey == LogicalKeyboardKey.numpad8)) {
          widget.onArrowUp?.call();
          return KeyEventResult.handled;
        }
        if (event is KeyDownEvent &&
            (event.logicalKey == LogicalKeyboardKey.arrowRight ||
                event.logicalKey == LogicalKeyboardKey.numpad6)) {
          _selectNextVariant();
          return KeyEventResult.handled;
        }
        if (event is KeyDownEvent &&
            (event.logicalKey == LogicalKeyboardKey.arrowLeft ||
                event.logicalKey == LogicalKeyboardKey.numpad4)) {
          _selectPrevVariant();
          return KeyEventResult.handled;
        }
        // Space opens the image preview (Enter adds the product).
        if (event is KeyDownEvent &&
            event.logicalKey == LogicalKeyboardKey.space &&
            _canPreview) {
          _openPreview();
          return KeyEventResult.handled;
        }
        if (event is KeyDownEvent &&
            event.logicalKey == LogicalKeyboardKey.escape) {
          widget.onEscape?.call();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: Builder(
        builder: (context) {
          final hasFocus = Focus.of(context).hasFocus;
          final showFocus = hasFocus || widget.isSelected;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: showFocus
                  ? AppColors.purple.withValues(alpha: 0.08)
                  : Colors.transparent,
              border: Border(
                left: BorderSide(
                  color: showFocus ? AppColors.purple : Colors.transparent,
                  width: 3,
                ),
              ),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isOverflowing = constraints.maxWidth < minRowWidth;
                final thumbnailUrl = _thumbnailUrl;
                final canPreview = _canPreview;
                final content = Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Product Image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: MouseRegion(
                        cursor: canPreview
                            ? SystemMouseCursors.click
                            : MouseCursor.defer,
                        onEnter: (_) => _setImageHovered(canPreview),
                        onExit: (_) => _setImageHovered(false),
                        child: GestureDetector(
                          onTap: canPreview ? _openPreview : null,
                          child: Stack(
                            children: [
                              Container(
                                width: 50,
                                height: 40,
                                color: Colors.grey.shade100,
                                child: thumbnailUrl != null
                                    ? Image.network(
                                        thumbnailUrl,
                                        fit: BoxFit.cover,
                                        errorBuilder: (_, __, ___) => Icon(
                                          Icons.image_outlined,
                                          size: 20,
                                          color: Colors.grey.shade400,
                                        ),
                                      )
                                    : Icon(
                                        Icons.image_outlined,
                                        size: 20,
                                        color: Colors.grey.shade400,
                                      ),
                              ),
                              if (_isImageHovered)
                                Positioned.fill(
                                  child: Container(
                                    color: Colors.black45,
                                    child: const Icon(
                                      Icons.zoom_in,
                                      color: Colors.white,
                                      size: 18,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),

                    // Product Info - Fixed width
                    SizedBox(
                      width: 240,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Tooltip(
                            message: widget.product.name,
                            waitDuration: const Duration(milliseconds: 250),
                            child: Text(
                              widget.product.name,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF111827),
                                height: 1.2,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            widget.product.color ?? 'color',
                            style: const TextStyle(
                              color: Color(0xFF707070),
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 12),
                    // Divider
                    Container(
                      width: 1,
                      height: 30,
                      color: const Color(0xFFA6A6A6),
                    ),
                    const SizedBox(width: 12),

                    // Variants or Details Section
                    if (widget
                        .product
                        .mainServiceType
                        .isMultiVariantProductType)
                      Expanded(
                        child: SizedBox(
                          height: 44,
                          child: variants.isNotEmpty
                              ? Scrollbar(
                                  controller: _variantScrollController,
                                  thumbVisibility: true,
                                  child: SingleChildScrollView(
                                    controller: _variantScrollController,
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      children: variants.map((variant) {
                                        final isSelected =
                                            selectedVariant?.id == variant.id;
                                        return Padding(
                                          padding: const EdgeInsets.only(
                                            right: 6,
                                          ),
                                          child: OrderVariantChip(
                                            text: variant.attribute,
                                            isSelected: isSelected,
                                            stock:
                                                variant.remainingStock ??
                                                variant.stock,
                                            onTap: () {
                                              setState(() {
                                                selectedVariant = variant;
                                              });
                                            },
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  ),
                                )
                              : const SizedBox.shrink(),
                        ),
                      )
                    else
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (widget.product.category != null &&
                                widget.product.category!.isNotEmpty)
                              Text(
                                '${widget.product.mainServiceType.categoryFieldLabel}: ${widget.product.category}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            if (widget.product.model != null &&
                                widget.product.model!.isNotEmpty)
                              Text(
                                '${widget.product.mainServiceType.secondaryAttributeLabel ?? "Model"}: ${widget.product.model}',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey.shade600,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            if ((widget.product.category == null ||
                                    widget.product.category!.isEmpty) &&
                                (widget.product.model == null ||
                                    widget.product.model!.isEmpty))
                              Text(
                                widget.product.description ?? '-',
                                style: const TextStyle(fontSize: 12),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            // Where multi-variant products show it on each
                            // chip: the one variant's stock.
                            if (_singleStock case final stock?)
                              Text(
                                stock > 0 ? '$stock available' : 'No stock',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: stock > 0
                                      ? const Color(0xFF27AE60)
                                      : const Color(0xFFE53935),
                                ),
                              ),
                          ],
                        ),
                      ),

                    const SizedBox(width: 12),
                    // Divider
                    Container(
                      width: 1,
                      height: 30,
                      color: const Color(0xFFA6A6A6),
                    ),
                    const SizedBox(width: 12),

                    // Price section
                    SizedBox(
                      width: 90,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            widget.isSales ? 'sale price' : 'rent price',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w400,
                              color: Colors.grey.shade600,
                            ),
                          ),
                          Text(
                            '₹$price',
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 12),
                    // Add button
                    GestureDetector(
                      onTap: () {
                        // For multi-variant products, require explicit selection
                        // For non-multi-variant products, use first variant automatically
                        final variantToAdd =
                            selectedVariant ??
                            (!widget
                                        .product
                                        .mainServiceType
                                        .isMultiVariantProductType &&
                                    widget.product.variants.isNotEmpty
                                ? widget.product.variants.first
                                : null);

                        if (variantToAdd != null) {
                          widget.onAddProduct(variantToAdd);
                        }
                      },
                      child: Container(
                        width: 90,
                        height: 36,
                        decoration: BoxDecoration(
                          color:
                              (selectedVariant != null ||
                                  !widget
                                      .product
                                      .mainServiceType
                                      .isMultiVariantProductType)
                              ? AppColors.purple
                              : Colors.grey.shade400,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.add, size: 18, color: Colors.white),
                            SizedBox(width: 4),
                            Text(
                              'Add',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );

                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  physics: isOverflowing
                      ? const AlwaysScrollableScrollPhysics()
                      : const NeverScrollableScrollPhysics(),
                  child: SizedBox(
                    width: isOverflowing ? minRowWidth : constraints.maxWidth,
                    child: content,
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// Selectable variant chip widget
class OrderVariantChip extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  /// Available stock for this variant, shown as a small badge on the chip.
  final int? stock;

  const OrderVariantChip({
    required this.text,
    required this.isSelected,
    required this.onTap,
    this.stock,
  });

  @override
  Widget build(BuildContext context) {
    final isShortText = text.length <= 3;
    final hasStock = stock != null;
    final isOutOfStock = (stock ?? 0) <= 0;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: isShortText ? 33 : null,
        height: 37,
        padding: isShortText
            ? null
            : const EdgeInsets.symmetric(horizontal: 14),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: isShortText ? BoxShape.circle : BoxShape.rectangle,
          borderRadius: isShortText ? null : BorderRadius.circular(8),
          color: isSelected ? AppColors.purpleLight : const Color(0xFFF8F7FF),
          border: Border.all(
            color: isSelected ? AppColors.purple : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: const TextStyle(
                fontSize: 12,
                height: 1.1,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            if (hasStock)
              Text(
                '${stock!}',
                style: TextStyle(
                  fontSize: 10,
                  height: 1.1,
                  fontWeight: FontWeight.w700,
                  color: isOutOfStock
                      ? Colors.red.shade400
                      : Colors.grey.shade600,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
