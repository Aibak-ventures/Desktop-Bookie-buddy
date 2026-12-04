import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/core/theme/app_field_theme.dart';
import 'package:material_ui/material_ui.dart';

/// A dropdown of the order forms with the look of [AppFieldTheme.order]
/// fields and full keyboard use: Tab focuses it (purple border), Enter or
/// Space opens the list, ↑ ↓ move in it, Enter chooses; then [onChanged]
/// runs (e.g. to focus the next field).
class OrderDropdownField<T> extends StatelessWidget {
  const OrderDropdownField({
    required this.items,
    required this.itemLabelBuilder,
    required this.onChanged,
    required this.hintText,
    this.selectedValue,
    this.prefixIcon,
    this.focusNode,
    super.key,
  });

  final List<T> items;
  final String Function(T item) itemLabelBuilder;
  final ValueChanged<T> onChanged;
  final String hintText;
  final T? selectedValue;
  final Widget? prefixIcon;
  final FocusNode? focusNode;

  static const _padding = EdgeInsets.symmetric(horizontal: 12, vertical: 12);

  @override
  Widget build(BuildContext context) {
    final theme = AppFieldTheme.order;
    return ListenableBuilder(
      listenable: focusNode ?? Listenable.merge(const []),
      builder: (_, _) => InputDecorator(
        isFocused: focusNode?.hasFocus ?? false,
        isEmpty: selectedValue == null,
        // The dense dropdown is 24 tall, not a text line's ~16: less
        // padding keeps it at the text fields' 48.
        decoration: theme
            .decoration(
              prefixIcon: prefixIcon,
              prefixIconConstraints: const BoxConstraints(minWidth: 36),
            )
            .copyWith(contentPadding: _padding),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<T>(
            focusNode: focusNode,
            value: selectedValue,
            isDense: true,
            isExpanded: true,
            hint: Text(
              hintText,
              style: theme.textStyle.copyWith(color: Colors.grey.shade500),
            ),
            icon: Icon(
              Icons.keyboard_arrow_down_outlined,
              size: 18,
              color: AppColors.grey600,
            ),
            style: theme.textStyle,
            focusColor: Colors.transparent,
            borderRadius: BorderRadius.circular(theme.radius),
            dropdownColor: Colors.white,
            items: [
              for (final item in items)
                DropdownMenuItem(
                  value: item,
                  child: Text(itemLabelBuilder(item)),
                ),
            ],
            onChanged: (value) {
              if (value != null) onChanged(value);
            },
          ),
        ),
      ),
    );
  }
}
