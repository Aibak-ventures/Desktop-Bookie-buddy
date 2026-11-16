import 'package:bookie_buddy_web/core/theme/app_borders.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// The look of an input field, shared by different kinds of fields.
class AppFieldTheme {
  const AppFieldTheme({
    required this.radius,
    required this.borderColor,
    required this.focusedBorderColor,
    required this.errorColor,
    required this.textStyle,
    required this.hintStyle,
    this.labelStyle,
    this.errorStyle,
    this.fillColor,
    this.disabledFillColor,
    this.contentPadding,
    this.isDense = false,
  });

  /// The default look of the app's fields.
  static final standard = AppFieldTheme(
    radius: 5,
    borderColor: AppColors.grey400,
    focusedBorderColor: Colors.black,
    errorColor: AppColors.redTomato,
    textStyle: TextStyle(
      color: AppColors.grey600,
      fontWeight: FontWeight.w500,
      fontSize: 14,
    ),
    hintStyle: const TextStyle(
      color: AppColors.grey,
      fontWeight: FontWeight.w500,
      fontSize: 14,
    ),
    labelStyle: const TextStyle(
      color: AppColors.grey,
      fontWeight: FontWeight.w500,
    ),
  );

  /// The create and edit order forms.
  static final order = AppFieldTheme(
    radius: AppBorders.buttonRadius,
    borderColor: AppColors.grey300,
    focusedBorderColor: AppColors.purple,
    errorColor: Colors.red.shade400,
    textStyle: const TextStyle(
      fontSize: 13,
      height: 1.2,
      color: Colors.black87,
    ),
    hintStyle: TextStyle(fontSize: 13, height: 1.2, color: AppColors.grey400),
    errorStyle: TextStyle(
      fontSize: 11,
      color: Colors.red.shade600,
      fontWeight: FontWeight.w500,
    ),
    fillColor: Colors.white,
    disabledFillColor: AppColors.grey100,
    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
    isDense: true,
  );

  final double radius;
  final Color borderColor;
  final Color focusedBorderColor;
  final Color errorColor;
  final TextStyle textStyle;
  final TextStyle hintStyle;
  final TextStyle? labelStyle;
  final TextStyle? errorStyle;
  final Color? fillColor;
  final Color? disabledFillColor;

  /// Sets the field's height; [isDense] makes Flutter use it exactly.
  final EdgeInsetsGeometry? contentPadding;
  final bool isDense;

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(radius),
    borderSide: BorderSide(color: color),
  );

  /// This look as an [InputDecorationTheme], for widgets that take one
  /// (e.g. `DropdownMenu`); [decoration] builds on it.
  InputDecorationTheme get inputDecorationTheme => InputDecorationTheme(
    isDense: isDense,
    contentPadding: contentPadding,
    filled: fillColor != null,
    fillColor: fillColor,
    hintStyle: hintStyle,
    labelStyle: labelStyle,
    errorStyle: errorStyle,
    hoverColor: AppColors.grey50,
    border: _border(borderColor),
    enabledBorder: _border(borderColor),
    disabledBorder: _border(borderColor),
    focusedBorder: _border(focusedBorderColor),
    errorBorder: _border(errorColor),
    focusedErrorBorder: _border(errorColor),
  );

  InputDecoration decoration({
    String? labelText,
    String? hintText,
    String? errorText,
    Widget? prefixIcon,
    BoxConstraints? prefixIconConstraints,
    Widget? suffixIcon,
    bool enabled = true,
  }) => InputDecoration(
    labelText: labelText,
    hintText: hintText,
    errorText: errorText,
    prefixIcon: prefixIcon,
    prefixIconConstraints: prefixIconConstraints,
    suffixIcon: suffixIcon,
    enabled: enabled,
    fillColor: enabled ? fillColor : disabledFillColor,
  ).applyDefaults(inputDecorationTheme);
}
