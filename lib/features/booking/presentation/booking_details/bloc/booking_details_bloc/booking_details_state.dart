part of 'booking_details_bloc.dart';

/// The booking the details drawer is on. One state rather than
/// loading/loaded/failed variants, so the booking stays on screen while an
/// action runs and after it fails.
@freezed
abstract class BookingDetailsState with _$BookingDetailsState {
  const factory BookingDetailsState({
    /// The booking being shown, set as soon as its load starts.
    int? bookingId,

    /// Its details; `null` until loaded.
    BookingDetailsEntity? booking,
    @Default(false) bool isLoading,

    /// Why the details couldn't be loaded.
    String? loadError,

    /// An action (payment, status, delete…) is running on this booking.
    @Default(false) bool isUpdating,

    /// How the last action ended. It may belong to a booking that is no
    /// longer the one shown, so check its `bookingId`.
    BookingDetailsOutcome? outcome,
  }) = _BookingDetailsState;
}

@freezed
sealed class BookingDetailsOutcome with _$BookingDetailsOutcome {
  /// [closesDetails] when there is nothing left to show for the booking.
  const factory BookingDetailsOutcome.success(
    int bookingId, {
    String? message,
    @Default(false) bool closesDetails,
  }) = BookingDetailsSuccess;

  /// [mayHaveChanged] when part of the action may have been saved before it
  /// failed.
  ///
  /// [error] carries the raw API payload when the failure has structured
  /// detail worth rendering (an insufficient-stock conflict), and [products]
  /// the booked items it should be resolved against.
  const factory BookingDetailsOutcome.failure(
    int bookingId,
    String message, {
    @Default(false) bool mayHaveChanged,
    dynamic error,
    List<ProductInfoEntity>? products,
  }) = BookingDetailsFailure;
}
