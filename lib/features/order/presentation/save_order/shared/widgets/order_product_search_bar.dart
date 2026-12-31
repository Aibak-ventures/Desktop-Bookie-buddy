import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_entity/product_entity.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Pure-UI search bar for the product list.
/// All BLoC listening and overlay management stay in the parent screen.
class OrderProductSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final LayerLink layerLink;
  final VoidCallback onFilterTap;

  /// Shown after the filter button, e.g. the scan buttons.
  final Widget? trailing;

  /// Tab in the search field calls this instead of moving on, e.g. to focus
  /// the details panel.
  final VoidCallback? onTabOut;

  /// Escape in the field: closes the results and returns `true` when they
  /// were open (the key is then used up, and focus stays in the field).
  final bool Function()? onEscape;

  /// ↓ in the field: returns `true` when it used the key (e.g. moved focus
  /// out to the selected products while the results are closed); otherwise
  /// ↓ goes into the results.
  final bool Function()? onArrowDown;

  // Optional: focus/keyboard navigation (new booking only)
  final FocusNode? focusNode;
  final ValueNotifier<List<ProductEntity>>? overlayProducts;
  final FocusNode Function(int)? getOverlayItemFocusNode;
  final FocusNode? clientNameFocusNode;

  /// The applied filter's label (e.g. "Color | Price"), shown as a chip at
  /// the end of the field; null value for none.
  final ValueListenable<String?>? filterLabel;

  // Optional: callbacks
  final VoidCallback? onTap;
  final void Function(String)? onChanged;
  final void Function(String)? onSubmitted;

  const OrderProductSearchBar({
    super.key,
    required this.controller,
    required this.layerLink,
    required this.onFilterTap,
    this.trailing,
    this.onTabOut,
    this.onEscape,
    this.onArrowDown,
    this.focusNode,
    this.overlayProducts,
    this.getOverlayItemFocusNode,
    this.clientNameFocusNode,
    this.filterLabel,
    this.onTap,
    this.onChanged,
    this.onSubmitted,
  });

  bool get _hasKeyboardNav =>
      focusNode != null &&
      overlayProducts != null &&
      getOverlayItemFocusNode != null;

  void _defaultOnSubmitted(String _) {
    if (overlayProducts != null &&
        getOverlayItemFocusNode != null &&
        overlayProducts!.value.isNotEmpty) {
      getOverlayItemFocusNode!(0).requestFocus();
    } else {
      clientNameFocusNode?.requestFocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: layerLink,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: [
            Expanded(
              child: Container(
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: filterLabel == null
                    ? _wrapWithKeyboardNav(_buildTextField())
                    : ValueListenableBuilder<String?>(
                        valueListenable: filterLabel!,
                        builder: (_, label, _) => _wrapWithKeyboardNav(
                          _buildTextField(suffixChip: label),
                        ),
                      ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              height: 48,
              width: 48,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              // Mouse only: the filter isn't a Tab stop.
              child: ExcludeFocus(
                child: IconButton(
                  onPressed: onFilterTap,
                  icon: const Icon(Icons.tune, size: 20),
                  color: AppColors.purple,
                  tooltip: 'Filter products',
                ),
              ),
            ),
            ?trailing,
          ],
        ),
      ),
    );
  }

  Widget _wrapWithKeyboardNav(Widget field) {
    if (!_hasKeyboardNav) return field;

    return Focus(
      skipTraversal: true,
      canRequestFocus: false,
      onKeyEvent: (_, event) {
        if (onTabOut != null &&
            event is KeyDownEvent &&
            event.logicalKey == LogicalKeyboardKey.tab &&
            !HardwareKeyboard.instance.isShiftPressed) {
          onTabOut!();
          return KeyEventResult.handled;
        }
        if (event is KeyDownEvent &&
            event.logicalKey == LogicalKeyboardKey.escape &&
            (onEscape?.call() ?? false)) {
          return KeyEventResult.handled;
        }
        if (event is KeyDownEvent &&
            (event.logicalKey == LogicalKeyboardKey.arrowDown ||
                event.logicalKey == LogicalKeyboardKey.numpad2)) {
          if (onArrowDown?.call() ?? false) return KeyEventResult.handled;
          if (overlayProducts!.value.isNotEmpty) {
            getOverlayItemFocusNode!(0).requestFocus();
            return KeyEventResult.handled;
          }
        }
        return KeyEventResult.ignored;
      },
      child: field,
    );
  }

  Widget _buildTextField({String? suffixChip}) {
    return TextField(
      controller: controller,
      focusNode: focusNode,
      onTap: onTap != null ? () => onTap!() : null,
      textInputAction: TextInputAction.next,
      style: const TextStyle(
        fontSize: 13,
        fontFamily: 'Inter',
        fontWeight: FontWeight.w500,
      ),
      decoration: InputDecoration(
        hintText: 'Search products',
        hintStyle: const TextStyle(
          fontSize: 13,
          fontFamily: 'Inter',
          color: Color(0xFF8C8C8C),
        ),
        prefixIcon: const Icon(Icons.search, size: 18),
        suffixIcon: suffixChip != null
            ? Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Chip(
                  label: Text(
                    suffixChip,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: AppColors.purple,
                    ),
                  ),
                  backgroundColor: AppColors.purple.withValues(alpha: 0.1),
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              )
            : null,
        border: InputBorder.none,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 14,
        ),
      ),
      onChanged: onChanged,
      onSubmitted: onSubmitted ?? _defaultOnSubmitted,
    );
  }
}
