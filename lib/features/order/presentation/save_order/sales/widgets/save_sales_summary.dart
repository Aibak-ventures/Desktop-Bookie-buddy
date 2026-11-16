import 'package:bookie_buddy_web/features/order/presentation/save_order/sales/controllers/save_sales_form_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_summary_footer.dart';
import 'package:material_ui/material_ui.dart';

/// The sale's totals in the shared [OrderSummaryFooter].
class SaveSalesSummary extends StatelessWidget {
  const SaveSalesSummary({
    required this.form,
    required this.onConfirm,
    this.confirmFocusNode,
    super.key,
  });

  final SaveSalesFormController form;
  final VoidCallback onConfirm;

  /// See [OrderSummaryFooter.confirmFocusNode].
  final FocusNode? confirmFocusNode;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: form,
    builder: (_, _) => OrderSummaryFooter(
      total: form.payableTotal,
      confirmLabel: form.isEdit ? 'Update Sale' : 'Confirm Sales',
      onConfirm: onConfirm,
      confirmFocusNode: confirmFocusNode,
      fields: [
        OrderSummaryFooter.row('Product total', form.cart.productTotal),

        if (form.discountAmount > 0)
          OrderSummaryFooter.discount(form.discountAmount),

        for (final tax in form.taxSummary.appliedTaxes)
          OrderSummaryFooter.row(tax.formattedTaxLabel, tax.amount.round()),

        OrderSummaryFooter.totalRow(form.payableTotal),
      ],
    ),
  );
}
