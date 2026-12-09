import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Shared frame for the rows of the bookings and sales tables in
/// [AllBookingsDesktopScreen]: bottom divider, hover/tap feedback, the
/// selected highlight (while the row's details drawer is open) and the
/// trailing chevron. Rows only supply their [cells].
class AllBookingsTableRowShell extends StatelessWidget {
  final bool isSelected;
  final VoidCallback onTap;
  final List<Widget> cells;

  const AllBookingsTableRowShell({
    super.key,
    required this.isSelected,
    required this.onTap,
    required this.cells,
  });

  @override
  Widget build(BuildContext context) {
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
          onTap: onTap,
          hoverColor: AppColors.purpleAccent.withValues(alpha: 0.08),
          splashColor: AppColors.purpleAccent.withValues(alpha: 0.12),
          highlightColor: AppColors.purpleAccent.withValues(alpha: 0.1),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                ...cells,
                const Icon(
                  Icons.chevron_right,
                  size: 18,
                  color: Colors.blueAccent,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Single-line text cell of fixed [width] (or flexible when [width] is null),
/// ellipsized on overflow.
class AllBookingsTableTextCell extends StatelessWidget {
  final String text;
  final double? width;
  final double fontSize;
  final FontWeight? fontWeight;
  final Color? color;

  const AllBookingsTableTextCell(
    this.text, {
    super.key,
    this.width,
    this.fontSize = 13,
    this.fontWeight,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final label = Text(
      text,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
    return width == null
        ? Expanded(child: label)
        : SizedBox(width: width, child: label);
  }
}

/// Small rounded status pill (delivery / payment status).
class AllBookingsTableBadgeCell extends StatelessWidget {
  final String label;
  final Color color;
  final Color? background;
  final double width;
  final double radius;

  const AllBookingsTableBadgeCell({
    super.key,
    required this.label,
    required this.color,
    required this.width,
    this.background,
    this.radius = 6,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Container(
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
      ),
    );
  }
}
