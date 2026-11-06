import 'package:bookie_buddy_web/core/constants/endpoints/api_config.dart';

/// Server-side (async) PDF report endpoints. Generating a report returns a
/// `task_id` that is polled via [downloadPdfUsingTaskId] until a
/// `download_url` is ready.
final class PdfEndpoints {
  const PdfEndpoints();

  static const _root = '${ApiConfig.v3}/pdf/';
  static const _exportPdf = 'export/pdf';

  String downloadPdfUsingTaskId(String taskId) => '${_root}status/$taskId/';

  // bookings
  String get generateBookingsPdfLink => '${_root}bookings/$_exportPdf/';
}
