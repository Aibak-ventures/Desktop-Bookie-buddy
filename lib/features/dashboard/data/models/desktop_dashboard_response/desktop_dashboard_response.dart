import 'package:bookie_buddy_web/features/booking/data/models/booking_model/booking_model.dart';
import 'package:bookie_buddy_web/features/dashboard/domain/entities/desktop_dashboard_carousel_entity/desktop_dashboard_carousel_entity.dart';
import 'package:bookie_buddy_web/features/dashboard/domain/entities/desktop_dashboard_entity/desktop_dashboard_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'desktop_dashboard_response.freezed.dart';
part 'desktop_dashboard_response.g.dart';

@freezed
abstract class DesktopDashboardResponse with _$DesktopDashboardResponse {
  const factory DesktopDashboardResponse({
    @JsonKey(name: 'upcoming') required List<BookingsModel> upcoming,
    @JsonKey(name: 'ongoing_bookings')
    required List<BookingsModel> ongoingBookings,
    @JsonKey(name: 'upcoming_count') required int upcomingCount,
    @JsonKey(name: 'alteration_booking_count')
    required int alterationBookingCount,
    @JsonKey(name: 'completed_count') required int completedCount,
    @JsonKey(name: 'expired_count') required int expiredCount,
    @JsonKey(name: 'pagination') required DesktopDashboardPagination pagination,
  }) = _DesktopDashboardResponse;

  factory DesktopDashboardResponse.fromJson(Map<String, dynamic> json) =>
      _$DesktopDashboardResponseFromJson(json);
}

@freezed
abstract class DesktopDashboardCarouselModel
    with _$DesktopDashboardCarouselModel {
  const factory DesktopDashboardCarouselModel({
    required int upcomingCount,
    required int alterationBookingCount,
    required int completedCount,
    required int expiredCount,
  }) = _DesktopDashboardCarouselModel;

  factory DesktopDashboardCarouselModel.fromJson(Map<String, dynamic> json) =>
      _$DesktopDashboardCarouselModelFromJson(json);

  factory DesktopDashboardCarouselModel.empty() =>
      const DesktopDashboardCarouselModel(
        upcomingCount: 0,
        alterationBookingCount: 0,
        completedCount: 0,
        expiredCount: 0,
      );
}

@freezed
abstract class DesktopDashboardPagination with _$DesktopDashboardPagination {
  const factory DesktopDashboardPagination({
    @JsonKey(name: 'upcoming') required PaginationInfo upcoming,
    @JsonKey(name: 'ongoing') required PaginationInfo ongoing,
  }) = _DesktopDashboardPagination;

  factory DesktopDashboardPagination.fromJson(Map<String, dynamic> json) =>
      _$DesktopDashboardPaginationFromJson(json);
}

@freezed
abstract class PaginationInfo with _$PaginationInfo {
  const factory PaginationInfo({
    String? next,
    String? previous,
    required int count,
    @JsonKey(name: 'page_size') required int pageSize,
    @JsonKey(name: 'current_page') required int currentPage,
    @JsonKey(name: 'total_pages') required int totalPages,
    @JsonKey(name: 'start_index') required int startIndex,
    @JsonKey(name: 'end_index') required int endIndex,
  }) = _PaginationInfo;

  factory PaginationInfo.fromJson(Map<String, dynamic> json) =>
      _$PaginationInfoFromJson(json);
}

extension DesktopDashboardResponseExtensions on DesktopDashboardResponse {
  /// Converts to carousel data for overview cards.
  /// Uses pagination totals so the badge always shows the full count,
  /// not the count of items on the first page.
  DesktopDashboardCarouselModel get carouselData =>
      DesktopDashboardCarouselModel(
        upcomingCount: pagination.upcoming.count,
        alterationBookingCount: pagination.ongoing.count,
        completedCount: completedCount,
        expiredCount: expiredCount,
      );
}

extension DesktopDashboardCarouselModelMapper on DesktopDashboardCarouselModel {
  DesktopDashboardCarouselEntity toEntity() => DesktopDashboardCarouselEntity(
    upcomingCount: upcomingCount,
    alterationBookingCount: alterationBookingCount,
    completedCount: completedCount,
    expiredCount: expiredCount,
  );
}

extension DesktopDashboardResponseMapper on DesktopDashboardResponse {
  /// The next page of each list, or `null` when neither has more.
  DashboardNextPageEntity? get _nextPage {
    final hasMoreUpcoming = pagination.upcoming.next != null;
    final hasMoreOngoing = pagination.ongoing.next != null;
    if (!hasMoreUpcoming && !hasMoreOngoing) return null;
    return DashboardNextPageEntity(
      upcomingPage: pagination.upcoming.currentPage + (hasMoreUpcoming ? 1 : 0),
      ongoingPage: pagination.ongoing.currentPage + (hasMoreOngoing ? 1 : 0),
      hasMoreUpcoming: hasMoreUpcoming,
      hasMoreOngoing: hasMoreOngoing,
    );
  }

  DesktopDashboardEntity toEntity() => DesktopDashboardEntity(
    upcoming: upcoming.map((e) => e.toEntity()).toList(),
    ongoingBookings: ongoingBookings.map((e) => e.toEntity()).toList(),
    carouselData: carouselData.toEntity(),
    nextPage: _nextPage,
  );
}
