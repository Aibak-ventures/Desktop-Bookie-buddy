import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_form_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_summary_footer.dart';
import 'package:material_ui/material_ui.dart';

/// The booking's totals in the shared [OrderSummaryFooter], under both
/// steps of the right panel: the balance left to pay, expandable to the
/// breakdown, and the step's button ([buttonLabel] / [onPressed]).
class SaveBookingSummary extends StatelessWidget {
  const SaveBookingSummary({
    required this.form,
    required this.buttonLabel,
    required this.onPressed,
    this.aboveButton,
    this.buttonFocusNode,
    super.key,
  });

  final SaveBookingFormController form;
  final String buttonLabel;
  final VoidCallback onPressed;

  /// See [OrderSummaryFooter.aboveButton].
  final Widget? aboveButton;

  /// See [OrderSummaryFooter.confirmFocusNode].
  final FocusNode? buttonFocusNode;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: form,
    builder: (_, _) {
      final days = form.schedule.effectiveRentalDays;
      final charges = form.charges.total;
      final paid = form.paidAmount;
      return OrderSummaryFooter(
        total: form.balance,
        totalLabel: days > 1 ? 'Total ($days days)' : 'Total amount',
        confirmLabel: buttonLabel,
        onConfirm: onPressed,
        aboveButton: aboveButton,
        confirmFocusNode: buttonFocusNode,
        fields: [
          OrderSummaryFooter.row('Product total', form.productTotal),
          if (charges > 0)
            OrderSummaryFooter.row('Additional charges', charges),
          if (form.discountAmount > 0)
            OrderSummaryFooter.discount(form.discountAmount),
          for (final tax in form.taxSummary.appliedTaxes)
            OrderSummaryFooter.row(tax.formattedTaxLabel, tax.amount.round()),
          OrderSummaryFooter.totalRow(form.payableTotal),
          if (paid > 0) OrderSummaryFooter.paid(paid),
        ],
      );
    },
  );
}
