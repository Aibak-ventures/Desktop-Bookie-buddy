part of 'dashboard_bloc.dart';

@freezed
abstract class DashboardState with _$DashboardState {
  const factory DashboardState.loading() = _Loading;

  const factory DashboardState.loaded({
    required Map<String, List<BookingEntity>> upcomingGrouped,
    required Map<String, List<BookingEntity>> returnsGrouped,
    required DesktopDashboardCarouselEntity carouselData,
    required DashboardNextPageEntity? nextPage,
    @Default(false) bool isPaginating,
  }) = _Loaded;

  const factory DashboardState.error(String error) = _Error;
}

extension DashboardStateX on DashboardState {
  /// `null` unless loaded.
  PagingPosition? get paging => mapOrNull(
    loaded: (s) => (isPaginating: s.isPaginating, nextPage: s.nextPage),
  );
}
