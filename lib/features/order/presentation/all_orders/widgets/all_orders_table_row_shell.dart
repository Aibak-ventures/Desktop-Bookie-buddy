import 'package:bookie_buddy_web/core/app/bloc/details_drawer_cubit/details_drawer_cubit.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/features/order/presentation/all_orders/widgets/all_orders_table_columns.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

export 'package:bookie_buddy_web/features/order/presentation/all_orders/widgets/all_orders_table_columns.dart';

/// Shared frame for the rows of the bookings and sales tables in
/// [AllOrdersScreen]: bottom divider, hover/tap feedback, the
/// selected highlight (while the row's details drawer is open) and the
/// trailing chevron. Tapping opens the [drawerType] details drawer for [id].
/// Rows only supply their [cells], one per column of [columns].
class AllOrdersTableRowShell extends StatelessWidget {
  final AllOrdersTableColumns columns;
  final DetailsDrawerType drawerType;
  final int id;
  final List<Widget> cells;

  const AllOrdersTableRowShell({
    super.key,
    required this.columns,
    required this.drawerType,
    required this.id,
    required this.cells,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = context.select<DetailsDrawerCubit, bool>(
      (cubit) => cubit.state.isShowing(drawerType, id),
    );
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade100),
          left: BorderSide(
            color: isSelected ? AppColors.purpleAccent : Colors.transparent,
            width: 3,
          ),
        ),
      ),
      child: Material(
        color: isSelected
            ? AppColors.purpleAccent.withValues(alpha: 0.12)
            : Colors.transparent,
        child: InkWell(
          onTap: () => context.read<DetailsDrawerCubit>().open(drawerType, id),
          hoverColor: AppColors.purpleAccent.withValues(alpha: 0.08),
          splashColor: AppColors.purpleAccent.withValues(alpha: 0.12),
          highlightColor: AppColors.purpleAccent.withValues(alpha: 0.1),
          child: Padding(
            // 13 + the 3px left border = 16, matching the header's padding so
            // columns line up whether or not the row is selected.
            padding: const EdgeInsets.fromLTRB(13, 12, 16, 12),
            child: columns.layout(
              cells,
              trailing: const Icon(
                Icons.chevron_right,
                size: AllOrdersTableColumns.trailingWidth,
                color: Colors.blueAccent,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Header row of the bookings and sales tables, laid out with the same
/// [columns] as the rows so titles line up with their data.
class AllOrdersTableHeaderShell extends StatelessWidget {
  final AllOrdersTableColumns columns;
  final List<Widget> cells;

  const AllOrdersTableHeaderShell({
    super.key,
    required this.columns,
    required this.cells,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: Color(0xFFF1F0FF),
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
      ),
      child: columns.layout(cells, trailing: const SizedBox.shrink()),
    );
  }
}

/// Column title in [AllOrdersTableHeaderShell].
class AllOrdersTableHeaderCell extends AllOrdersTableTextCell {
  const AllOrdersTableHeaderCell(
    super.text, {
    super.key,
    super.fontSize,
    super.textAlign,
  }) : super(fontWeight: FontWeight.w600, color: Colors.black87);
}

/// Single-line text cell, ellipsized on overflow. Its width comes from the
/// table's [AllOrdersTableColumns].
class AllOrdersTableTextCell extends StatelessWidget {
  final String text;
  final double fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final TextAlign? textAlign;

  const AllOrdersTableTextCell(
    this.text, {
    super.key,
    this.fontSize = 13,
    this.fontWeight,
    this.color,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
      ),
      textAlign: textAlign,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}

/// Small rounded status pill (delivery / payment status).
class AllOrdersTableBadgeCell extends StatelessWidget {
  final String label;
  final Color color;
  final Color? background;
  final double radius;

  const AllOrdersTableBadgeCell({
    super.key,
    required this.label,
    required this.color,
    this.background,
    this.radius = 6,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: background ?? color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 10,
          color: color,
          fontWeight: FontWeight.w600,
        ),
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
