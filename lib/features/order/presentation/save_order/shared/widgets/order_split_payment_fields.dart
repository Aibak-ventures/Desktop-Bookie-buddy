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
///
/// Enter goes down the fields in order: amount → account (or, split, the
/// bank/UPI amount → its account) → [nextFocusNode]. It never stops on
/// [amountSuffix] (e.g. the split menu): only Tab or the mouse reach it.
class OrderSplitPaymentFields extends StatefulWidget {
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

  @override
  State<OrderSplitPaymentFields> createState() =>
      _OrderSplitPaymentFieldsState();
}

class _OrderSplitPaymentFieldsState extends State<OrderSplitPaymentFields> {
  final _singleAccount = FocusNode(debugLabel: 'payment account');
  final _cashAccount = FocusNode(debugLabel: 'cash account');
  final _bankAccount = FocusNode(debugLabel: 'bank/UPI account');

  OrderSplitPaymentController get payment => widget.payment;
  bool get showAccounts => widget.showAccounts;

  /// The bank/UPI amount shows with the split accounts.
  bool get _showsBankAmount => payment.isSplit && showAccounts;

  @override
  void dispose() {
    _singleAccount.dispose();
    _cashAccount.dispose();
    _bankAccount.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      if (payment.isSplit || widget.amountLabel != null) ...[
        OrderTextField(
          controller: payment.amount,
          label: payment.isSplit ? widget.cashAmountLabel : widget.amountLabel,
          hintText: payment.isSplit
              ? widget.cashAmountHint
              : widget.amountHint ?? '',
          digitsOnly: true,
          suffix: widget.amountSuffix,
          focusNode: widget.amountFocusNode,
          // Named, so Enter skips the suffix (the next stop in Tab order).
          nextFocusNode: _showsBankAmount
              ? widget.bankAmountFocusNode
              : showAccounts
              ? _singleAccount
              : widget.nextFocusNode,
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
        label: widget.singleAccountLabel,
        focusNode: _singleAccount,
        nextFocusNode: widget.nextFocusNode,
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
          focusNode: _cashAccount,
          nextFocusNode: widget.bankAmountFocusNode,
          filterType: AccountFilterType.cashOnly,
        ),
        OrderFormWidgets.largeGap,
        OrderTextField(
          controller: payment.bankAmount,
          hintText: widget.bankAmountHint,
          label: widget.bankAmountLabel,
          digitsOnly: true,
          focusNode: widget.bankAmountFocusNode,
          nextFocusNode: _bankAccount,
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
          focusNode: _bankAccount,
          nextFocusNode: widget.nextFocusNode,
          filterType: AccountFilterType.bankOnly,
          width: double.infinity,
        ),
      ],
    );
  }
}
