import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_details_entity/booking_details_entity.dart';
import 'package:bookie_buddy_web/core/constants/app_assets.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/utils/extensions/string_extensions.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

/// Customer details section for [BookingDetailsDrawer].
class BookingDetailsCustomerSection extends StatelessWidget {
  final BookingDetailsEntity booking;

  const BookingDetailsCustomerSection({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    final phone1Display = booking.client.phone1.formatPhoneNumber();
    final phone2Display = booking.client.phone2?.formatPhoneNumber();

    final place = booking.address?.trim();
    final hasPlace = place != null && place.isNotEmpty;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Customer details',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildInfoCell(label: 'Name', value: booking.client.name),
                    if (hasPlace) ...[
                      const SizedBox(height: 12),
                      _buildInfoCell(label: 'Place', value: place),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (phone1Display.isNotNullOrEmpty) ...[
                      _buildPhoneCell(
                        label: 'Phone 1',
                        phone: phone1Display,
                        e164: booking.client.phone1,
                      ),
                      const SizedBox(height: 12),
                    ],
                    if (phone2Display.isNotNullOrEmpty)
                      _buildPhoneCell(
                        label: 'Phone 2',
                        phone: phone2Display!,
                        e164: booking.client.phone2!,
                      ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCell({required String label, required String value}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  /// [phone] is shown; [e164] (the client's stored number) is dialled.
  Widget _buildPhoneCell({
    required String label,
    required String phone,
    required String e164,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(
              child: Text(
                phone,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            IconButton(
              icon: const Icon(
                LucideIcons.phone,
                size: 16,
                color: AppColors.purple,
              ),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              onPressed: () async {
                final uri = Uri.parse('tel:$e164');
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri);
                }
              },
            ),
            const SizedBox(width: 8),
            InkWell(
              onTap: () async {
                final waPhone = e164.startsWith('+') ? e164.substring(1) : e164;
                //TODO: move this to a helper function instead of duplicating and direclty using like this.
                final uri = Uri.parse('https://wa.me/$waPhone');
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri);
                }
              },
              child: SvgPicture.asset(
                AppAssets.whatsAppSvg,
                width: 18,
                height: 18,
                colorFilter: ColorFilter.mode(
                  Colors.green.shade600,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
