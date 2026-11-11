import 'package:bookie_buddy_web/core/constants/app_constants.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/core/theme/app_field_theme.dart';
import 'package:bookie_buddy_web/utils/extensions/context_extensions.dart';
import 'package:bookie_buddy_web/utils/extensions/string_extensions.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phone_form_field/phone_form_field.dart';

/// A custom phone number field that wraps the PhoneFormField from the phone_form_field package.
class CustomPhoneNumberField extends StatelessWidget {
  final String? label;
  final String? hintText;
  final bool readOnly;
  final String? initialValue;
  final Function(PhoneNumber)? onChanged;
  final PhoneController? controller;
  final Iterable<String>? autofillHints;
  final TextInputAction? textInputAction;
  final bool isRequired;
  final FocusNode? focusNode;

  /// When provided, pressing the keyboard "next" action moves focus here.
  final FocusNode? nextFocusNode;

  /// Defaults to [AppFieldTheme.standard].
  final AppFieldTheme? theme;

  const CustomPhoneNumberField({
    super.key,
    this.label,
    this.hintText,
    this.readOnly = false,
    this.initialValue = AppConstants.defaultCountryDialCode,
    this.onChanged,
    this.controller,
    this.autofillHints,
    this.textInputAction,
    this.isRequired = true,
    this.focusNode,
    this.nextFocusNode,
    this.theme,
  });

  @override
  Widget build(BuildContext context) {
    final fieldTheme = theme ?? AppFieldTheme.standard;
    return PhoneFormField(
      controller: controller,
      focusNode: focusNode,
      onEditingComplete: nextFocusNode != null
          ? nextFocusNode!.requestFocus
          : null,
      initialValue: controller != null
          ? null
          : initialValue.isNullOrEmpty
          ? null
          : PhoneNumber.parse(initialValue!),
      validator: PhoneValidator.compose([
        if (isRequired) PhoneValidator.required(context),
        PhoneValidator.validMobile(context),
      ]),
      onChanged: (phoneNumber) =>
          onChanged != null ? onChanged!(phoneNumber) : null,
      onTapOutside: (_) => context.hideKeyboard(),
      countryButtonStyle: CountryButtonStyle(
        flagSize: 16,
        showFlag: false,
        padding: fieldTheme.contentPadding == null
            ? null
            : const EdgeInsets.only(left: 12, right: 4),
        textStyle: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: fieldTheme.textStyle.fontSize,
        ),
      ),
      shouldLimitLengthByCountry: true,
      autofillHints: autofillHints,
      textInputAction:
          textInputAction ??
          (nextFocusNode != null ? TextInputAction.next : null),
      countrySelectorNavigator: CountrySelectorNavigator.dialog(
        favorites: const [
          .IN,
          .SA,
          .AE,
          .CA,
          .AU,
          .US,
          .QA,
          .KW,
          .OM,
          .BH,
          .GB,
          .DE,
          .SG,
          .LK,
          .IT,
          .FR,
        ],
        backgroundColor: AppColors.white,
        width: context.screenWidth * 0.4,
        height: context.screenHeight * 0.7,
        noResultMessage: 'No country found with this name or dial code',
        searchBoxTextStyle: const TextStyle(fontWeight: FontWeight.w500),
        searchBoxDecoration: AppFieldTheme.standard.decoration(
          labelText: 'Search Country',
          prefixIcon: const Icon(Icons.search),
        ),
      ),
      cursorColor: AppColors.grey600,
      style: fieldTheme.textStyle,
      readOnly: readOnly,
      decoration: fieldTheme.decoration(
        labelText: label,
        hintText: hintText,
        // Without this, the country button forces a 48px tall field.
        prefixIconConstraints: fieldTheme.isDense
            ? const BoxConstraints()
            : null,
      ),
    );
  }
}
