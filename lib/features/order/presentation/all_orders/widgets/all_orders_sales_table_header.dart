import 'package:bookie_buddy_web/features/order/presentation/all_orders/widgets/all_orders_table_row_shell.dart';
import 'package:material_ui/material_ui.dart';

/// Column header row for the sales table in [AllOrdersScreen].
class AllOrdersSalesTableHeader extends StatelessWidget {
  const AllOrdersSalesTableHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const AllOrdersTableHeaderShell(
      columns: AllOrdersTableColumns.sales,
      cells: [
        AllOrdersTableHeaderCell('Sale ID'),
        AllOrdersTableHeaderCell('Sale Date'),
        AllOrdersTableHeaderCell('Phone'),
        AllOrdersTableHeaderCell('Items'),
        AllOrdersTableHeaderCell('Total'),
        AllOrdersTableHeaderCell('Paid'),
        AllOrdersTableHeaderCell('Discount'),
      ],
    );
  }
}
