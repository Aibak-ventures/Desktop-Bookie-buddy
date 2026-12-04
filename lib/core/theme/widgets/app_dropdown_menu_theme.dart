import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/utils/extensions/color_extensions.dart';
import 'package:bookie_buddy_web/utils/extensions/number_extensions.dart';
import 'package:material_ui/material_ui.dart';

class AppDropdownMenuTheme {
  static const double _fontSize = 14;
  static final lightTheme = DropdownMenuThemeData(
    textStyle: TextStyle(color: AppColors.black, fontSize: _fontSize - 2),
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: const TextStyle(
        color: AppColors.grey,
        fontWeight: FontWeight.w500,
        fontSize: _fontSize,
      ),
      labelStyle: const TextStyle(
        color: AppColors.black,
        fontWeight: FontWeight.w500,
        fontSize: _fontSize,
      ),
      errorStyle: TextStyle(
        color: AppColors.red,
        fontWeight: FontWeight.w500,
        fontSize: _fontSize,
      ),
      prefixIconColor: AppColors.purple.lighten(0.2),
      focusedBorder: _borderBuilder()
        ..borderSide.copyWith(color: AppColors.blackShade),
      enabledBorder: _borderBuilder(),
      border: _borderBuilder(),
    ),
    menuStyle: MenuStyle(
      padding: WidgetStateProperty.all(const EdgeInsets.all(10)),
      backgroundColor: WidgetStateProperty.all(AppColors.white),
      surfaceTintColor: WidgetStateProperty.all(AppColors.white),
    ),
  );

  static OutlineInputBorder _borderBuilder() {
    return OutlineInputBorder(
      borderRadius: 5.radiusBorder,
      borderSide: BorderSide(color: AppColors.grey400),
    );
  }
}
