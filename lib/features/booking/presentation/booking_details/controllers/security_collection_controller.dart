import 'package:bookie_buddy_shared/core/features/accounts/domain/entities/account_entity/account_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_details_entity/booking_details_entity.dart';
import 'package:material_ui/material_ui.dart';

typedef SecurityCollection = ({int accountId, DateTime? paidDate});

class SecurityCollectionController extends ChangeNotifier {
  SecurityCollectionController(this.booking, {DateTime? today})
    : canEditDate = booking.canEditSecurityPaidDate(today: today),
      firstDate = booking.bookedDateOnly,
      lastDate = booking.securityPaidLastDate(today: today),
      _paidDate = booking.securityPaidLastDate(today: today);

  final BookingDetailsEntity booking;
  final bool canEditDate;
  final DateTime firstDate;
  final DateTime lastDate;

  AccountEntity? _account;
  DateTime _paidDate;

  AccountEntity? get account => _account;
  DateTime get paidDate => _paidDate;

  /// `null` until an account is picked.
  SecurityCollection? get value {
    final account = _account;
    if (account == null) return null;
    return (accountId: account.id, paidDate: canEditDate ? _paidDate : null);
  }

  void selectAccount(AccountEntity? account) {
    if (account == null) return;
    _account = account;
    notifyListeners();
  }

  void setPaidDate(DateTime date) {
    _paidDate = date;
    notifyListeners();
  }
}
