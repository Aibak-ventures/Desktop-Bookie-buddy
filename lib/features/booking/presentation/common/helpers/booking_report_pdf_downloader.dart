import 'dart:developer';
import 'dart:io';

import 'package:bookie_buddy_web/core/common/widgets/global_loading_overlay.dart';
import 'package:bookie_buddy_web/core/di/app_dependencies.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_report_request_entity/booking_report_request_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/download_booking_report_usecase.dart';
import 'package:bookie_buddy_web/utils/download_file.dart';
import 'package:bookie_buddy_web/utils/extensions/context_extensions.dart';
import 'package:bookie_buddy_web/utils/extensions/date_time_extensions.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';

/// Downloads the booking PDF report. The filter dialog that collects the
/// report options lives on the bookings screen (shared with list filtering).
final class BookingReportPdfDownloader {
  const BookingReportPdfDownloader._();

  /// Generates the booking PDF report for [request] and saves it, showing
  /// a loading overlay meanwhile and a snackbar on success/failure.
  static Future<void> download(
    BuildContext context,
    BookingReportRequestEntity request,
  ) async {
    GlobalLoadingOverlay.show(
      context,
      text: 'Generating ${request.status.label} bookings report...',
    );
    try {
      final bytes = await getIt<DownloadBookingReportUseCase>()(
        request: request,
      );
      final fileName = _fileName(request);

      if (kIsWeb) {
        downloadFileWeb(bytes, fileName);
      } else {
        final dir =
            await getDownloadsDirectory() ?? await getTemporaryDirectory();
        final file = File('${dir.path}/$fileName');
        await file.writeAsBytes(bytes);
        await OpenFile.open(file.path);
      }
      if (context.mounted) {
        context.showSnackBar('Booking report downloaded.');
      }
    } catch (e, stack) {
      log('Error downloading booking report: $e', stackTrace: stack);
      if (context.mounted) {
        context.showSnackBar(e.toString(), isError: true);
      }
    } finally {
      GlobalLoadingOverlay.hide();
    }
  }

  static String _fileName(BookingReportRequestEntity request) {
    final range = request.startDate != null && request.endDate != null
        ? '_${request.startDate!.format()}_to_${request.endDate!.format()}'
        : '';
    final mode = request.purchaseMode != null
        ? '_${request.purchaseMode!.value}'
        : '';
    return 'booking_report_${request.status.value}$mode$range.pdf';
  }
}
