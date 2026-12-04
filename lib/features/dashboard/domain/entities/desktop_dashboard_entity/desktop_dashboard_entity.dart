import 'package:bookie_buddy_web/features/booking/domain/entities/booking_entity/booking_entity.dart';
import 'package:bookie_buddy_web/features/dashboard/domain/entities/desktop_dashboard_carousel_entity/desktop_dashboard_carousel_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'desktop_dashboard_entity.freezed.dart';

@freezed
abstract class DesktopDashboardEntity with _$DesktopDashboardEntity {
  const factory DesktopDashboardEntity({
    required List<BookingEntity> upcoming,
    required List<BookingEntity> ongoingBookings,
    required DesktopDashboardCarouselEntity carouselData,

    /// The pages to load next; `null` when both lists are fully loaded.
    required DashboardNextPageEntity? nextPage,
  }) = _DesktopDashboardEntity;
}

/// The next page of each dashboard list. The API pages both lists in one
/// request, so both numbers are always sent; a list with no more pages
/// keeps its current one (and its `hasMore…` is false).
@freezed
abstract class DashboardNextPageEntity with _$DashboardNextPageEntity {
  const factory DashboardNextPageEntity({
    required int upcomingPage,
    required int ongoingPage,
    required bool hasMoreUpcoming,
    required bool hasMoreOngoing,
  }) = _DashboardNextPageEntity;
}
