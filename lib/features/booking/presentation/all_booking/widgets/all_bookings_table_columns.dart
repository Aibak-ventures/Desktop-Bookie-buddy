import 'package:material_ui/material_ui.dart';

/// One column of an all-bookings table: its [width] (null = takes the
/// remaining space) and the [gapBefore] it.
class AllBookingsTableColumn {
  final double? width;
  final double gapBefore;

  const AllBookingsTableColumn({this.width, this.gapBefore = 12});
}

/// Column layout shared by a table's header, rows and shimmer rows, so they
/// always line up. Widgets pass only their cell contents, in column order.
class AllBookingsTableColumns {
  /// Space before the first column.
  final double leading;

  /// Space between the last column and the trailing chevron.
  final double trailingGap;

  final List<AllBookingsTableColumn> columns;

  const AllBookingsTableColumns({
    required this.columns,
    this.leading = 0,
    this.trailingGap = 12,
  });

  /// Width of the trailing chevron (or its placeholder) at the end of a row.
  static const double trailingWidth = 18;

  static const booking = AllBookingsTableColumns(
    trailingGap: 15,
    columns: [
      AllBookingsTableColumn(width: 100, gapBefore: 0), // Booking ID
      AllBookingsTableColumn(width: 105), // Delivery status
      AllBookingsTableColumn(width: 95, gapBefore: 20), // Pickup / booked
      AllBookingsTableColumn(), // Items
      AllBookingsTableColumn(width: 110, gapBefore: 8), // Customer
      AllBookingsTableColumn(width: 70), // Paid
      AllBookingsTableColumn(width: 70), // Balance
      AllBookingsTableColumn(width: 90, gapBefore: 4), // Payment status
      AllBookingsTableColumn(width: 80), // Staff
      AllBookingsTableColumn(width: 80, gapBefore: 2), // Total
    ],
  );

  static const sales = AllBookingsTableColumns(
    leading: 11,
    trailingGap: 10,
    columns: [
      AllBookingsTableColumn(width: 100, gapBefore: 0), // Sale ID
      AllBookingsTableColumn(width: 95), // Sale date
      AllBookingsTableColumn(width: 110), // Phone
      AllBookingsTableColumn(gapBefore: 18), // Items
      AllBookingsTableColumn(width: 80), // Total
      AllBookingsTableColumn(width: 70), // Paid
      AllBookingsTableColumn(width: 70), // Discount
    ],
  );

  /// Lays [cells] out in these columns, followed by [trailing] (the chevron,
  /// or an empty box of the same width in the header).
  Widget layout(List<Widget> cells, {required Widget trailing}) {
    assert(
      cells.length == columns.length,
      'Expected ${columns.length} cells, got ${cells.length}',
    );
    return Row(
      children: [
        if (leading > 0) SizedBox(width: leading),
        for (var i = 0; i < columns.length; i++) ...[
          if (columns[i].gapBefore > 0) SizedBox(width: columns[i].gapBefore),
          columns[i].width == null
              ? Expanded(child: cells[i])
              : SizedBox(width: columns[i].width, child: cells[i]),
        ],
        SizedBox(width: trailingGap),
        SizedBox(width: trailingWidth, child: trailing),
      ],
    );
  }
}
