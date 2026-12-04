import 'package:bookie_buddy_shared/core/core/common/utils/date_time_pattern_extensions.dart';
import 'package:bookie_buddy_web/core/common/widgets/keyboard_navigable_date_picker.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_picker_field.dart';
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
    this.initialDate,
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

  /// The day the picker opens on, when [value] itself may not be picked
  /// (e.g. a saved date outside [firstDate]–[lastDate]). Without it, the
  /// picker opens on [value] and also allows [value] when it's before
  /// [firstDate], so an older saved date still opens.
  final DateTime? initialDate;
  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;
  final bool autofocus;

  Future<void> _pick(BuildContext context) async {
    final initial = initialDate;
    final picked = await showKeyboardDatePicker(
      context: context,
      initialDate: initial ?? value,
      firstDate: initial == null && value.isBefore(firstDate)
          ? value
          : firstDate,
      lastDate: lastDate,
      selectedColor: AppColors.purple,
    );
    if (picked != null) onChanged(picked);
  }

  @override
  Widget build(BuildContext context) => OrderPickerField(
    label: label,
    text: value.uiFormat(),
    icon: Icons.calendar_today_outlined,
    onPick: () => _pick(context),
    focusNode: focusNode,
    nextFocusNode: nextFocusNode,
    autofocus: autofocus,
  );
}
