import 'dart:io';
import 'dart:typed_data';

import 'package:bookie_buddy_web/core/common/widgets/global_loading_overlay.dart';
import 'package:bookie_buddy_web/core/di/app_dependencies.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/get_booking_invoice_pdf_bytes_usecase.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_type.dart';
import 'package:bookie_buddy_web/features/sales/domain/usecases/get_sale_invoice_pdf_usecase.dart';
import 'package:bookie_buddy_web/utils/extensions/context_extensions.dart';
import 'package:bookie_buddy_web/utils/open_pdf_in_new_tab.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';

/// Invoice actions for a saved order of any [OrderType].
abstract final class OrderInvoiceActions {
  /// Opens the invoice PDF of order [id]: a new browser tab on web, or the
  /// OS's PDF viewer elsewhere. Shows a loader, and a snackbar on failure.
  static Future<void> openInvoicePdf(
    BuildContext context, {
    required OrderType type,
    required int id,
  }) async {
    final fileName = '${type.recordName.toLowerCase()}_invoice_$id.pdf';
    GlobalLoadingOverlay.show(context, text: 'Preparing invoice...');
    try {
      final bytes = await _fetchPdf(type, id);
      GlobalLoadingOverlay.hide();
      if (kIsWeb) {
        openPdfInNewTab(bytes, fileName);
        return;
      }
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/$fileName');
      await file.writeAsBytes(bytes);
      await OpenFile.open(file.path);
    } catch (e) {
      GlobalLoadingOverlay.hide();
      if (context.mounted) {
        context.showSnackBar('Failed to open invoice: $e', isError: true);
      }
    }
  }

  static Future<Uint8List> _fetchPdf(OrderType type, int id) =>
      type == OrderType.sales
      ? getIt<GetSaleInvoicePdfUseCase>()(id)
      : getIt<GetBookingInvoicePdfBytesUseCase>()(id);
}
