import 'dart:developer';

import 'package:bookie_buddy_web/features/dashboard/data/datasources/dashboard_remote_datasource.dart';
import 'package:bookie_buddy_web/features/dashboard/data/models/desktop_dashboard_response/desktop_dashboard_response.dart';
import 'package:bookie_buddy_web/features/dashboard/domain/entities/desktop_dashboard_entity/desktop_dashboard_entity.dart';
import 'package:bookie_buddy_web/features/dashboard/domain/repositories/i_dashboard_repository.dart';
import 'package:bookie_buddy_web/utils/safe_api_call.dart';

class DashboardRepositoryImpl implements IDashboardRepository {
  final DashboardRemoteDatasource _dashboardService;

  DashboardRepositoryImpl(this._dashboardService);

  /// Fetch new desktop dashboard data using v4 API
  @override
  Future<DesktopDashboardEntity> getDashboardDesktopData({
    DashboardNextPageEntity? nextPage,
  }) async {
    try {
      final response = await safeApiCall(
        () => _dashboardService.fetchDesktopDashboardData(
          nextPage: nextPage == null
              ? null
              : (
                  upcomingPage: nextPage.upcomingPage,
                  ongoingPage: nextPage.ongoingPage,
                ),
        ),
      );
      if (!response.status.isSuccess) {
        log('Failed to fetch desktop dashboard data: ${response.devMessage}');
        throw response.message ?? 'Failed to fetch dashboard data';
      }

      return DesktopDashboardResponse.fromJson(
        response.data as Map<String, dynamic>,
      ).toEntity();
    } catch (e, stack) {
      log('Error loading desktop dashboard data: $e', stackTrace: stack);
      rethrow;
    }
  }
}
