import 'package:bookie_buddy_web/core/common/widgets/keyboard_navigable_date_picker.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/utils/extensions/date_time_extensions.dart';
import 'package:material_ui/material_ui.dart';

/// "Paid on <date> ✎" — opens a picker to change the date.
class PaymentDateLink extends StatelessWidget {
  const PaymentDateLink({
    super.key,
    required this.label,
    required this.date,
    required this.onChanged,
    this.firstDate,
    this.lastDate,
  });

  final String label;
  final DateTime date;
  final ValueChanged<DateTime> onChanged;

  /// Without one, or when it is after the last date, the picker goes back
  /// five years.
  final DateTime? firstDate;

  /// Defaults to now.
  final DateTime? lastDate;

  Future<void> _pick(BuildContext context) async {
    final last = lastDate ?? DateTime.now();
    final earliest = firstDate;
    final first = earliest != null && !earliest.isAfter(last)
        ? earliest
        : DateTime(last.year - 5);
    final picked = await showKeyboardDatePicker(
      context: context,
      // The picker moves a date outside the range to its nearest end.
      initialDate: date,
      firstDate: first,
      lastDate: last,
    );
    if (picked != null && context.mounted) onChanged(picked);
  }

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: () => _pick(context),
    borderRadius: BorderRadius.circular(4),
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 4,
        children: [
          Icon(Icons.calendar_month, size: 14, color: Colors.grey.shade500),
          Flexible(
            child: Text.rich(
              TextSpan(
                text: '$label ',
                children: [
                  TextSpan(
                    text: date.format(),
                    style: TextStyle(
                      color: AppColors.purple,
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.grey.shade400,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
            ),
          ),
          const Icon(Icons.edit, size: 14, color: AppColors.purple),
        ],
      ),
    ),
  );
}
