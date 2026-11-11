import 'package:bookie_buddy_shared/core/features/accounts/domain/entities/account_entity/account_entity.dart';
import 'package:bookie_buddy_shared/core/utils/extensions/string_extensions.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_form_section.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:material_ui/material_ui.dart';

/// One payment to send: [amount] from [accountId]. [paymentId] is set when
/// it updates an existing payment record (edit).
typedef OrderPaymentLeg = ({int? paymentId, int accountId, int amount});

/// The parts a payment can be made of.
enum OrderPaymentLegKind { single, cash, bank }

/// A payment from one account, or split between a cash and a bank/UPI
/// account. Holds what both payment types share — the split toggle, the
/// accounts, the two amount fields and the list of payments to send.
///
/// The concrete payments decide how much is paid ([total]) and what is
/// valid:
/// - `SaveSalesPaymentController` — a sale, always paid in full.
/// - `SaveBookingAdvancePaymentController` — a booking advance, typed by the user.
abstract class OrderSplitPaymentController extends ChangeNotifier
    implements OrderFormSection<List<OrderPaymentLeg>?> {
  OrderSplitPaymentController() {
    amount.addListener(onAmountChanged);
    bankAmount.addListener(onBankAmountChanged);
  }

  /// The single amount, or the cash amount when split.
  final amount = TextEditingController();

  /// The bank/UPI amount when split.
  final bankAmount = TextEditingController();

  int get enteredAmount => amount.text.toIntOrDefault();
  int get enteredBankAmount => bankAmount.text.toIntOrDefault();

  bool _isSplit = false;
  bool get isSplit => _isSplit;

  AccountEntity? _singleAccount;
  AccountEntity? _cashAccount;
  AccountEntity? _bankAccount;

  AccountEntity? get singleAccount => _singleAccount;
  AccountEntity? get cashAccount => _cashAccount;
  AccountEntity? get bankAccount => _bankAccount;

  /// What is paid in total.
  int get total;

  /// Switches between one account and a cash/bank split.
  void setSplit(bool split) {
    if (split == _isSplit) return;
    _isSplit = split;
    if (!split) {
      _cashAccount = null;
      _bankAccount = null;
    }
    onSplitChanged(split);
    notifyListeners();
  }

  void selectSingleAccount(AccountEntity? account) {
    _singleAccount = account;
    notifyListeners();
  }

  void selectCashAccount(AccountEntity? account) {
    _cashAccount = account;
    notifyListeners();
  }

  void selectBankAccount(AccountEntity? account) {
    _bankAccount = account;
    notifyListeners();
  }

  /// The account a part is paid from.
  int? accountIdOf(OrderPaymentLegKind leg) => switch (leg) {
    OrderPaymentLegKind.single => _singleAccount?.id,
    OrderPaymentLegKind.cash => _cashAccount?.id,
    OrderPaymentLegKind.bank => _bankAccount?.id,
  };

  /// The existing payment record a part updates. None unless editing.
  int? paymentIdOf(OrderPaymentLegKind leg) => null;

  /// The payments to send, or `null` when there is nothing to pay or a
  /// part has no account.
  @override
  List<OrderPaymentLeg>? get values {
    final parts = isSplit
        ? {
            OrderPaymentLegKind.cash: enteredAmount,
            OrderPaymentLegKind.bank: enteredBankAmount,
          }
        : {OrderPaymentLegKind.single: total};
    final toPay = parts.entries.where((part) => part.value > 0).toList();
    if (toPay.isEmpty) return null;

    final payments = <OrderPaymentLeg>[];
    for (final MapEntry(key: leg, value: amount) in toPay) {
      final accountId = accountIdOf(leg);
      if (accountId == null) return null;
      payments.add((
        paymentId: paymentIdOf(leg),
        accountId: accountId,
        amount: amount,
      ));
    }
    return payments;
  }

  @override
  void dispose() {
    amount.dispose();
    bankAmount.dispose();
    super.dispose();
  }

  /// The account to preselect in a part's picker when editing (none by
  /// default).
  int? initialAccountIdOf(OrderPaymentLegKind leg) => null;

  /// Runs after [setSplit] changed the mode (already applied).
  @protected
  void onSplitChanged(bool split) {}

  /// Sets the mode without running [onSplitChanged] — for restoring a saved
  /// payment's shape.
  @protected
  void restoreSplit(bool split) => _isSplit = split;

  /// Called whenever the amount field changes (typed or set in code).
  @protected
  void onAmountChanged() => notifyListeners();

  /// Called whenever the bank amount field changes (typed or set in code).
  @protected
  void onBankAmountChanged() => notifyListeners();

  /// "Select an account" errors for split parts that have an amount but no
  /// account. [suffix] completes the message, e.g. " for the advance split".
  @protected
  List<OrderFieldError> missingSplitAccountErrors({String suffix = ''}) => [
    if (enteredAmount > 0 && accountIdOf(OrderPaymentLegKind.cash) == null)
      paymentError('Please select a cash account$suffix'),
    if (enteredBankAmount > 0 && accountIdOf(OrderPaymentLegKind.bank) == null)
      paymentError('Please select a bank/UPI account$suffix'),
  ];

  @protected
  OrderFieldError paymentError(String message) =>
      OrderFieldError(field: OrderField.payment, message: message);
}
