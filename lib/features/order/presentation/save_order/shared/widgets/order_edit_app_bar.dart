import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_top_bar.dart';
import 'package:material_ui/material_ui.dart';

/// The header of an edit order screen: Back, "Edit [recordName]" and the
/// record's [reference] badge (e.g. the invoice id).
class OrderEditAppBar extends StatelessWidget {
  const OrderEditAppBar({
    required this.recordName,
    required this.reference,
    required this.onBack,
    super.key,
  });

  final String recordName;
  final String reference;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) => OrderTopBar(
    child: Row(
      spacing: 12,
      children: [
        InkWell(
          onTap: onBack,
          borderRadius: BorderRadius.circular(4),
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 4,
              children: [
                Icon(
                  Icons.arrow_back_ios,
                  size: 14,
                  color: Colors.grey.shade600,
                ),
                Text(
                  'Back',
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 4),
        Text(
          'Edit $recordName',
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.purple.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: AppColors.purple.withValues(alpha: 0.3)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 6,
            children: [
              const Icon(Icons.receipt_long, color: AppColors.purple, size: 14),
              Text(
                '#$reference',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.purple,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
