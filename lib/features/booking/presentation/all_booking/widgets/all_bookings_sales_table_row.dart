import 'package:bookie_buddy_web/core/app/bloc/details_drawer_cubit/details_drawer_cubit.dart';
import 'package:bookie_buddy_web/features/booking/presentation/all_booking/widgets/all_bookings_table_row_shell.dart';
import 'package:bookie_buddy_web/features/sales/domain/entities/sale_entity/sale_entity.dart';
import 'package:bookie_buddy_web/utils/extensions/number_extensions.dart';
import 'package:bookie_buddy_web/utils/extensions/string_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// A single data row in the sales table of [AllBookingsDesktopScreen].
///
/// Tapping the row opens the [SalesDetailsDrawer] for the given sale; the row
/// stays highlighted while that drawer shows it.
class AllBookingsSalesTableRow extends StatelessWidget {
  final SaleEntity sale;

  const AllBookingsSalesTableRow({super.key, required this.sale});

  @override
  Widget build(BuildContext context) {
    final isSelected = context.select<DetailsDrawerCubit, bool>(
      (cubit) => cubit.state.isShowing(DetailsDrawerType.sales, sale.id),
    );
    return AllBookingsTableRowShell(
      isSelected: isSelected,
      onTap: () => context.read<DetailsDrawerCubit>().openSales(sale.id),
      cells: [
        const SizedBox(width: 11),
        AllBookingsTableTextCell(
          sale.shopSaleId ?? 'SL${sale.id.toString().padLeft(5, '0')}',
          width: 100,
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(width: 12),
        AllBookingsTableTextCell(_saleDateLabel, width: 95),
        const SizedBox(width: 12),
        AllBookingsTableTextCell(
          sale.clientPhone?.formatPhoneNumber() ?? 'N/A',
          width: 110,
          fontWeight: FontWeight.w500,
        ),
        const SizedBox(width: 18),
        AllBookingsTableTextCell(
          sale.products,
          fontSize: 12,
          color: Colors.black,
        ),
        const SizedBox(width: 12),
        AllBookingsTableTextCell(sale.totalAmount.toCurrency(), width: 80),
        const SizedBox(width: 12),
        AllBookingsTableTextCell(sale.paidAmount.toCurrency(), width: 70),
        const SizedBox(width: 12),
        AllBookingsTableTextCell(sale.discountAmount.toCurrency(), width: 70),
        const SizedBox(width: 10),
      ],
    );
  }

  /// Same dd-MM-yyyy format as the bookings table; falls back to the raw
  /// value if the API ever sends something unparsable.
  String get _saleDateLabel => sale.saleDate.tryParseToDateTime() == null
      ? sale.saleDate
      : sale.saleDate.formatToUiDate();
}
