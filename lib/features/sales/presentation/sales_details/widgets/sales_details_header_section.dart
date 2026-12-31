import 'package:bookie_buddy_shared/core/features/sales/domain/entities/sale_details_entity/sale_details_entity.dart';
import 'package:bookie_buddy_web/core/common/widgets/copyable_id_text.dart';
import 'package:material_ui/material_ui.dart';

/// Invoice ID header for [SalesDetailsDrawer].
class SalesDetailsHeaderSection extends StatelessWidget {
  final SaleDetailsEntity sale;

  const SalesDetailsHeaderSection({super.key, required this.sale});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Invoice ID',
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey,
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 4),
        CopyableIdText(
          id: sale.invoiceId,
          copiedMessage: "Invoice ID '${sale.invoiceId}' copied",
        ),
      ],
    );
  }
}
