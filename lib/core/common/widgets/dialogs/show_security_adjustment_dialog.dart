import 'package:bookie_buddy_shared/core/core/common/utils/refund_availability_calculator.dart';
import 'package:bookie_buddy_shared/core/features/accounts/domain/entities/account_entity/account_entity.dart';
import 'package:bookie_buddy_web/core/common/widgets/custom_snack_bar.dart';
import 'package:bookie_buddy_web/core/common/widgets/custom_textfield.dart';
import 'package:bookie_buddy_web/core/common/widgets/keyboard_navigable_date_picker.dart';
import 'package:bookie_buddy_web/core/constants/enums/security_payment_enums.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/features/accounts/presentation/common/widgets/account_selection_field.dart';
import 'package:bookie_buddy_web/utils/app_input_validators.dart';
import 'package:bookie_buddy_web/utils/extensions/color_extensions.dart';
import 'package:bookie_buddy_web/utils/extensions/context_extensions.dart';
import 'package:bookie_buddy_web/utils/extensions/date_time_extensions.dart';
import 'package:bookie_buddy_web/utils/extensions/number_extensions.dart';
import 'package:bookie_buddy_web/utils/extensions/string_extensions.dart';
import 'package:material_ui/material_ui.dart';

/// Called when the user submits the security adjustment dialog. Return
/// `null` on success, or an error message to show and keep the dialog open.
typedef SecurityAdjustmentSubmitCallback = Future<String?> Function({
  required int amount,
  required SecurityTransactionAction action,
  AccountEntity? account,
  String? note,
  String? paymentDate,
});

/// Dialog for refunding or deducting a booking's security deposit.
///
/// Refunds and deductions each have their own account picker. The deduction
/// picker starts on [defaultDeductionAccountId] (the security payment's
/// account) only while that account is still listed; otherwise the user has
/// to pick one.
void showSecurityAdjustmentDialog({
  required BuildContext context,
  required num balanceAmount,
  DateTime? minPaymentDate,
  int? defaultDeductionAccountId,
  List<PaymentHistoryDateAmount>? paymentHistory,
  required SecurityAdjustmentSubmitCallback onSubmit,
}) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (dialogCtx) => _SecurityAdjustmentDialog(
      balanceAmount: balanceAmount,
      minPaymentDate: minPaymentDate,
      defaultDeductionAccountId: defaultDeductionAccountId,
      paymentHistory: paymentHistory,
      onSubmit: onSubmit,
    ),
  );
}

class _SecurityAdjustmentDialog extends StatefulWidget {
  const _SecurityAdjustmentDialog({
    required this.balanceAmount,
    required this.minPaymentDate,
    required this.defaultDeductionAccountId,
    required this.paymentHistory,
    required this.onSubmit,
  });

  final num balanceAmount;
  final DateTime? minPaymentDate;
  final int? defaultDeductionAccountId;
  final List<PaymentHistoryDateAmount>? paymentHistory;
  final SecurityAdjustmentSubmitCallback onSubmit;

  @override
  State<_SecurityAdjustmentDialog> createState() =>
      _SecurityAdjustmentDialogState();
}

class _SecurityAdjustmentDialogState extends State<_SecurityAdjustmentDialog> {
  late final TextEditingController textController = TextEditingController();
  late final TextEditingController noteController = TextEditingController();
  late final ValueNotifier<bool> isLoading = ValueNotifier(false);
  late final ValueNotifier<SecurityTransactionAction> actionNotifier =
      ValueNotifier(SecurityTransactionAction.refund);
  late final ValueNotifier<AccountEntity?> selectedAccountNotifier =
      ValueNotifier(null);
  late final ValueNotifier<AccountEntity?> deductionAccountNotifier =
      ValueNotifier(null);
  late final ValueNotifier<DateTime> paymentDateNotifier = ValueNotifier(
    DateTime.now(),
  );

