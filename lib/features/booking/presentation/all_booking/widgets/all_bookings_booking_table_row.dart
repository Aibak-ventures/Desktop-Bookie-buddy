import 'package:bookie_buddy_shared/core/core/constants/enums/booking_status_enums.dart';
import 'package:bookie_buddy_web/core/app/bloc/details_drawer_cubit/details_drawer_cubit.dart';
import 'package:bookie_buddy_web/core/common/widgets/custom_shimmer_box.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/desktop_booking_item_entity/desktop_booking_item_entity.dart';
import 'package:bookie_buddy_web/features/booking/presentation/all_booking/widgets/all_bookings_table_row_shell.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/extensions/delivery_status_extensions.dart';
import 'package:bookie_buddy_web/utils/extensions/number_extensions.dart';
import 'package:bookie_buddy_web/utils/extensions/string_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// A single data row in the bookings table of [AllBookingsDesktopScreen].
///
/// Tapping the row opens the [BookingDetailsDrawer] for the given booking; the
/// row stays highlighted while that drawer shows it.
class AllBookingsBookingTableRow extends StatelessWidget {
  final DesktopBookingItemEntity booking;

  /// Shows the booked (created) date instead of the pickup date.
  final bool showBookedDate;

  const AllBookingsBookingTableRow({
    super.key,
    required this.booking,
    this.showBookedDate = false,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = context.select<DetailsDrawerCubit, bool>(
      (cubit) => cubit.state.isShowing(DetailsDrawerType.booking, booking.id),
    );
    final status = booking.deliveryStatus ?? DeliveryStatus.booked;
    final isPaid = booking.paymentStatus;

    return AllBookingsTableRowShell(
      columns: AllBookingsTableColumns.booking,
      isSelected: isSelected,
      onTap: () => context.read<DetailsDrawerCubit>().openBooking(booking.id),
      cells: [
        Tooltip(
          message: booking.staffName ?? 'No staff assigned',
          decoration: BoxDecoration(
            color: _staffColor,
            borderRadius: BorderRadius.circular(4),
          ),
          textStyle: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
          child: AllBookingsTableTextCell(
            booking.shopBookingId,
            fontWeight: FontWeight.w600,
          ),
        ),
        AllBookingsTableBadgeCell(label: status.label, color: status.color),
        AllBookingsTableTextCell(
          _relativeDateLabel(
            showBookedDate ? booking.createdAt : booking.pickupDate,
          ),
          fontWeight: FontWeight.w600,
        ),
        AllBookingsTableTextCell(
          booking.bookedItems,
          fontSize: 12,
          color: Colors.black87,
        ),
        AllBookingsTableTextCell(booking.client, fontWeight: FontWeight.w500),
        AllBookingsTableTextCell(
          booking.advanceAmount.toCurrency(),
          fontWeight: FontWeight.w600,
        ),
        AllBookingsTableTextCell(booking.remainingAmount.toCurrency()),
        AllBookingsTableBadgeCell(
          label: isPaid ? 'Completed' : 'Pending',
          color: isPaid ? AppColors.paymentCompleted : AppColors.paymentPending,
          background: isPaid
              ? AppColors.paymentCompletedBg.withValues(alpha: 0.1)
              : AppColors.paymentPendingBg.withValues(alpha: 0.1),
          radius: 8,
        ),
        AllBookingsTableTextCell(
          booking.staffName ?? 'N/A',
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
        AllBookingsTableTextCell(
          booking.totalAmount.toCurrency(),
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      ],
    );
  }

  /// "Today" / "Tomorrow" / "Yesterday", otherwise dd-MM-yyyy.
  String _relativeDateLabel(String dateStr) {
    if (dateStr.tryParseToDateTime() == null) {
      return dateStr.isEmpty ? 'N/A' : dateStr;
    }
    return dateStr.toRelativeDayLabel();
  }

  /// Staff color from an ARGB hex string (e.g. "FF64B5F6"); grey if missing
  /// or invalid.
  Color get _staffColor {
    final argb = int.tryParse(booking.staffColor ?? '', radix: 16);
    return argb == null ? Colors.grey.shade700 : Color(argb);
  }
}

/// Shimmer placeholder for [AllBookingsBookingTableRow], mirroring its
/// column widths so the loading state doesn't jump when real data arrives.
class AllBookingsBookingTableRowShimmer extends StatelessWidget {
  const AllBookingsBookingTableRowShimmer({super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    decoration: BoxDecoration(
      border: Border(bottom: BorderSide(color: Colors.grey.shade100)),
    ),
    child: AllBookingsTableColumns.booking.layout(
      const [
        _ShimmerCell(70), // Booking ID
        _ShimmerCell(80, height: 18, radius: 6), // Delivery status
        _ShimmerCell(70), // Date
        _ShimmerCell(double.infinity, height: 12), // Items
        _ShimmerCell(90), // Customer
        _ShimmerCell(50), // Paid
        _ShimmerCell(50), // Balance
        _ShimmerCell(70, height: 18, radius: 8), // Payment status
        _ShimmerCell(60, height: 12), // Staff
        _ShimmerCell(60, height: 12), // Total
      ],
      trailing: const CustomShimmerBox(width: 18, height: 18, borderRadius: 4),
    ),
  );
}

/// Left-aligned shimmer bar inside a table column.
class _ShimmerCell extends StatelessWidget {
  final double width;
  final double height;
  final double radius;

  const _ShimmerCell(this.width, {this.height = 13, this.radius = 4});

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.centerLeft,
    child: CustomShimmerBox(width: width, height: height, borderRadius: radius),
  );
}
