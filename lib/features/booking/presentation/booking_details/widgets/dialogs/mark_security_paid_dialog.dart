import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_details_entity/booking_details_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_details_entity/booking_details_security_status.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/features/booking/presentation/booking_details/controllers/security_collection_controller.dart';
import 'package:bookie_buddy_web/features/booking/presentation/booking_details/widgets/components/security_collection_fields.dart';
import 'package:bookie_buddy_web/utils/extensions/number_extensions.dart';
import 'package:material_ui/material_ui.dart';

Future<SecurityCollection?> showMarkSecurityPaidDialog(
  BuildContext context, {
  required BookingDetailsEntity booking,
}) => showDialog<SecurityCollection>(
  context: context,
  builder: (_) => _MarkSecurityPaidDialog(booking: booking),
);

class _MarkSecurityPaidDialog extends StatefulWidget {
  const _MarkSecurityPaidDialog({required this.booking});

  final BookingDetailsEntity booking;

  @override
  State<_MarkSecurityPaidDialog> createState() =>
      _MarkSecurityPaidDialogState();
}

class _MarkSecurityPaidDialogState extends State<_MarkSecurityPaidDialog> {
  late final _controller = SecurityCollectionController(widget.booking);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Mark as paid'),
      scrollable: true,
      content: SizedBox(
        width: 400,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.purpleLight,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                spacing: 8,
                children: [
                  const Expanded(
                    child: Text(
                      'Security amount',
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                  Text(
                    widget.booking.securityDepositAmount.toCurrency(),
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppColors.purple,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SecurityCollectionFields(controller: _controller),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ListenableBuilder(
          listenable: _controller,
          builder: (context, _) {
            final value = _controller.value;
            return ElevatedButton(
              onPressed: value == null
                  ? null
                  : () => Navigator.of(context).pop(value),
              child: const Text(
                'Mark paid',
                style: TextStyle(color: AppColors.white),
              ),
            );
          },
        ),
      ],
    );
  }
}
