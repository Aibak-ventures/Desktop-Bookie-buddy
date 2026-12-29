import 'package:bookie_buddy_web/core/common/widgets/payment_date_link.dart';
import 'package:bookie_buddy_web/features/accounts/presentation/common/widgets/account_selection_field.dart';
import 'package:bookie_buddy_web/features/booking/presentation/booking_details/controllers/security_collection_controller.dart';
import 'package:material_ui/material_ui.dart';

class SecurityCollectionFields extends StatelessWidget {
  const SecurityCollectionFields({super.key, required this.controller});

  final SecurityCollectionController controller;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: controller,
    builder: (context, _) => Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AccountSelectionField(
          label: 'Security Payment Option',
          selectedAccount: controller.account,
          initialAccountId: controller.booking.securityPayment?.accountId,
          onChanged: controller.selectAccount,
        ),
        if (controller.canEditDate) ...[
          const SizedBox(height: 16),
          PaymentDateLink(
            label: 'Paid on',
            date: controller.paidDate,
            firstDate: controller.firstDate,
            lastDate: controller.lastDate,
            onChanged: controller.setPaidDate,
          ),
        ],
      ],
    ),
  );
}
