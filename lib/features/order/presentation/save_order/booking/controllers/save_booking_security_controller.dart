import 'package:bookie_buddy_shared/core/core/common/utils/date_time_extensions.dart';
import 'package:bookie_buddy_shared/core/features/accounts/domain/entities/account_entity/account_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_details_entity/booking_details_entity.dart';
import 'package:bookie_buddy_shared/core/utils/extensions/string_extensions.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_create_entity/booking_create_entity.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/models/save_booking_date_bounds.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_form_section.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:material_ui/material_ui.dart';

/// A booking's security deposit: the amount, whether it is paid, the
/// account it was paid into and when. Ported from mobile's
/// `SecurityAmountController`.
///
/// Values = the deposit (amount 0 when the field is empty or 0). The account
/// and paid date are only part of it while the deposit is paid.
///
/// [paidDateRange] gives the days the paid date can be picked from, or
/// `null` when there is nothing to pick (e.g. a booking made today).
class SaveBookingSecurityController extends ChangeNotifier
    implements OrderFormSection<BookingSecurityEntity> {
  SaveBookingSecurityController({required this.paidDateRange}) {
    amount.addListener(notifyListeners);
  }

  final ({DateTime first, DateTime last})? Function() paidDateRange;

  final amount = TextEditingController();

  bool _isPaid = true;
  AccountEntity? _account;
  DateTime? _paidDate;

  /// The saved deposit's account (edit), until another one is picked.
  int? _savedAccountId;

  /// What has already been refunded or deducted can't be taken back.
  int _minAmount = 0;

  int get enteredAmount => amount.text.toIntOrDefault();
  bool get hasAmount => enteredAmount > 0;
  bool get isPaid => _isPaid;
  AccountEntity? get account => _account;

  /// Once money has gone back out, the deposit can no longer be unpaid.
  bool get isPaidLocked => _minAmount > 0;

  /// The account and paid date are asked for only for a paid deposit.
  bool get needsAccount => hasAmount && _isPaid;

  /// The account to preselect in the picker when editing.
  int? get initialAccountId => _savedAccountId;

  int? get accountId => _account?.id ?? _savedAccountId;

  /// The paid date picker's limits, or `null` when it isn't shown.
  SaveBookingDateBounds? get paidDateBounds {
    final range = paidDateRange();
    if (!needsAccount || range == null) return null;
    return SaveBookingDateBounds(
      current: _paidDate ?? range.last,
      first: range.first,
      last: range.last,
    );
  }

  /// Without an amount it is always the same "no deposit" (0, unpaid), so
  /// an empty field and 0 compare equal, and clearing a saved deposit is a
  /// change the edit sends (as 0).
  @override
  BookingSecurityEntity get values {
    if (!hasAmount)
      return const BookingSecurityEntity(amount: 0, isPaid: false);
    return BookingSecurityEntity(
      amount: enteredAmount,
      isPaid: _isPaid,
      paidDate: paidDateBounds?.initial,
      accountId: needsAccount ? accountId : null,
    );
  }

  void setPaid(bool paid) {
    if (isPaidLocked && !paid) return;
    _isPaid = paid;
    notifyListeners();
  }

  void selectAccount(AccountEntity? account) {
    _account = account;
    notifyListeners();
  }

  void setPaidDate(DateTime date) {
    _paidDate = date.dateOnly;
    notifyListeners();
  }

  /// Restores [booking]'s deposit.
  void prefill(BookingDetailsEntity booking) {
    final saved = booking.securityPayment;
    amount.text = (saved?.amount ?? 0) > 0 ? '${saved!.amount}' : '';
    _isPaid = booking.isSecurityPaid;
    _savedAccountId = saved?.accountId;
    _paidDate = booking.savedSecurityPaidDate();
    final summary = booking.securityTransactionSummary;
    _minAmount = summary.totalRefunded + summary.totalDeducted;
    notifyListeners();
  }

  @override
  List<OrderFieldError> validate() => [
    if (needsAccount && accountId == null)
      _error('Please select a payment option for security amount'),
    if (enteredAmount < _minAmount)
      _error(
        "Security Deposit can't be less than $_minAmount "
        '(already refunded/returned)',
      ),
  ];

  @override
  void dispose() {
    amount.dispose();
    super.dispose();
  }

  static OrderFieldError _error(String message) =>
      OrderFieldError(field: OrderField.security, message: message);
}
