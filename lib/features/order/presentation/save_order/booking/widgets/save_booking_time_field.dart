import 'package:bookie_buddy_web/core/common/entities/clock_time_entity/clock_time_entity.dart';
import 'package:bookie_buddy_web/core/common/widgets/keyboard_navigable_time_picker.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_picker_field.dart';
import 'package:bookie_buddy_web/utils/extensions/clock_time_extensions.dart';
import 'package:bookie_buddy_web/utils/extensions/context_extensions.dart';
import 'package:material_ui/material_ui.dart';

/// A pickup/return time field: shows [value] (or `--:--`); a click or Enter
/// opens the keyboard time picker (at [value], else now). [onChanged]
/// applies the pick and returns a message to show as an error, if any.
class SaveBookingTimeField extends StatelessWidget {
  const SaveBookingTimeField({
    required this.label,
    required this.value,
    required this.onChanged,
    this.focusNode,
    this.nextFocusNode,
    super.key,
  });

  final String label;
  final ClockTimeEntity? value;
  final String? Function(ClockTimeEntity time) onChanged;
  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;

  Future<void> _pick(BuildContext context) async {
    final picked = await showKeyboardTimePicker(
      context: context,
      initialTime: value?.timeOfDay ?? TimeOfDay.now(),
      selectedColor: AppColors.purple,
    );
    if (picked == null || !context.mounted) return;
    final message = onChanged(picked.clockTime);
    if (message != null) context.showSnackBar(message, isError: true);
  }

  @override
  Widget build(BuildContext context) => OrderPickerField(
    label: label,
    text: value?.timeOfDay.format(context) ?? '--:--',
    onPick: () => _pick(context),
    focusNode: focusNode,
    nextFocusNode: nextFocusNode,
  );
}
