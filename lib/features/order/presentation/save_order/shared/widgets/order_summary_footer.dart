import 'package:bookie_buddy_web/core/common/widgets/expandable_summary_tile.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_form_widgets.dart';
import 'package:bookie_buddy_web/utils/extensions/color_extensions.dart';
import 'package:bookie_buddy_web/utils/extensions/number_extensions.dart';
import 'package:material_ui/material_ui.dart';

/// The footer of every order form: an expandable total with its breakdown
/// and the confirm button. Each form only supplies the values.
class OrderSummaryFooter extends StatelessWidget {
  const OrderSummaryFooter({
    required this.total,
    required this.fields,
    required this.confirmLabel,
    required this.onConfirm,
    this.totalLabel = 'Total Payable Amount',
    this.subLabel,
    this.aboveButton,
    this.confirmFocusNode,
    super.key,
  });

  /// The amount shown on the collapsed tile.
  final int total;
  final String totalLabel;

  /// A line under the total (e.g. what is already paid).
  final String? subLabel;

  /// The breakdown shown when expanded; build rows with [row], [discount]
  /// and [totalRow] so every form looks the same.
  final List<SummaryField> fields;
  final String confirmLabel;
  final VoidCallback onConfirm;

  /// Shown between the total and the button (e.g. booking's "Add
  /// customization").
  final Widget? aboveButton;

  /// The confirm button's node, so a field's Enter can move to it; Enter
  /// on the button presses it. It shows a purple border while focused.
  final FocusNode? confirmFocusNode;

  static const _totalStyle = TextStyle(
    fontWeight: FontWeight.w600,
    fontSize: 13,
    color: AppColors.darkGrey,
  );

  /// A plain breakdown row.
  static SummaryField row(String label, int amount) =>
      SummaryField(label: label, value: amount.toCurrency());

  /// A horizontal line.
  static SummaryField divider() =>
      SummaryField(label: '', value: '', showDivider: true);

  /// A red, subtracted row.
  static SummaryField discount(int amount, {String label = 'Discount'}) =>
      SummaryField(
        label: label,
        value: '- ${amount.toCurrency()}',
        color: const Color(0xFFD30000),
      );

  /// A green row for what is already paid.
  static SummaryField paid(int amount, {String label = 'Paid'}) => SummaryField(
    label: label,
    value: amount.toCurrency(),
    color: const Color(0xFF1AB000),
  );

  /// The bold last row of the breakdown.
  static SummaryField totalRow(int amount, {String label = 'Total'}) =>
      SummaryField(
        label: label,
        value: amount.toCurrency(),
        labelStyle: _totalStyle,
        valueStyle: _totalStyle.copyWith(fontWeight: FontWeight.w700),
      );

  static final _focusBorder = WidgetStateProperty.resolveWith(
    (states) => states.contains(WidgetState.focused)
        ? const BorderSide(color: AppColors.purple, width: 2)
        : null,
  );

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      boxShadow: [
        BoxShadow(color: AppColors.black.changeOpacity(0.03), blurRadius: 10),
      ],
    ),
    child: Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ExpandableSummaryTile(
            borderColor: AppColors.grey200,
            totalLabel: totalLabel,
            totalValue: total.toCurrency(),
            subLabel: subLabel,
            fields: fields,
          ),
          OrderFormWidgets.standardGap,
          if (aboveButton case final widget?) ...[
            widget,
            OrderFormWidgets.standardGap,
          ],
          SizedBox(
            height: 42,
            child: ElevatedButton(
              onPressed: onConfirm,
              focusNode: confirmFocusNode,
              // Colours come from the app theme; only the shape and the
              // focus border (as the old screens) differ here.
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 0,
              ).copyWith(side: _focusBorder),
              child: Text(
                confirmLabel,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
