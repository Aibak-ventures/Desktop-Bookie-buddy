import 'package:bookie_buddy_shared/core/core/common/utils/date_time_pattern_extensions.dart';
import 'package:bookie_buddy_web/core/common/widgets/keyboard_navigable_date_picker.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/core/theme/app_field_theme.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// A date field of the order forms: shows [value]; a click or Enter opens
/// the app's keyboard date picker, reports the pick via [onChanged], then
/// moves focus on. Looks like the old sale/booking date fields.
class OrderDatePickerField extends StatelessWidget {
  const OrderDatePickerField({
    required this.label,
    required this.value,
    required this.onChanged,
    required this.firstDate,
    required this.lastDate,
    this.focusNode,
    this.nextFocusNode,
    this.autofocus = false,
    super.key,
  });

  final String label;
  final DateTime value;
  final ValueChanged<DateTime> onChanged;
  final DateTime firstDate;
  final DateTime lastDate;
  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;
  final bool autofocus;

  /// The old date fields' light fill, so a date reads as a picker.
  static const _fillColor = Color(0xFFF9F9FC);

  Future<void> _pick(BuildContext context) async {
    focusNode?.requestFocus();
    final picked = await showKeyboardDatePicker(
      context: context,
      initialDate: value,
      // Never after the current value, so an older saved date still opens.
      firstDate: value.isBefore(firstDate) ? value : firstDate,
      lastDate: lastDate,
      selectedColor: AppColors.purple,
    );
    if (picked != null) onChanged(picked);
    if (!context.mounted) return;
    nextFocusNode != null
        ? nextFocusNode!.requestFocus()
        : FocusScope.of(context).nextFocus();
  }

  @override
  Widget build(BuildContext context) {
    final theme = AppFieldTheme.order;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Focus(
          focusNode: focusNode,
          autofocus: autofocus,
          onKeyEvent: (_, event) {
            final isEnter =
                event.logicalKey == LogicalKeyboardKey.enter ||
                event.logicalKey == LogicalKeyboardKey.numpadEnter;
            if (event is! KeyDownEvent || !isEnter) {
              return KeyEventResult.ignored;
            }
            _pick(context);
            return KeyEventResult.handled;
          },
          child: InkWell(
            onTap: () => _pick(context),
            borderRadius: BorderRadius.circular(theme.radius),
            child: InputDecorator(
              decoration: theme
                  .decoration(
                    prefixIcon: const Icon(
                      Icons.calendar_today_outlined,
                      size: 16,
                      color: Color(0xFF9A76E8),
                    ),
                    prefixIconConstraints: const BoxConstraints(minWidth: 36),
                    suffixIcon: Icon(
                      Icons.keyboard_arrow_down,
                      size: 18,
                      color: Colors.grey.shade500,
                    ),
                  )
                  .copyWith(fillColor: _fillColor),
              child: Text(
                value.uiFormat(),
                style: theme.textStyle.copyWith(fontWeight: FontWeight.w500),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
