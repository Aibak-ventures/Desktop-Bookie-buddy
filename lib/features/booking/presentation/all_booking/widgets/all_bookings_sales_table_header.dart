import 'package:bookie_buddy_web/features/booking/presentation/all_booking/widgets/all_bookings_table_row_shell.dart';
import 'package:material_ui/material_ui.dart';

/// Column header row for the sales table in [AllBookingsDesktopScreen].
class AllBookingsSalesTableHeader extends StatelessWidget {
  const AllBookingsSalesTableHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const AllBookingsTableHeaderShell(
      cells: [
        SizedBox(width: 11),
        AllBookingsTableHeaderCell('Sale ID', width: 100),
        SizedBox(width: 12),
        AllBookingsTableHeaderCell('Sale Date', width: 95),
        SizedBox(width: 12),
        AllBookingsTableHeaderCell('Phone', width: 110),
        SizedBox(width: 18),
        AllBookingsTableHeaderCell('Items'),
        SizedBox(width: 12),
        AllBookingsTableHeaderCell('Total', width: 80),
        SizedBox(width: 12),
        AllBookingsTableHeaderCell('Paid', width: 70),
        SizedBox(width: 12),
        AllBookingsTableHeaderCell('Discount', width: 70),
        SizedBox(width: 28),
      ],
    );
  }
}
