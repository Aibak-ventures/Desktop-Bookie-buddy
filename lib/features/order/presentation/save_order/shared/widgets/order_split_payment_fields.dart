import 'package:bookie_buddy_shared/core/core/constants/enums/account_type_enum.dart';
import 'package:bookie_buddy_web/features/accounts/presentation/common/widgets/account_selection_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_split_payment_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_form_widgets.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_text_field.dart';
import 'package:material_ui/material_ui.dart';

/// The fields of an order payment: one account, or when split a cash amount
/// and account plus a bank/UPI amount and account.
///
/// The split toggle stays with the caller, since its placement differs per
/// form.
class OrderSplitPaymentFields extends StatelessWidget {
  const OrderSplitPaymentFields({
    required this.payment,
    this.cashAmountLabel = 'Amount (Cash)',
    this.cashAmountHint = 'Enter cash amount',
    this.bankAmountLabel = 'Amount (Bank/UPI)',
    this.bankAmountHint = 'Enter bank/UPI amount',
    this.amountLabel,
    this.amountHint,
    this.amountSuffix,
    this.singleAccountLabel = 'Payment Option',
    this.showAccounts = true,
    this.amountFocusNode,
    this.bankAmountFocusNode,
    this.nextFocusNode,
    super.key,
  });

  final OrderSplitPaymentController payment;

  /// The amount field while split, where it holds the cash part.
  final String cashAmountLabel;
  final String cashAmountHint;

  /// The amount field while split, where it holds the bank/UPI part.
  final String bankAmountLabel;
  final String bankAmountHint;

  /// The amount field while not split. When null, the field shows only while
  /// split (sales); when set, it always shows (booking advance).
  final String? amountLabel;
  final String? amountHint;

  /// Shown at the end of the amount field (e.g. the booking's split menu).
  final Widget? amountSuffix;

  /// The account picker's label while not split.
  final String singleAccountLabel;

  /// Whether the account pickers show (booking: only once there's an amount).
  final bool showAccounts;

  /// Enter moves from the amount to the bank/UPI amount (while it shows),
  /// then to [nextFocusNode].
  final FocusNode? amountFocusNode;
  final FocusNode? bankAmountFocusNode;
  final FocusNode? nextFocusNode;

  /// The bank/UPI amount shows with the split accounts.
  bool get _showsBankAmount => payment.isSplit && showAccounts;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      if (payment.isSplit || amountLabel != null) ...[
        OrderTextField(
          controller: payment.amount,
          label: payment.isSplit ? cashAmountLabel : amountLabel,
          hintText: payment.isSplit ? cashAmountHint : amountHint ?? '',
          digitsOnly: true,
          suffix: amountSuffix,
          focusNode: amountFocusNode,
          // The account picker follows (Tab order) while accounts show.
          nextFocusNode: _showsBankAmount
              ? bankAmountFocusNode
              : showAccounts
              ? null
              : nextFocusNode,
        ),
        if (showAccounts) OrderFormWidgets.standardGap,
      ],
      if (showAccounts) _accounts(),
    ],
  );

  Widget _accounts() {
    if (!payment.isSplit) {
      return AccountSelectionField(
        fieldTheme: .order,
        selectedAccount: payment.singleAccount,
        onChanged: payment.selectSingleAccount,
        initialAccountId: payment.initialAccountIdOf(
          OrderPaymentLegKind.single,
        ),
        label: singleAccountLabel,
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AccountSelectionField(
          fieldTheme: .order,
          selectedAccount: payment.cashAccount,
          onChanged: payment.selectCashAccount,
          initialAccountId: payment.initialAccountIdOf(
            OrderPaymentLegKind.cash,
          ),
          label: 'Cash Account',
          filterType: AccountFilterType.cashOnly,
        ),
        OrderFormWidgets.largeGap,
        OrderTextField(
          controller: payment.bankAmount,
          hintText: bankAmountHint,
          label: bankAmountLabel,
          digitsOnly: true,
          focusNode: bankAmountFocusNode,
          // The bank/UPI account follows.
        ),
        OrderFormWidgets.standardGap,
        AccountSelectionField(
          fieldTheme: .order,
          selectedAccount: payment.bankAccount,
          onChanged: payment.selectBankAccount,
          initialAccountId: payment.initialAccountIdOf(
            OrderPaymentLegKind.bank,
          ),
          label: 'Bank/UPI Account',
          filterType: AccountFilterType.bankOnly,
          width: double.infinity,
        ),
      ],
    );
  }
}
