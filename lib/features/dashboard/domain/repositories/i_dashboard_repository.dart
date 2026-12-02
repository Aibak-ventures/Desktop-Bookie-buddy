import 'package:bookie_buddy_web/features/dashboard/domain/entities/desktop_dashboard_entity/desktop_dashboard_entity.dart';

abstract interface class IDashboardRepository {
  Future<DesktopDashboardEntity> getDashboardDesktopData({
    DashboardNextPageEntity? nextPage,
  });
}
