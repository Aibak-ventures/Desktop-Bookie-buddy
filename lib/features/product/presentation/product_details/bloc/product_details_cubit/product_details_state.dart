part of 'product_details_cubit.dart';

@freezed
abstract class ProductDetailsState with _$ProductDetailsState {
  const factory ProductDetailsState.initial() = _Initial;
  const factory ProductDetailsState.loading() = _Loading;
  const factory ProductDetailsState.loaded({
    required ProductEntity product,
    @Default([]) List<BookingEntity> bookings,
    @Default([]) List<ProductMonthlyDataEntity> monthlySummary,
    String? nextPageUrl,
    @Default(false) bool isPaginatingBookings,
  }) = _Loaded;
  const factory ProductDetailsState.error({required String message}) = _Error;
}
