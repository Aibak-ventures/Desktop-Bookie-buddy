import 'dart:developer';

import 'package:bookie_buddy_web/core/common/models/custom_response_model/custom_response_model.dart';
import 'package:bookie_buddy_web/core/constants/endpoints/api_endpoints.dart';
import 'package:bookie_buddy_web/core/constants/endpoints/bookings_endpoints.dart';
import 'package:dio/dio.dart';

class DashboardRemoteDatasource {
  final Dio _dio;

  DashboardRemoteDatasource({required Dio dio}) : _dio = dio;

  BookingsEndpoints get _endpoint => ApiEndpoints.bookings;

  /// Fetches the desktop dashboard: the first page, or the given page of
  /// each list (both are always sent together).
  Future<CustomResponseModel> fetchDesktopDashboardData({
    ({int upcomingPage, int ongoingPage})? nextPage,
  }) async {
    try {
      final response = await _dio.get(
        _endpoint.desktopDashboard,
        queryParameters: switch (nextPage) {
          null => {'page': 1},
          (:final upcomingPage, :final ongoingPage) => {
            'upcoming_page': upcomingPage,
            'ongoing_page': ongoingPage,
          },
        },
      );
      return CustomResponseModel.fromJson(
        response.data as Map<String, dynamic>,
      );
    } catch (e, stack) {
      log('Error fetching desktop dashboard: $e', stackTrace: stack);
      rethrow;
    }
  }
}
