import 'dart:developer';
import 'dart:typed_data';

import 'package:bookie_buddy_shared/core/core/common/utils/cancellation_token.dart';
import 'package:bookie_buddy_web/core/common/models/custom_response_model/custom_response_model.dart';
import 'package:bookie_buddy_web/core/constants/enums/report_generation_status_enum.dart';
import 'package:bookie_buddy_web/utils/network/dio_client/dio_config.dart';
import 'package:dio/dio.dart';

/// Shared "generate report -> poll task -> download file" flow used by the
/// backend's async PDF reports (`/api/v3/pdf/.../export/pdf/`).
///
/// Mirrors the mobile app's `generateAndDownloadReport` /
/// `pollAndDownloadReport`, but returns the file's bytes instead of a local
/// file path (the desktop app runs on web).
final class PdfReportDownloader {
  const PdfReportDownloader._();

  static const _maxPollAttempts = 30;
  static const _pollInterval = Duration(seconds: 2);

  /// Reads the generate-link [response] (already decoded), polls
  /// [statusPath] until a `download_url` is available, then downloads it.
  static Future<Uint8List> resolveAndDownload({
    required Dio dio,
    required CustomResponseModel response,
    required String Function(String taskId) statusPath,
    String reportLabel = 'report',
    CancellationToken? cancelToken,
  }) async {
    if (!response.status.isSuccess) {
      log('Generate $reportLabel failed: ${response.devMessage}');
      throw (response.message?.isNotEmpty ?? false)
          ? response.message!
          : 'Failed to generate $reportLabel.';
    }

    final data = response.data as Map? ?? const {};
    final status = ReportGenerationStatus.fromJson(data['status'] as String?);
    String? downloadUrl = status.isCompleted
        ? data['download_url'] as String?
        : null;

    if (downloadUrl == null || downloadUrl.isEmpty) {
      final taskId = data['task_id'] as String?;
      if (taskId == null || taskId.isEmpty) {
        throw 'Failed to generate $reportLabel.';
      }
      downloadUrl = await _pollForDownloadUrl(
        dio: dio,
        path: statusPath(taskId),
        reportLabel: reportLabel,
        cancelToken: cancelToken,
      );
    }

    _throwIfCancelled(cancelToken);
    // The download URL is usually a pre-signed storage link, so use a plain
    // Dio without the app's auth interceptor.
    final fileResponse = await DioClient.newDio().get<List<int>>(
      downloadUrl,
      cancelToken: cancelToken?.dioToken,
      options: Options(
        responseType: ResponseType.bytes,
        receiveTimeout: const Duration(minutes: 2),
      ),
    );
    final bytes = fileResponse.data;
    if (bytes == null || bytes.isEmpty) {
      throw 'Downloaded $reportLabel is empty.';
    }
    return Uint8List.fromList(bytes);
  }

  static Future<String> _pollForDownloadUrl({
    required Dio dio,
    required String path,
    required String reportLabel,
    CancellationToken? cancelToken,
  }) async {
    for (var attempt = 1; attempt <= _maxPollAttempts; attempt++) {
      _throwIfCancelled(cancelToken);
      final res = await dio.get(path, cancelToken: cancelToken?.dioToken);
      final body = CustomResponseModel.fromJson(res.data);
      final data = body.data as Map? ?? const {};
      final status = ReportGenerationStatus.fromJson(data['status'] as String?);
      log('Polling $reportLabel status (attempt $attempt): ${status.value}');

      if (status.isGenerating) {
        await Future.delayed(_pollInterval);
        continue;
      }
      if (!body.status.isSuccess || !status.isCompleted) {
        throw (body.message?.isNotEmpty ?? false)
            ? body.message!
            : 'Failed to generate $reportLabel.';
      }
      final url = data['download_url'] as String?;
      if (url == null || url.isEmpty) {
        throw 'Download link for $reportLabel is not available.';
      }
      return url;
    }
    throw 'Generating $reportLabel is taking too long. Please try again.';
  }

  static void _throwIfCancelled(CancellationToken? token) {
    if (token?.isCancelled ?? false) throw 'Download cancelled.';
  }
}
