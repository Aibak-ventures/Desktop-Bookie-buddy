import 'package:bookie_buddy_web/features/dashboard/domain/entities/desktop_dashboard_entity/desktop_dashboard_entity.dart';
import 'package:bookie_buddy_web/features/dashboard/domain/repositories/i_dashboard_repository.dart';

class GetDashboardDesktopDataUseCase {
  final IDashboardRepository _repository;

  GetDashboardDesktopDataUseCase(this._repository);

  Future<DesktopDashboardEntity> call({
    DashboardNextPageEntity? nextPage,
  }) async {
    return await _repository.getDashboardDesktopData(nextPage: nextPage);
  }
}
