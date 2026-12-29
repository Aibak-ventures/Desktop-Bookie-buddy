import 'package:bookie_buddy_web/core/theme/app_field_theme.dart';
import 'package:bookie_buddy_web/utils/extensions/context_extensions.dart';
import 'package:bookie_buddy_web/utils/formatters/text_formatters.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// The standard text input of the order forms: an optional label above an
/// [AppFieldTheme.order] field.
class OrderTextField extends StatelessWidget {
  const OrderTextField({
    required this.controller,
    required this.hintText,
    this.label,
    this.errorText,
    this.prefixIcon,
    this.suffix,
    this.digitsOnly = false,
    this.decimalPlaces = 0,
    this.upperCase = false,
    this.maxLines = 1,
    this.enabled = true,
    this.focusNode,
    this.nextFocusNode,
    super.key,
  });

  final TextEditingController controller;
  final String hintText;
  final String? label;
  final String? errorText;
  final IconData? prefixIcon;
  final Widget? suffix;

  /// Number keyboard, and only digits can be typed.
  final bool digitsOnly;

  /// With [digitsOnly]: how many digits may follow a decimal point
  /// (0 for whole numbers only).
  final int decimalPlaces;

  /// Upper-cases the text as it is typed (e.g. GSTIN).
  final bool upperCase;

  /// More than 1 makes a multi-line box (e.g. notes); Enter adds a line,
  /// unless [nextFocusNode] is set: then Enter moves on, as the old notes
  /// field did.
  final int maxLines;
  final bool enabled;
  final FocusNode? focusNode;

  /// Receives focus when the user presses "next" on the keyboard.
  final FocusNode? nextFocusNode;

  /// Enter adds a line instead of moving on.
  bool get _entersNewLine => maxLines > 1 && nextFocusNode == null;

  void _onEditingComplete() => nextFocusNode != null
      ? nextFocusNode!.requestFocus()
      : focusNode?.nextFocus();

  @override
  Widget build(BuildContext context) {
    final theme = AppFieldTheme.order;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null && label!.isNotEmpty) ...[
          Text(label!, style: const TextStyle(fontSize: 11)),
          const SizedBox(height: 4),
        ],
        TextField(
          controller: controller,
          focusNode: focusNode,
          enabled: enabled,
          maxLines: maxLines,
          minLines: maxLines,
          keyboardType: digitsOnly
              ? TextInputType.numberWithOptions(decimal: decimalPlaces > 0)
              : _entersNewLine
              ? TextInputType.multiline
              : TextInputType.text,
          textCapitalization: upperCase
              ? TextCapitalization.characters
              : TextCapitalization.none,
          inputFormatters: !digitsOnly
              ? (upperCase ? [UpperCaseTextFormatter()] : null)
              : decimalPlaces > 0
              ? [
                  FilteringTextInputFormatter.allow(
                    RegExp('^\\d*\\.?\\d{0,$decimalPlaces}'),
                  ),
                ]
              : [FilteringTextInputFormatter.digitsOnly],
          textInputAction: _entersNewLine
              ? TextInputAction.newline
              : nextFocusNode != null
              ? TextInputAction.next
              : TextInputAction.done,
          onEditingComplete: _entersNewLine ? null : _onEditingComplete,
          onTapOutside: (_) => context.hideKeyboard(),
          style: enabled
              ? theme.textStyle
              : theme.textStyle.copyWith(color: Colors.grey.shade500),
          decoration: theme.decoration(
            hintText: hintText,
            errorText: errorText,
            enabled: enabled,
            suffixIcon: suffix,
            prefixIcon: prefixIcon == null
                ? null
                : Icon(
                    prefixIcon,
                    size: 16,
                    color: errorText != null ? theme.errorColor : Colors.grey,
                  ),
            prefixIconConstraints: const BoxConstraints(minWidth: 36),
          ),
        ),
      ],
    );
  }
}
