import 'package:bookie_buddy_shared/core/features/sales/domain/entities/sale_payment_entity/sale_payment_entity.dart';
import 'package:bookie_buddy_shared/core/utils/extensions/string_extensions.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_split_payment_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:material_ui/material_ui.dart';

/// How a sale is paid. A sale has no partial payment: it is always paid in
/// full, so there is no amount field unless the payment is split.
///
/// When split, the cash and bank amounts must add up to the payable total:
/// typing one fills the other with the rest, and both are cleared when the
/// total changes (they were balanced against the old one).
///
/// When editing ([prefill]), each part keeps its saved payment, so an
/// untouched account picker still sends its account (the backend requires
/// it) and the existing payment record is updated instead of a new one
/// created. The split/single shape of a saved sale is locked.
class SaveSalesPaymentController extends OrderSplitPaymentController {
  SaveSalesPaymentController({required this.payableTotal})
    : _lastTotal = payableTotal();

  /// The sale's payable total (products − discount + tax), never negative.
  final int Function() payableTotal;

  @override
  int get total => isSplit ? enteredAmount + enteredBankAmount : payableTotal();

  bool _isSplitLocked = false;
  bool get isSplitLocked => _isSplitLocked;

  final _saved = <OrderPaymentLegKind, SalePaymentEntity>{};

  @override
  int? initialAccountIdOf(OrderPaymentLegKind leg) => _saved[leg]?.accountId;

  @override
  int? accountIdOf(OrderPaymentLegKind leg) =>
      super.accountIdOf(leg) ?? _saved[leg]?.accountId;

  @override
  int? paymentIdOf(OrderPaymentLegKind leg) => _saved[leg]?.id;

  @override
  void setSplit(bool split) {
    if (!_isSplitLocked) super.setSplit(split);
  }

  /// Both ways, the split amounts start empty.
  @override
  void onSplitChanged(bool split) {
    amount.clear();
    bankAmount.clear();
  }

  /// Call whenever the payable total may have changed (products, discount,
  /// tax).
  void onTotalChanged() {
    final total = payableTotal();
    if (isSplit && total != _lastTotal) {
      amount.clear();
      bankAmount.clear();
    }
    _lastTotal = total;
  }

  int _lastTotal;

  /// Restores a saved sale's payment: [single] for one account, or
  /// [cash] + [bank] for a split one.
  void prefill({
    SalePaymentEntity? single,
    SalePaymentEntity? cash,
    SalePaymentEntity? bank,
  }) {
    _isSplitLocked = true;
    _saved
      ..clear()
      ..addAll({
        if (single != null) OrderPaymentLegKind.single: single,
        if (cash != null) OrderPaymentLegKind.cash: cash,
        if (bank != null) OrderPaymentLegKind.bank: bank,
      });
    if (cash != null || bank != null) {
      // Amounts first, while not yet split, so nothing is auto-filled.
      amount.text = '${cash?.amount ?? 0}';
      bankAmount.text = '${bank?.amount ?? 0}';
      restoreSplit(true);
    }
    _lastTotal = payableTotal();
    notifyListeners();
  }

  @override
  List<OrderFieldError> validate() {
    if (!isSplit) {
      return [
        if (accountIdOf(OrderPaymentLegKind.single) == null)
          paymentError('Please select a payment option'),
      ];
    }
    return [
      if (total <= 0)
        paymentError('Please enter cash and/or bank/UPI split amounts')
      else if (total != payableTotal())
        paymentError('Split amounts must add up to the total payable amount'),
      ...missingSplitAccountErrors(),
    ];
  }

  @override
  void onAmountChanged() {
    _fillOther(edited: amount, other: bankAmount);
    super.onAmountChanged();
  }

  @override
  void onBankAmountChanged() {
    _fillOther(edited: bankAmount, other: amount);
    super.onBankAmountChanged();
  }

  /// When split, a typed amount fills the other part with the rest of the
  /// total (the typed one is clamped to `0..total`). An empty field is left
  /// alone, so clearing never refills anything.
  ///
  /// Fields are only written when their value actually changes, so the
  /// listener this triggers on the other field finds nothing to do and the
  /// back-and-forth stops there.
  void _fillOther({
    required TextEditingController edited,
    required TextEditingController other,
  }) {
    if (!isSplit || edited.text.trim().isEmpty) return;
    final total = payableTotal();
    final clamped = edited.text.toIntOrDefault().clamp(0, total);
    _setIfDifferent(edited, '$clamped');
    _setIfDifferent(other, '${total - clamped}');
  }

  /// Writes [text] with the caret at the end (a plain `.text =` would drop
  /// the caret of the field being typed in).
  static void _setIfDifferent(TextEditingController field, String text) {
    if (field.text.trim() == text) return;
    field.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
