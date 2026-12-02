import 'dart:developer';

import 'package:bookie_buddy_web/utils/extensions/string_extensions.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

final class OpenExternalApplications {
  const OpenExternalApplications._();

  static const webOnlyWindowName = '_blank';

  static Future<void> launchEmail({
    required String mailTo,
    String? subject,
    String? body,
  }) async {
    final query =
        '${subject.isNotNullOrEmpty ? 'subject=$subject' : ''}&${body.isNotNullOrEmpty ? 'body=$body' : ''}';
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: mailTo,
      query: query.isNotNullOrEmpty ? query : null,
    );

    final canLaunch = await canLaunchUrl(emailUri);
    if (!canLaunch) {
      debugPrint('No direct email app found, trying anyway...');
    }
    try {
      await launchUrl(emailUri, webOnlyWindowName: webOnlyWindowName);
    } catch (e) {
      debugPrint('Error launching email app: $e ');
      rethrow;
    }
  }

  /// Opens [url] in the browser (a new tab on web).
  static Future<void> openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  /// Opens a WhatsApp chat with [phone] (E.164, e.g. `+919876543210`;
  /// any non-digits are dropped), or WhatsApp's share screen when there is
  /// no phone. [message] pre-fills the text.
  static Future<void> launchWhatsApp({String? phone, String? message}) async {
    final digits = phone?.toWaPhone ?? '';
    final base = digits.isEmpty
        ? 'https://api.whatsapp.com/send'
        : 'https://wa.me/$digits';
    // encodeComponent, not queryParameters: spaces must be %20, not `+`.
    final text = message.isNotNullOrEmpty
        ? '?text=${Uri.encodeComponent(message!)}'
        : '';
    final uri = Uri.parse('$base$text');
    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
        webOnlyWindowName: webOnlyWindowName,
      );
    } else {
      debugPrint('WhatsApp not available');
    }
  }

  /// Dials [phone] (E.164, e.g. `+919876543210`).
  static Future<void> makePhoneCall({required String phone}) async {
    final uri = Uri(scheme: 'tel', path: phone.trim());
    try {
      if (await canLaunchUrl(uri)) {
        // No window name: on web, `tel:` then opens in place instead of
        // leaving an empty tab behind.
        await launchUrl(uri);
      } else {
        throw 'Could not launch $uri';
      }
    } catch (e, stack) {
      log(e.toString(), stackTrace: stack);
    }
  }
}
