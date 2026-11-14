import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_text_field.dart';
import 'package:bookie_buddy_web/utils/extensions/string_extensions.dart';
import 'package:material_ui/material_ui.dart';

/// The discount field of an order form, bound to [controller].
///
/// With [onPercentageChanged] (booking) a menu on the right switches between
/// an amount and a percentage of [base], and the input shows the other
/// form's equivalent ("≈ ₹N" / "≈ N%"). Without it (sales) it's a plain
/// amount field.
///
/// The caller rebuilds it when [isPercentage] or [base] change.
class OrderDiscountField extends StatelessWidget {
  const OrderDiscountField({
    required this.controller,
    this.errorText,
    this.isPercentage = false,
    this.onPercentageChanged,
    this.base = 0,
    this.focusNode,
    this.nextFocusNode,
    super.key,
  });

  final TextEditingController controller;
  final String? errorText;
  final bool isPercentage;
  final ValueChanged<bool>? onPercentageChanged;

  /// What a percentage is taken from.
  final int base;
  final FocusNode? focusNode;

  /// Focused on Enter.
  final FocusNode? nextFocusNode;

  @override
  Widget build(BuildContext context) {
    final label = isPercentage ? 'Discount %' : 'Discount amount';
    final field = OrderTextField(
      controller: controller,
      hintText: label,
      label: label,
      digitsOnly: true,
      errorText: errorText,
      focusNode: focusNode,
      nextFocusNode: nextFocusNode,
      suffix: onPercentageChanged == null ? null : _equivalent,
    );
    final onChanged = onPercentageChanged;
    if (onChanged == null) return field;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      spacing: 8,
      children: [
        Expanded(child: field),
        PopupMenuButton<bool>(
          icon: Icon(Icons.more_vert, color: Colors.grey.shade600),
          onSelected: onChanged,
          itemBuilder: (_) => [
            for (final (percent, text) in [
              (false, 'Amount (₹)'),
              (true, 'Percentage (%)'),
            ])
              PopupMenuItem(
                value: percent,
                child: Row(
                  spacing: 8,
                  children: [
                    Icon(
                      percent == isPercentage
                          ? Icons.check_circle
                          : Icons.circle_outlined,
                      size: 18,
                      color: percent == isPercentage
                          ? AppColors.purple
                          : Colors.grey,
                    ),
                    Text(text),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }

  /// "≈ ₹N" for a percentage, "≈ N%" for an amount; nothing when empty.
  Widget? get _equivalent {
    final input = controller.text.toIntOrDefault();
    if (input <= 0 || base <= 0) return null;
    final String text;
    if (isPercentage) {
      text = '≈ ₹${(base * input / 100).round()}';
    } else {
      final percent = input / base * 100;
      text =
          '≈ ${percent % 1 == 0 ? percent.round() : percent.toStringAsFixed(1)}%';
    }
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Align(
        widthFactor: 1,
        child: Text(
          text,
          style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
        ),
      ),
    );
  }
}
