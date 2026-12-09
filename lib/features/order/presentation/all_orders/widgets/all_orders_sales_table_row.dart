import 'package:bookie_buddy_web/core/app/bloc/details_drawer_cubit/details_drawer_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/all_orders/widgets/all_orders_table_row_shell.dart';
import 'package:bookie_buddy_web/features/sales/domain/entities/sale_entity/sale_entity.dart';
import 'package:bookie_buddy_web/utils/extensions/date_time_extensions.dart';
import 'package:bookie_buddy_web/utils/extensions/number_extensions.dart';
import 'package:bookie_buddy_web/utils/extensions/string_extensions.dart';
import 'package:material_ui/material_ui.dart';

/// A single data row in the sales table of [AllOrdersScreen].
///
/// Tapping the row opens the [SalesDetailsDrawer] for the given sale; the row
/// stays highlighted while that drawer shows it.
class AllOrdersSalesTableRow extends StatelessWidget {
  final SaleEntity sale;

  const AllOrdersSalesTableRow({super.key, required this.sale});

  @override
  Widget build(BuildContext context) {
    return AllOrdersTableRowShell(
      columns: AllOrdersTableColumns.sales,
      drawerType: DetailsDrawerType.sales,
      id: sale.id,
      cells: [
        AllOrdersTableTextCell(
          sale.shopSaleId ?? 'SL${sale.id.toString().padLeft(5, '0')}',
          fontWeight: FontWeight.w600,
        ),
        AllOrdersTableTextCell(_saleDateLabel),
        AllOrdersTableTextCell(
          sale.clientPhone?.formatPhoneNumber() ?? 'N/A',
          fontWeight: FontWeight.w500,
        ),
        AllOrdersTableTextCell(
          sale.products,
          fontSize: 12,
          color: Colors.black87,
        ),
        AllOrdersTableTextCell(sale.totalAmount.toCurrency()),
        AllOrdersTableTextCell(sale.paidAmount.toCurrency()),
        AllOrdersTableTextCell(sale.discountAmount.toCurrency()),
      ],
    );
  }

  /// dd-MM-yyyy like the bookings table; the raw value if unparsable.
  String get _saleDateLabel {
    final date = sale.saleDate.tryParseToDateTime();
    return date == null ? sale.saleDate : date.format();
  }
}
