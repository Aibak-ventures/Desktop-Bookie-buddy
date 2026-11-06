import 'dart:typed_data';

import 'package:bookie_buddy_shared/core/core/common/utils/cancellation_token.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_report_request_entity/booking_report_request_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/repositories/i_booking_repository.dart';

/// Generates the booking PDF report on the server and returns its bytes.
class DownloadBookingReportUseCase {
  final IBookingRepository _repository;
  const DownloadBookingReportUseCase(this._repository);

  Future<Uint8List> call({
    required BookingReportRequestEntity request,
    CancellationToken? cancelToken,
  }) => _repository.downloadBookingReport(
    request: request,
    cancelToken: cancelToken,
  );
}
