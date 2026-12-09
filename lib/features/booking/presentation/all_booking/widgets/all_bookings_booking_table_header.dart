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
      cells: [
        const AllBookingsTableHeaderCell('Booking ID', width: 100),
        const SizedBox(width: 12),
        const AllBookingsTableHeaderCell(
          'Delivery Status',
          width: 110,
          textAlign: TextAlign.center,
        ),
        const SizedBox(width: 20),
        AllBookingsTableHeaderCell(
          showBookedDate ? 'Booked' : 'Pickup',
          width: 95,
        ),
        const SizedBox(width: 12),
        const AllBookingsTableHeaderCell('Items'),
        const AllBookingsTableHeaderCell('Customer', width: 110),
        const SizedBox(width: 12),
        const AllBookingsTableHeaderCell('Paid', width: 70),
        const SizedBox(width: 12),
        const AllBookingsTableHeaderCell('Balance', width: 70),
        const SizedBox(width: 5),
        const AllBookingsTableHeaderCell(
          'Payment Status',
          width: 90,
          fontSize: 11,
        ),
        const SizedBox(width: 12),
        const AllBookingsTableHeaderCell('Staff', width: 80),
        const SizedBox(width: 10),
        const AllBookingsTableHeaderCell('Total', width: 80),
        const SizedBox(width: 28),
      ],
    );
  }
}
