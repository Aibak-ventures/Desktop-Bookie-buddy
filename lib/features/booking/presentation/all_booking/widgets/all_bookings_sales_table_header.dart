import 'package:bookie_buddy_web/features/booking/presentation/all_booking/widgets/all_bookings_table_row_shell.dart';
import 'package:material_ui/material_ui.dart';

/// Column header row for the sales table in [AllBookingsDesktopScreen].
class AllBookingsSalesTableHeader extends StatelessWidget {
  const AllBookingsSalesTableHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const AllBookingsTableHeaderShell(
      columns: AllBookingsTableColumns.sales,
      cells: [
        AllBookingsTableHeaderCell('Sale ID'),
        AllBookingsTableHeaderCell('Sale Date'),
        AllBookingsTableHeaderCell('Phone'),
        AllBookingsTableHeaderCell('Items'),
        AllBookingsTableHeaderCell('Total'),
        AllBookingsTableHeaderCell('Paid'),
        AllBookingsTableHeaderCell('Discount'),
      ],
    );
  }
}
