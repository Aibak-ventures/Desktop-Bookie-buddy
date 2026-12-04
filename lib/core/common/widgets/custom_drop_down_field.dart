import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/core/theme/app_field_theme.dart';
import 'package:bookie_buddy_web/utils/extensions/context_extensions.dart';
import 'package:material_ui/material_ui.dart';

class CustomDropDownField<T> extends StatelessWidget {
  final TextEditingController? controller;
  final List<T> items;
  final String Function(T item)? itemLabelBuilder;
  final void Function(T? newValue) onChanged;
  final Widget? prefixIcon;
  final T? selectedValue;
  final String hintText;
  final String? label;
  final EdgeInsetsGeometry? contentPadding;
  final double? menuHeight;
  final InputDecorationTheme? inputDecorationTheme;
  final double? width;
  final bool enableFilter;
  final bool enabled;

  /// Matches the dropdown to a field theme (e.g. [AppFieldTheme.order]): the
  /// field's border, fill, text and height, and a menu in the same style.
  /// Without it, the app's dropdown theme is used.
  final AppFieldTheme? fieldTheme;

  /// Fills the available width (instead of [width]).
  final bool expand;

  const CustomDropDownField({
    super.key,
    this.controller,
    required this.hintText,
    required this.onChanged,
    required this.items,
    required this.itemLabelBuilder,
    this.prefixIcon,
    this.selectedValue,
    this.contentPadding = const EdgeInsets.symmetric(
      horizontal: 12,
      vertical: 8,
    ),
    this.menuHeight,
    this.inputDecorationTheme,
    this.label,
    this.width,
    this.enableFilter = false,
    this.enabled = true,
    this.fieldTheme,
    this.expand = false,
  });

  CustomDropDownField.order({
    super.key,
    this.controller,
    required this.hintText,
    required this.onChanged,
    required this.items,
    required this.itemLabelBuilder,
    this.prefixIcon,
    this.selectedValue,
    this.menuHeight,
    this.label,
    this.width,
    this.enableFilter = false,
    this.enabled = true,
    this.expand = true,
  }) : this.fieldTheme = AppFieldTheme.order,
       this.inputDecorationTheme = null,
       this.contentPadding = null;

  /// The field for a [fieldTheme]. Its icon boxes match a text field's
  /// (36 px wide): `DropdownMenu` otherwise gives the leading icon and the
  /// arrow button 48 × 48, which makes it taller than the text fields.
  static InputDecorationTheme _decorationTheme(AppFieldTheme theme) =>
      theme.inputDecorationTheme.copyWith(
        prefixIconConstraints: const BoxConstraints(minWidth: 36),
        suffixIconConstraints: const BoxConstraints(
          minWidth: 36,
          minHeight: 36,
        ),
      );

  /// The open menu for a [fieldTheme]: white, rounded like the field.
  static MenuStyle _menuStyle(AppFieldTheme theme) => MenuStyle(
    backgroundColor: const WidgetStatePropertyAll(Colors.white),
    surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
    elevation: const WidgetStatePropertyAll(4),
    shape: WidgetStatePropertyAll(
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(theme.radius)),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final theme = fieldTheme;
    final menu = DropdownMenu<T>(
      expandedInsets: expand ? EdgeInsets.zero : null,
      textStyle: theme?.textStyle,
      menuStyle: theme == null ? null : _menuStyle(theme),
      controller: controller,
      initialSelection: selectedValue,
      onSelected: onChanged,
      menuHeight: menuHeight,
      hintText: hintText,
      // `DropdownMenu` is backed by a real text field, and on desktop/web
      // it focuses (and lets you type into) that field on tap by default —
      // on mobile it doesn't, since tapping always just opens the menu
      // there regardless of focus. Forcing this off for the plain
      // (non-filterable) case makes web match mobile's tap-to-select-only
      // behavior instead of doubling as a free-text input; left on when
      // [enableFilter] is actually turned on, since typing-to-filter needs
      // that same focus to work at all.
      requestFocusOnTap: enableFilter ? null : false,
      filterCallback: !enableFilter
          ? null
          : (entries, filter) {
              final String trimmedFilter = filter.trim().toLowerCase();
              if (trimmedFilter.isEmpty) {
                return entries;
              }

              return entries
                  .where(
                    (entry) =>
                        entry.label.toLowerCase().contains(trimmedFilter),
                  )
                  .toList();
            },
      enableFilter: enableFilter,
      enableSearch: false,
      label: label != null
          ? Text(label!, style: TextStyle(color: AppColors.grey600))
          : null,
      leadingIcon: prefixIcon,
      width: width,
      trailingIcon: Icon(
        Icons.keyboard_arrow_down_outlined,
        color: AppColors.grey600,
        size: theme == null ? null : 18,
      ),
      inputDecorationTheme:
          inputDecorationTheme ??
          (theme == null ? null : _decorationTheme(theme)) ??
          context.theme.dropdownMenuTheme.inputDecorationTheme?.copyWith(
            contentPadding: contentPadding,
          ),
      dropdownMenuEntries: items.map((item) {
        final isSelected = item == selectedValue;
        return DropdownMenuEntry<T>(
          value: item,
          label: itemLabelBuilder?.call(item) ?? item.toString(),
          style: ButtonStyle(
            textStyle: WidgetStateProperty.all(
              TextStyle(fontSize: theme?.textStyle.fontSize ?? 14),
            ),
            overlayColor: WidgetStateProperty.resolveWith((states) {
              return AppColors.purpleLight;
            }),
            padding: WidgetStateProperty.all(
              const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            ),
            foregroundColor: WidgetStateProperty.resolveWith((states) {
              if (isSelected || states.contains(WidgetState.selected)) {
                return AppColors.purple;
              }
              return AppColors.black;
            }),
            backgroundColor: WidgetStateProperty.resolveWith((states) {
              if (isSelected || states.contains(WidgetState.selected)) {
                return AppColors.purpleLight;
              }
              return Colors.transparent;
            }),
          ),
        );
      }).toList(),
    );
    if (theme == null) return menu;
    // The arrow is an IconButton, which Material 3 pads to a 48 px tap
    // target; that would make this field taller than the text fields.
    return IconButtonTheme(
      data: IconButtonThemeData(
        style: IconButton.styleFrom(
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          minimumSize: const Size(32, 32),
          padding: const EdgeInsets.all(6),
        ),
      ),
      child: menu,
    );
  }
}
