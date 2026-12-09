part of 'all_booking_bloc.dart';

@freezed
abstract class AllBookingEvent with _$AllBookingEvent {
  const factory AllBookingEvent.loadBookings({
    BookingListFilter? status,
    String? startDate,
    String? endDate,
    String? searchQuery,
    PurchaseMode? purchaseMode,
  }) = _LoadBookings;

  const factory AllBookingEvent.loadNextPageBookings() = _LoadNextPageBookings;

  const factory AllBookingEvent.bookingChanged(BookingChange change) =
      _BookingChanged;
}
