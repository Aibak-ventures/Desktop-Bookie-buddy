import 'package:material_ui/material_ui.dart';

/// One column of an all-bookings table: its [width] (null = takes the
/// remaining space) and the [gapBefore] it.
class AllOrdersTableColumn {
  final double? width;
  final double gapBefore;

  const AllOrdersTableColumn({this.width, this.gapBefore = 12});
}

/// Column layout shared by a table's header, rows and shimmer rows, so they
/// always line up. Widgets pass only their cell contents, in column order.
class AllOrdersTableColumns {
  /// Space before the first column.
  final double leading;

  /// Space between the last column and the trailing chevron.
  final double trailingGap;

  final List<AllOrdersTableColumn> columns;

  const AllOrdersTableColumns({
    required this.columns,
    this.leading = 0,
    this.trailingGap = 12,
  });

  /// Width of the trailing chevron (or its placeholder) at the end of a row.
  static const double trailingWidth = 18;

  static const booking = AllOrdersTableColumns(
    trailingGap: 15,
    columns: [
      AllOrdersTableColumn(width: 100, gapBefore: 0), // Booking ID
      AllOrdersTableColumn(width: 105), // Delivery status
      AllOrdersTableColumn(width: 95, gapBefore: 20), // Pickup / booked
      AllOrdersTableColumn(), // Items
      AllOrdersTableColumn(width: 110, gapBefore: 8), // Customer
      AllOrdersTableColumn(width: 70), // Paid
      AllOrdersTableColumn(width: 70), // Balance
      AllOrdersTableColumn(width: 90, gapBefore: 4), // Payment status
      AllOrdersTableColumn(width: 80), // Staff
      AllOrdersTableColumn(width: 80, gapBefore: 2), // Total
    ],
  );

  static const sales = AllOrdersTableColumns(
    leading: 11,
    trailingGap: 10,
    columns: [
      AllOrdersTableColumn(width: 100, gapBefore: 0), // Sale ID
      AllOrdersTableColumn(width: 95), // Sale date
      AllOrdersTableColumn(width: 110), // Phone
      AllOrdersTableColumn(gapBefore: 18), // Items
      AllOrdersTableColumn(width: 80), // Total
      AllOrdersTableColumn(width: 70), // Paid
      AllOrdersTableColumn(width: 70), // Discount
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
