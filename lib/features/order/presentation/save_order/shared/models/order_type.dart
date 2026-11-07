/// The kinds of order the save-order screen can create or edit.
///
/// Web has no custom-work flow, so unlike the old `BookingType` there is no
/// `customWork` here.
enum OrderType {
  booking,
  sales,
  oldBooking;

  /// Old bookings record past orders, so stock is not checked for them.
  bool get enforcesStock => this != OrderType.oldBooking;

  /// Sales are priced at the sale price; the others at the rental price.
  bool get usesSalePrice => this == OrderType.sales;

  /// Old bookings are created as completed and can't be edited.
  bool get canEdit => this != OrderType.oldBooking;
}
