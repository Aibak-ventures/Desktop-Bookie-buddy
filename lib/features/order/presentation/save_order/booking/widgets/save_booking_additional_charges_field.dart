import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_charges_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/widgets/save_booking_add_charge_dialog.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_form_widgets.dart';
import 'package:bookie_buddy_web/utils/extensions/number_extensions.dart';
import 'package:material_ui/material_ui.dart';

/// "Additional charges" with + (opens [SaveBookingAddChargeDialog]) and the
/// added charges, each removable; "No charges added" while there are none.
class SaveBookingAdditionalChargesField extends StatelessWidget {
  const SaveBookingAdditionalChargesField({required this.charges});

  final SaveBookingChargesController charges;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      OrderFormWidgets.fieldLabel(
        'Additional charges',
        trailing: OrderFormWidgets.addButton(
          onPressed: () => SaveBookingAddChargeDialog.show(context, charges),
          tooltip: 'Add a charge',
        ),
      ),
      ListenableBuilder(
        listenable: charges,
        builder: (_, _) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (charges.charges.isEmpty)
              Center(
                child: Text(
                  'No charges added',
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                ),
              ),
            for (final charge in charges.charges)
              Container(
                margin: const EdgeInsets.only(bottom: 6),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: AppColors.offWhite,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: AppColors.purple.withValues(alpha: 0.2),
                    width: 1.5,
                  ),
                ),
                child: Row(
                  spacing: 8,
                  children: [
                    Expanded(
                      child: Text(
                        charge.name ?? 'Charge',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.nearBlack,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.purple.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        (charge.amount ?? 0).toCurrency(),
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColors.purple,
                        ),
                      ),
                    ),
                    InkWell(
                      canRequestFocus: false,
                      onTap: () => charges.remove(charge),
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.red.shade50,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.close,
                          size: 14,
                          color: Colors.red.shade600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    ],
  );
}
