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
      isSelected: isSelected,
      onTap: () => context.read<DetailsDrawerCubit>().openBooking(booking.id),
      cells: [
        SizedBox(
          width: 100,
          child: Tooltip(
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
            child: Text(
              booking.shopBookingId,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
        const SizedBox(width: 12),
        AllBookingsTableBadgeCell(
          label: status.label,
          color: status.color,
          width: 105,
        ),
        const SizedBox(width: 20),
        AllBookingsTableTextCell(
          _relativeDateLabel(
            showBookedDate ? booking.createdAt : booking.pickupDate,
          ),
          width: 95,
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(width: 12),
        AllBookingsTableTextCell(
          booking.bookedItems,
          fontSize: 12,
          color: Colors.black87,
        ),
        const SizedBox(width: 8),
        AllBookingsTableTextCell(
          booking.client,
          width: 110,
          fontWeight: FontWeight.w500,
        ),
        const SizedBox(width: 12),
        AllBookingsTableTextCell(
          booking.advanceAmount.toCurrency(),
          width: 70,
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(width: 12),
        AllBookingsTableTextCell(
          booking.remainingAmount.toCurrency(),
          width: 70,
        ),
        const SizedBox(width: 4),
        AllBookingsTableBadgeCell(
          label: isPaid ? 'Completed' : 'Pending',
          color: isPaid ? AppColors.paymentCompleted : AppColors.paymentPending,
          background: isPaid
              ? AppColors.paymentCompletedBg.withValues(alpha: 0.1)
              : AppColors.paymentPendingBg.withValues(alpha: 0.1),
          width: 90,
          radius: 8,
        ),
        const SizedBox(width: 12),
        AllBookingsTableTextCell(
          booking.staffName ?? 'N/A',
          width: 80,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
        const SizedBox(width: 2),
        AllBookingsTableTextCell(
          booking.totalAmount.toCurrency(),
          width: 80,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
        const SizedBox(width: 15),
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
    decoration: BoxDecoration(
      border: Border(bottom: BorderSide(color: Colors.grey.shade100)),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          const SizedBox(
            width: 100,
            child: CustomShimmerBox(width: 70, height: 13),
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 105,
            child: CustomShimmerBox(width: 80, height: 18, borderRadius: 6),
          ),
          const SizedBox(width: 20),
          const SizedBox(
            width: 95,
            child: CustomShimmerBox(width: 70, height: 13),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: CustomShimmerBox(width: double.infinity, height: 12),
          ),
          const SizedBox(width: 8),
          const SizedBox(
            width: 110,
            child: CustomShimmerBox(width: 90, height: 13),
          ),
          const SizedBox(width: 12),
          const SizedBox(
            width: 70,
            child: CustomShimmerBox(width: 50, height: 13),
          ),
          const SizedBox(width: 12),
          const SizedBox(
            width: 70,
            child: CustomShimmerBox(width: 50, height: 13),
          ),
          const SizedBox(width: 4),
          SizedBox(
            width: 90,
            child: CustomShimmerBox(width: 70, height: 18, borderRadius: 8),
          ),
          const SizedBox(width: 12),
          const SizedBox(
            width: 80,
            child: CustomShimmerBox(width: 60, height: 12),
          ),
          const SizedBox(width: 2),
          const SizedBox(
            width: 80,
            child: CustomShimmerBox(width: 60, height: 12),
          ),
          const SizedBox(width: 15),
          const CustomShimmerBox(width: 18, height: 18, borderRadius: 4),
        ],
      ),
    ),
  );
}
