import 'package:bookie_buddy_web/features/order/presentation/save_order/sales/controllers/save_sales_payment_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_form_widgets.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_split_payment_fields.dart';
import 'package:material_ui/material_ui.dart';

/// The sale's payment: one account, or a cash + bank/UPI split (menu on the
/// right; hidden when editing, since a saved sale's shape is locked).
class SaveSalesPaymentFields extends StatelessWidget {
  const SaveSalesPaymentFields({
    required this.payment,
    this.amountFocusNode,
    this.bankAmountFocusNode,
    this.nextFocusNode,
    super.key,
  });

  final SaveSalesPaymentController payment;

  /// See [OrderSplitPaymentFields]: Enter moves from the cash amount to the
  /// bank/UPI amount (while split), then to [nextFocusNode].
  final FocusNode? amountFocusNode;
  final FocusNode? bankAmountFocusNode;
  final FocusNode? nextFocusNode;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: payment,
    builder: (context, _) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        OrderFormWidgets.fieldLabel(
          'Payment option',
          trailing: payment.isSplitLocked
              ? null
              : PopupMenuButton<bool>(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  tooltip: 'Payment options',
                  iconSize: 20,
                  icon: const Icon(Icons.more_vert_rounded),
                  onSelected: payment.setSplit,
                  itemBuilder: (_) => [
                    PopupMenuItem(
                      value: !payment.isSplit,
                      child: Text(
                        payment.isSplit
                            ? 'Merge Cash & UPI'
                            : 'Split Cash & UPI',
                      ),
                    ),
                  ],
                ),
        ),
        OrderSplitPaymentFields(
          payment: payment,
          amountFocusNode: amountFocusNode,
          bankAmountFocusNode: bankAmountFocusNode,
          nextFocusNode: nextFocusNode,
        ),
      ],
    ),
  );
}
