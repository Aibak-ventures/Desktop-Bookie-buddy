import 'package:bookie_buddy_web/features/booking/presentation/all_booking/widgets/all_bookings_table_row_shell.dart';
import 'package:material_ui/material_ui.dart';

/// Column header row for the bookings table in [AllBookingsDesktopScreen].
class AllBookingsBookingTableHeader extends StatelessWidget {
  /// Shows "Booked" instead of "Pickup" for the date column.
  final bool showBookedDate;

  const AllBookingsBookingTableHeader({super.key, this.showBookedDate = false});

  @override
  Widget build(BuildContext context) {
    return AllBookingsTableHeaderShell(
      columns: AllBookingsTableColumns.booking,
      cells: [
        const AllBookingsTableHeaderCell('Booking ID'),
        const AllBookingsTableHeaderCell(
          'Delivery Status',
          textAlign: TextAlign.center,
        ),
        AllBookingsTableHeaderCell(showBookedDate ? 'Booked' : 'Pickup'),
        const AllBookingsTableHeaderCell('Items'),
        const AllBookingsTableHeaderCell('Customer'),
        const AllBookingsTableHeaderCell('Paid'),
        const AllBookingsTableHeaderCell('Balance'),
        const AllBookingsTableHeaderCell('Payment Status', fontSize: 11),
        const AllBookingsTableHeaderCell('Staff'),
        const AllBookingsTableHeaderCell('Total'),
      ],
    );
  }
}
