/// The kinds of order the save-order screen can create or edit.
///
/// Web has no custom-work flow, so unlike the old `BookingType` there is no
/// `customWork` here.
enum OrderType {
  booking,
  sales,
  oldBooking;

  String get label => switch (this) {
    OrderType.booking => 'Booking',
    OrderType.sales => 'Sales',
    OrderType.oldBooking => 'Old Booking',
  };

  /// What the saved record is called ("Sale" or "Booking").
  String get recordName => this == OrderType.sales ? 'Sale' : 'Booking';

  /// Old bookings record past orders, so stock is not checked for them.
  bool get enforcesStock => this != OrderType.oldBooking;

  /// Sales are priced at the sale price; the others at the rental price.
  bool get usesSalePrice => this == OrderType.sales;
}
