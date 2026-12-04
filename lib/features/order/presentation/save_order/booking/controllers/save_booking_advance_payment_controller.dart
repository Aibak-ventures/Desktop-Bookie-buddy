import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_split_payment_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';

/// A booking's advance: an optional amount typed by the user, at most the
/// booking total, from one account or split between cash and bank/UPI.
///
/// Splitting keeps the typed amount as the cash part; merging adds the bank
/// part back into it.
///
/// Booking edit never resends the advance (payments are managed separately
/// on a saved booking), so there is no edit prefill here.
class SaveBookingAdvancePaymentController extends OrderSplitPaymentController {
  SaveBookingAdvancePaymentController({required this.maxAmount});

  /// The booking's payable total — the advance can't be more than this.
  final int Function() maxAmount;

  @override
  int get total => isSplit ? enteredAmount + enteredBankAmount : enteredAmount;

  @override
  void onSplitChanged(bool split) {
    if (split) return;
    final merged = enteredAmount + enteredBankAmount;
    amount.text = merged > 0 ? '$merged' : '';
    bankAmount.clear();
  }

  @override
  List<OrderFieldError> validate() {
    // The advance is optional.
    if (total <= 0) return const [];
    return [
      if (total > maxAmount())
        paymentError('Advance amount cannot be greater than total amount'),
      if (!isSplit && accountIdOf(OrderPaymentLegKind.single) == null)
        paymentError('Please select a payment option for advance amount'),
      if (isSplit)
        ...missingSplitAccountErrors(suffix: ' for the advance split'),
    ];
  }
}
