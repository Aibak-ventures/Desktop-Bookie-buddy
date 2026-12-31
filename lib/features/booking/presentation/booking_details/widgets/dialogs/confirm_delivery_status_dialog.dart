import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_details_entity/booking_details_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_details_entity/booking_details_security_status.dart';
import 'package:bookie_buddy_web/core/common/widgets/dialogs/perform_secure_action_dialog.dart';
import 'package:bookie_buddy_web/core/constants/enums/secret_password_locations_enum.dart';
import 'package:bookie_buddy_web/features/booking/presentation/booking_details/controllers/security_collection_controller.dart';
import 'package:bookie_buddy_web/features/booking/presentation/booking_details/widgets/components/security_collection_fields.dart';
import 'package:bookie_buddy_web/utils/extensions/number_extensions.dart';
import 'package:material_ui/material_ui.dart';

/// [collection] is set when the deposit was collected along with the change.
typedef DeliveryStatusConfirmation = ({SecurityCollection? collection});

/// Returns `null` when cancelled.
Future<DeliveryStatusConfirmation?> showConfirmDeliveryStatusDialog(
  BuildContext context, {
  required BookingDetailsEntity booking,
  required String statusLabel,
  required bool showSecurityReminder,
}) => showDialog<DeliveryStatusConfirmation>(
  context: context,
  builder: (_) => _ConfirmDeliveryStatusDialog(
    booking: booking,
    statusLabel: statusLabel,
    showSecurityReminder: showSecurityReminder,
  ),
);

class _ConfirmDeliveryStatusDialog extends StatefulWidget {
  const _ConfirmDeliveryStatusDialog({
    required this.booking,
    required this.statusLabel,
    required this.showSecurityReminder,
  });

  final BookingDetailsEntity booking;
  final String statusLabel;
  final bool showSecurityReminder;

  @override
  State<_ConfirmDeliveryStatusDialog> createState() =>
      _ConfirmDeliveryStatusDialogState();
}

class _ConfirmDeliveryStatusDialogState
    extends State<_ConfirmDeliveryStatusDialog> {
  late final _security = SecurityCollectionController(widget.booking);
  bool _isCollected = false;

  @override
  void dispose() {
    _security.dispose();
    super.dispose();
  }

  void _onCollectedChanged(bool? value) {
    if (value != true) {
      setState(() => _isCollected = false);
      return;
    }
    performSecureActionDialog(
      context,
      SecretPasswordLocations.bookingPayment,
      onSuccess: () {
        if (mounted) setState(() => _isCollected = true);
      },
    );
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Change Delivery Status'),
    scrollable: true,
    content: SizedBox(
      width: widget.showSecurityReminder ? 400 : null,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Are you sure you want to change delivery status to "${widget.statusLabel}"?',
          ),
          if (widget.showSecurityReminder) ...[
            const Divider(height: 32),
            Text(
              'Security deposit of ${widget.booking.securityDepositAmount.toCurrency()} is unpaid.',
              style: const TextStyle(color: Colors.deepOrange, fontSize: 13),
            ),
            if (widget.booking.canChangeSecurityPaidStatus)
              CheckboxListTile(
                value: _isCollected,
                onChanged: _onCollectedChanged,
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                title: const Text(
                  'Did you receive it?',
                  style: TextStyle(fontSize: 14),
                ),
                subtitle: Text(
                  'Optional. You can mark it as paid later.',
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
              ),
            if (_isCollected) ...[
              const SizedBox(height: 8),
              SecurityCollectionFields(controller: _security),
            ],
          ],
        ],
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.of(context).pop(),
        child: const Text('Cancel'),
      ),
      ListenableBuilder(
        listenable: _security,
        builder: (context, _) {
          final collection = _isCollected ? _security.value : null;
          return TextButton(
            onPressed: _isCollected && collection == null
                ? null
                : () => Navigator.of(context).pop((collection: collection)),
            child: const Text('Confirm'),
          );
        },
      ),
    ],
  );
}
