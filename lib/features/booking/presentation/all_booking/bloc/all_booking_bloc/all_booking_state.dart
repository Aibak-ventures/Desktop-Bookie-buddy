part of 'all_booking_bloc.dart';

@freezed
abstract class AllBookingState with _$AllBookingState {
  const factory AllBookingState.initial() = _Initial;
  const factory AllBookingState.loading() = _Loading;
  const factory AllBookingState.loaded({
    required List<DesktopBookingItemEntity> bookings,
    String? nextPageUrl,
    @Default(false) bool isPaginating,
    String? startDate,
    String? endDate,
    String? searchQuery,
    BookingListFilter? status,
    PurchaseMode? purchaseMode,
    StatusCountsEntity? statusCounts,
  }) = _Loaded;
  const factory AllBookingState.error(String error) = _Error;
}

extension AllBookingStateX on AllBookingState {
  /// `null` unless loaded.
  PagingPosition? get paging => mapOrNull(
    loaded: (s) => (isPaginating: s.isPaginating, nextPage: s.nextPageUrl),
  );
}
