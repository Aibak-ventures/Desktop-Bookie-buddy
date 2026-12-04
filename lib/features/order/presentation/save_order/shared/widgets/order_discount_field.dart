import 'package:bookie_buddy_shared/core/utils/extensions/string_extensions.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_discount_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_text_field.dart';
import 'package:material_ui/material_ui.dart';

/// The discount field of every order form, bound to [controller].
///
/// A menu on the right switches between an amount (whole ₹) and a
/// percentage (up to 2 decimals) of the controller's base; the input shows
/// the other form's equivalent ("≈ ₹N" / "≈ N%"). Rebuilds itself as the
/// controller changes.
class OrderDiscountField extends StatelessWidget {
  const OrderDiscountField({
    required this.controller,
    this.errorText,
    this.focusNode,
    this.nextFocusNode,
    super.key,
  });

  final OrderDiscountController controller;
  final String? errorText;
  final FocusNode? focusNode;

  /// Focused on Enter.
  final FocusNode? nextFocusNode;

  @override
  Widget build(BuildContext context) =>
      ListenableBuilder(listenable: controller, builder: (_, _) => _build());

  Widget _build() {
    final isPercentage = controller.isPercentage;
    final label = isPercentage ? 'Discount %' : 'Discount amount';
    final field = OrderTextField(
      controller: controller,
      hintText: label,
      label: label,
      digitsOnly: true,
      // A percentage may have decimals (e.g. 12.5%); an amount is whole ₹.
      decimalPlaces: isPercentage ? 2 : 0,
      errorText: errorText,
      focusNode: focusNode,
      nextFocusNode: nextFocusNode,
      suffix: _equivalent,
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      spacing: 8,
      children: [
        Expanded(child: field),
        PopupMenuButton<bool>(
          icon: Icon(Icons.more_vert, color: Colors.grey.shade600),
          onSelected: controller.setPercentage,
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
                      percent == controller.isPercentage
                          ? Icons.check_circle
                          : Icons.circle_outlined,
                      size: 18,
                      color: percent == controller.isPercentage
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
    final input = controller.text.toDoubleOrDefault();
    final base = controller.base;
    if (input <= 0 || base <= 0) return null;
    final String text;
    if (controller.isPercentage) {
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
