import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_details_entity/booking_details_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_details_entity/booking_details_security_status.dart';
import 'package:bookie_buddy_web/core/common/widgets/dialogs/perform_secure_action_dialog.dart';
import 'package:bookie_buddy_web/core/common/widgets/dialogs/show_custom_alert_dialog.dart';
import 'package:bookie_buddy_web/core/constants/enums/secret_password_locations_enum.dart';
import 'package:bookie_buddy_web/features/booking/presentation/booking_details/bloc/booking_details_bloc/booking_details_bloc.dart';
import 'package:bookie_buddy_web/features/booking/presentation/booking_details/widgets/dialogs/mark_security_paid_dialog.dart';
import 'package:bookie_buddy_web/utils/extensions/context_extensions.dart';
import 'package:bookie_buddy_web/utils/extensions/number_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class BookingSecurityAmountRow extends StatelessWidget {
  const BookingSecurityAmountRow({super.key, required this.booking});

  final BookingDetailsEntity booking;

  void _onTap(BuildContext context) {
    if (booking.isSecurityPaidLocked) {
      context.showSnackBar(
        "Security deposit can't be marked unpaid after a refund or deduction.",
        isError: true,
      );
      return;
    }
    performSecureActionDialog(
      context,
      SecretPasswordLocations.bookingPayment,
      onSuccess: () {
        if (!context.mounted) return;
        booking.isSecurityPaid ? _markUnpaid(context) : _markPaid(context);
      },
    );
  }

  Future<void> _markPaid(BuildContext context) async {
    final bloc = context.read<BookingDetailsBloc>();
    final collection = await showMarkSecurityPaidDialog(
      context,
      booking: booking,
    );
    if (collection == null || bloc.isClosed) return;
    bloc.add(
      BookingDetailsEvent.updateSecurityPaidStatus(
        bookingId: booking.id,
        isPaid: true,
        accountId: collection.accountId,
        paidDate: collection.paidDate,
      ),
    );
  }

  Future<void> _markUnpaid(BuildContext context) {
    final bloc = context.read<BookingDetailsBloc>();
    return showCustomAlertDialog(
      context: context,
      title: 'Mark as unpaid',
      content:
          'Mark the security deposit of ${booking.securityDepositAmount.toCurrency()} as unpaid?',
      confirmText: 'Mark unpaid',
      onConfirm: () => bloc.add(
        BookingDetailsEvent.updateSecurityPaidStatus(
          bookingId: booking.id,
          isPaid: false,
        ),
      ),
    );
  }

  String get _hint {
    if (booking.isSecurityPaidLocked) {
      return "Already refunded or deducted, so this can't be changed";
    }
    return booking.isSecurityPaid
        ? 'Click to mark as unpaid'
        : 'Click to mark as paid';
  }

  @override
  Widget build(BuildContext context) {
    final isPaid = booking.isSecurityPaid;
    final canChange = booking.canChangeSecurityPaidStatus;
    final color = isPaid ? Colors.black87 : Colors.grey.shade500;
    final row = Row(
      spacing: 8,
      children: [
        Expanded(
          child: Row(
            spacing: isPaid ? 2 : 8,
            children: [
              Flexible(
                child: Text(
                  'Security amount',
                  style: TextStyle(fontSize: 13, color: color),
                ),
              ),
              if (!isPaid)
                _UnpaidChip(canChange: canChange)
              else if (canChange && !booking.isSecurityPaidLocked)
                Icon(
                  Icons.chevron_right,
                  size: 16,
                  color: Colors.grey.shade600,
                ),
            ],
          ),
        ),
        Text(
          booking.securityDepositAmount.toCurrency(),
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ],
    );
    if (!canChange) return row;
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: () => _onTap(context),
        borderRadius: BorderRadius.circular(4),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 2,
            children: [
              row,
              _HintText(text: _hint, isLocked: booking.isSecurityPaidLocked),
            ],
          ),
        ),
      ),
    );
  }
}

class _HintText extends StatelessWidget {
  const _HintText({required this.text, required this.isLocked});

  final String text;
  final bool isLocked;

  @override
  Widget build(BuildContext context) => Row(
    spacing: 4,
    children: [
      Icon(
        isLocked ? Icons.lock_outline : Icons.touch_app_outlined,
        size: 12,
        color: Colors.grey.shade600,
      ),
      Flexible(
        child: Text(
          text,
          style: TextStyle(
            fontSize: 11,
            fontStyle: FontStyle.italic,
            color: Colors.grey.shade600,
          ),
        ),
      ),
    ],
  );
}

class _UnpaidChip extends StatelessWidget {
  const _UnpaidChip({required this.canChange});

  final bool canChange;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.fromLTRB(8, 2, canChange ? 4 : 8, 2),
    decoration: BoxDecoration(
      color: Colors.deepOrange.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'Unpaid',
          maxLines: 1,
          style: TextStyle(
            fontSize: 11,
            color: Colors.deepOrange,
            fontWeight: FontWeight.w600,
          ),
        ),
        if (canChange)
          const Icon(Icons.chevron_right, size: 14, color: Colors.deepOrange),
      ],
    ),
  );
}
