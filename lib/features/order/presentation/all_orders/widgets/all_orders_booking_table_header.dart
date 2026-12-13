import 'package:bookie_buddy_web/features/order/presentation/all_orders/widgets/all_orders_table_row_shell.dart';
import 'package:material_ui/material_ui.dart';

/// Column header row for the bookings table in [AllOrdersScreen].
class AllOrdersBookingTableHeader extends StatelessWidget {
  /// Shows "Booked" instead of "Pickup" for the date column.
  final bool showBookedDate;

  const AllOrdersBookingTableHeader({super.key, this.showBookedDate = false});

  @override
  Widget build(BuildContext context) {
    return AllOrdersTableHeaderShell(
      columns: AllOrdersTableColumns.booking,
      cells: [
        const AllOrdersTableHeaderCell('Booking ID'),
        const AllOrdersTableHeaderCell(
          'Delivery Status',
          textAlign: TextAlign.center,
        ),
        AllOrdersTableHeaderCell(showBookedDate ? 'Booked' : 'Pickup'),
        const AllOrdersTableHeaderCell('Items'),
        const AllOrdersTableHeaderCell('Customer'),
        const AllOrdersTableHeaderCell('Paid'),
        const AllOrdersTableHeaderCell('Balance'),
        const AllOrdersTableHeaderCell('Payment Status', fontSize: 11),
        const AllOrdersTableHeaderCell('Staff'),
        const AllOrdersTableHeaderCell('Total'),
      ],
    );
  }
}
