import 'dart:io';
import 'dart:typed_data';

import 'package:bookie_buddy_web/utils/open_pdf_in_new_tab.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';

/// Shows a generated PDF: a new browser tab on web, or the OS's default PDF
/// viewer (through a temp file named [fileName]) elsewhere.
final class PdfOpener {
  const PdfOpener._();

  static Future<void> open(Uint8List bytes, String fileName) async {
    if (kIsWeb) {
      openPdfInNewTab(bytes, fileName);
      return;
    }
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$fileName');
    await file.writeAsBytes(bytes);
    await OpenFile.open(file.path);
  }
}