  @override
  void dispose() {
    textController.dispose();
    noteController.dispose();
    isLoading.dispose();
    actionNotifier.dispose();
    selectedAccountNotifier.dispose();
    deductionAccountNotifier.dispose();
    paymentDateNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final num balanceAmount = widget.balanceAmount;
    final DateTime? minPaymentDate = widget.minPaymentDate;
    final List<PaymentHistoryDateAmount>? paymentHistory =
        widget.paymentHistory;
    final SecurityAdjustmentSubmitCallback onSubmit = widget.onSubmit;
    final dialogCtx = context;

    return ValueListenableBuilder<SecurityTransactionAction>(
      valueListenable: actionNotifier,
      builder: (context, action, _) {
        final isDeduction = action.isDeduction;
        final accentColor = isDeduction ? AppColors.red : AppColors.purple;

        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Column(
            spacing: 8,
            children: [
              Container(
                padding: 20.padding,
                decoration: BoxDecoration(
                  color: accentColor.lighten(0.75),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.currency_rupee, size: 48, color: accentColor),
              ),
              const Text(
                'Security Refund',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
              ),
              Text(
                'Pending: ${balanceAmount.toCurrency()}',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w500,
                ),
              ),
              if (!isDeduction)
                ValueListenableBuilder<DateTime>(
                  valueListenable: paymentDateNotifier,
                  builder: (context, paymentDate, _) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.calendar_month,
                          size: 14,
                          color: Colors.grey.shade500,
                        ),
                        const SizedBox(width: 4),
                        InkWell(
                          focusColor: AppColors.purple,
                          onTap: () async {
                            final now = DateTime.now();
                            // The earliest sensible refund date is when the
                            // security payment was actually made, not
                            // minPaymentDate — same rule as showAddPaymentDialog.
                            final earliestPaymentDate =
                                (paymentHistory?.isNotEmpty ?? false)
                                ? paymentHistory!
                                      .map((e) => e.date)
                                      .reduce((a, b) => a.isBefore(b) ? a : b)
                                : minPaymentDate;
                            final firstDate =
                                earliestPaymentDate != null &&
                                    !earliestPaymentDate.isAfter(now)
                                ? earliestPaymentDate
                                : DateTime(now.year - 5);
                            final initialDate = paymentDate.isBefore(firstDate)
                                ? firstDate
                                : (paymentDate.isAfter(now)
                                      ? now
                                      : paymentDate);
                            final picked = await showKeyboardDatePicker(
                              context: context,
                              initialDate: initialDate,
                              firstDate: firstDate,
                              lastDate: now,
                            );
                            if (picked != null) {
                              paymentDateNotifier.value = picked;
                            }
                          },
                          child: Text.rich(
                            TextSpan(
                              text: 'Refund on ',
                              children: [
                                TextSpan(
                                  text: paymentDate.format(),
                                  style: TextStyle(
                                    color: AppColors.purple,
                                    decoration: TextDecoration.underline,
                                    decorationColor: Colors.grey.shade400,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(Icons.edit, size: 14, color: AppColors.purple),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          content: SizedBox(
            width: context.isMobile ? null : 450,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RadioGroup<SecurityTransactionAction>(
                  groupValue: action,
                  onChanged: (value) => actionNotifier.value = value!,
                  child: Row(
                    children: [
                      Expanded(
                        child: RadioListTile<SecurityTransactionAction>(
                          contentPadding: EdgeInsets.zero,
                          dense: true,
                          title: Text(
                            SecurityTransactionAction.refund.label,
                            style: const TextStyle(fontSize: 13),
                          ),
                          value: SecurityTransactionAction.refund,
                        ),
                      ),
                      Expanded(
                        child: RadioListTile<SecurityTransactionAction>(
                          contentPadding: EdgeInsets.zero,
                          dense: true,
                          title: Text(
                            SecurityTransactionAction.deduction.label,
                            style: const TextStyle(fontSize: 13),
                          ),
                          value: SecurityTransactionAction.deduction,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Amount',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                CustomTextField(
                  hintText: 'Enter amount',
                  controller: textController,
                  autofocus: true,
                  validator: AppInputValidators.amount,
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 20),
                // Both pickers stay mounted so each keeps its own selection
                // while the user switches between refund and deduction.
                Visibility(
                  visible: !isDeduction,
                  maintainState: true,
                  child: ValueListenableBuilder<AccountEntity?>(
                    valueListenable: selectedAccountNotifier,
                    builder: (context, selectedAccount, _) =>
                        AccountSelectionField(
                          selectedAccount: selectedAccount,
                          onChanged: (account) =>
                              selectedAccountNotifier.value = account,
                          label: 'Refund Account',
                        ),
                  ),
                ),
                Visibility(
                  visible: isDeduction,
                  maintainState: true,
                  child: ValueListenableBuilder<AccountEntity?>(
                    valueListenable: deductionAccountNotifier,
                    builder: (context, deductionAccount, _) =>
                        AccountSelectionField(
                          selectedAccount: deductionAccount,
                          initialAccountId: widget.defaultDeductionAccountId,
                          fallbackToDefaultAccount: false,
                          onChanged: (account) =>
                              deductionAccountNotifier.value = account,
                          label: 'Deduction Account',
                        ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Note',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                CustomTextField(
                  hintText: 'Note (optional)',
                  controller: noteController,
                  validator: (_) => null,
                ),
              ],
            ),
          ),
          actionsPadding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
          actions: [
            OutlinedButton(
              onPressed: () {
                dialogCtx.pop();
              },
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 14,
                ),
                side: BorderSide(color: Colors.grey.shade400),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Cancel',
                style: TextStyle(fontSize: 14, color: Colors.black87),
              ),
            ),
            ValueListenableBuilder<bool>(
              valueListenable: isLoading,
              builder: (btnContext, loading, child) => ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: loading ? Colors.grey : accentColor,
                ),
                onPressed: loading
                    ? null
                    : () async {
                        final amount = int.tryParse(textController.text);

                        if (amount == null || amount <= 0) {
                          CustomSnackBar(
                            title: 'Invalid Input',
                            message: 'Please enter a valid amount.',
                          );
                          return;
                        }

                        if (amount > balanceAmount) {
                          CustomSnackBar(
                            title: 'Exceeded Pending Amount',
                            message:
                                'You cannot ${isDeduction ? 'deduct' : 'refund'} more than ₹$balanceAmount.',
                          );
                          return;
                        }

                        final selectedDate = paymentDateNotifier.value;

                        if (!isDeduction && paymentHistory != null) {
                          final availableForDate =
                              RefundAvailabilityCalculator.totalPaidUpToDate(
                                history: paymentHistory,
                                date: selectedDate,
                              );
                          if (amount > availableForDate) {
                            final reason =
                                RefundAvailabilityCalculator.classifyUnavailability(
                                  history: paymentHistory,
                                  date: selectedDate,
                                );
                            final refundMessage = RefundUnavailableMessage(
                              reason: reason,
                              date: selectedDate,
                              availableForDate: availableForDate,
                              requestedAmount: amount,
                              formatDate: (date) => date.format(),
                              formatAmount: (amount) => amount.toCurrency(),
                            );
                            context.showSnackBar(
                              refundMessage.message,
                              isError: refundMessage.isError,
                              title: refundMessage.title,
                            );
                            return;
                          }
                        }

                        final selectedAccount = isDeduction
                            ? deductionAccountNotifier.value
                            : selectedAccountNotifier.value;

                        if (selectedAccount == null) {
                          context.showSnackBar(
                            isDeduction
                                ? 'Please select a deduction account'
                                : 'Please select a refund account',
                            isError: true,
                          );
                          return;
                        }

                        isLoading.value = true;

                        try {
                          final sameDayPaymentBuffer =
                              !isDeduction && paymentHistory != null
                              ? RefundAvailabilityCalculator.safeRefundTimestampForDate(
                                  history: paymentHistory,
                                  date: selectedDate,
                                )
                              : null;
                          final refundDateString = selectedDate
                              .format()
                              .appendTimeToDate(
                                time: sameDayPaymentBuffer != null
                                    ? TimeOfDay.fromDateTime(
                                        sameDayPaymentBuffer,
                                      )
                                    : null,
                              );

                          final error = await onSubmit(
                            amount: amount,
                            action: action,
                            account: selectedAccount,
                            note: noteController.text.isEmpty
                                ? null
                                : noteController.text,
                            paymentDate: isDeduction ? null : refundDateString,
                          );

                          if (error == null) {
                            if (dialogCtx.mounted) {
                              dialogCtx.pop();
                              context.showSnackBar(
                                isDeduction
                                    ? 'Deduction added successfully'
                                    : 'Refund added successfully',
                              );
                            }
                          } else {
                            CustomSnackBar(title: 'Error', message: error);
                            if (mounted) isLoading.value = false;
                          }
                        } catch (e) {
                          if (dialogCtx.mounted) {
                            CustomSnackBar(
                              message: 'Failed to submit. Please try again.',
                            );
                            if (mounted) isLoading.value = false;
                          }
                        }
                      },
                child: loading
                    ? Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            'Processing...',
                            style: TextStyle(
                              fontSize: 14,
                              color: AppColors.white,
                            ),
                          ),
                        ],
                      )
                    : Text(
                        isDeduction ? 'Add Deduction' : 'Add Refund',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
            ),
          ],
        );
      },
    );
  }
}
