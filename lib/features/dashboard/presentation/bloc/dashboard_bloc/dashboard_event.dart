part of 'dashboard_bloc.dart';

@freezed
abstract class DashboardEvent with _$DashboardEvent {
  /// Load initial desktop dashboard data using v4 API.
  ///
  /// [useOldState] reloads quietly: loaded data stays on screen meanwhile,
  /// and also if the reload fails.
  const factory DashboardEvent.loadDashboardData({
    @Default(false) bool useOldState,
  }) = _LoadDashboardData;

  /// Load the next page of each list (from the loaded state's `nextPage`)
  const factory DashboardEvent.loadDashboardNextPageData() =
      _LoadDashboardNextPageData;

  const factory DashboardEvent.bookingChanged(BookingChange change) =
      _BookingChanged;

  const factory DashboardEvent.loadIfNot() = _LoadIfNot;
}
