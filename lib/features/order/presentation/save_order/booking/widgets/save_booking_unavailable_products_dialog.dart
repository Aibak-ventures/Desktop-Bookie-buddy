import 'package:bookie_buddy_shared/core/core/common/utils/date_time_pattern_extensions.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/main_service_type_enums.dart';
import 'package:bookie_buddy_web/core/common/widgets/custom_network_image.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_selected_entity/product_selected_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_variant_conflict_entity/product_variant_conflict_entity.dart';
import 'package:bookie_buddy_web/utils/extensions/number_extensions.dart';
import 'package:material_ui/material_ui.dart';

/// What the user chose in [SaveBookingUnavailableProductsDialog].
sealed class SaveBookingUnavailableChoice {
  const SaveBookingUnavailableChoice();
}

/// Remove the unavailable lines from the cart.
class SaveBookingRemoveUnavailable extends SaveBookingUnavailableChoice {
  const SaveBookingRemoveUnavailable();
}

/// Keep the lines as they are.
class SaveBookingKeepUnavailable extends SaveBookingUnavailableChoice {
  const SaveBookingKeepUnavailable();
}

/// Keep the lines and open the conflicting booking [bookingId].
class SaveBookingOpenConflict extends SaveBookingUnavailableChoice {
  const SaveBookingOpenConflict(this.bookingId);

  final int bookingId;
}

/// Lists the cart lines that aren't available for the booking's dates and,
/// under each, the bookings holding it then. A booking can be opened from
/// its row. It can't be dismissed without a choice.
class SaveBookingUnavailableProductsDialog extends StatelessWidget {
  const SaveBookingUnavailableProductsDialog._({
    required this.lines,
    required this.conflictsByVariantId,
    required this.pickupDate,
    required this.returnDate,
  });

  final List<ProductSelectedEntity> lines;

  /// The bookings holding each line's variant, by variant id.
  final Map<int, List<ProductVariantConflictEntity>> conflictsByVariantId;

  /// The booking's own dates (not the cooling-widened ones checked).
  final DateTime pickupDate;
  final DateTime returnDate;

  static Future<SaveBookingUnavailableChoice> show(
    BuildContext context, {
    required List<ProductSelectedEntity> lines,
    required Map<int, List<ProductVariantConflictEntity>> conflictsByVariantId,
    required DateTime pickupDate,
    required DateTime returnDate,
  }) async =>
      await showDialog<SaveBookingUnavailableChoice>(
        context: context,
        barrierDismissible: false,
        builder: (_) => SaveBookingUnavailableProductsDialog._(
          lines: lines,
          conflictsByVariantId: conflictsByVariantId,
          pickupDate: pickupDate,
          returnDate: returnDate,
        ),
      ) ??
      const SaveBookingKeepUnavailable();

  @override
  Widget build(BuildContext context) => Dialog(
    backgroundColor: Colors.white,
    surfaceTintColor: Colors.transparent,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 680, maxHeight: 640),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Header(
            count: lines.length,
            pickupDate: pickupDate,
            returnDate: returnDate,
          ),
          Divider(height: 1, color: Colors.grey.shade200),
          Flexible(
            child: ListView.separated(
              shrinkWrap: true,
              padding: const EdgeInsets.all(20),
              itemCount: lines.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (_, index) {
                final line = lines[index];
                return _LineCard(
                  line: line,
                  conflicts:
                      conflictsByVariantId[line.variant.variantId] ?? const [],
                );
              },
            ),
          ),
          Divider(height: 1, color: Colors.grey.shade200),
          _Footer(count: lines.length),
        ],
      ),
    ),
  );
}

/// Warning badge, title, and the booking's own dates.
class _Header extends StatelessWidget {
  const _Header({
    required this.count,
    required this.pickupDate,
    required this.returnDate,
  });

  final int count;
  final DateTime pickupDate;
  final DateTime returnDate;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 14,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.orange.shade50,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            Icons.event_busy_rounded,
            color: Colors.orange.shade700,
            size: 24,
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 6,
            children: [
              Text(
                count > 1
                    ? '$count products are unavailable'
                    : 'Product is unavailable',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 6,
                runSpacing: 4,
                children: [
                  Text(
                    'Already booked for your dates',
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                  ),
                  _Pill(
                    icon: Icons.calendar_today_rounded,
                    text: '${pickupDate.uiFormat()} – ${returnDate.uiFormat()}',
                    color: AppColors.purple,
                    background: AppColors.purpleLight,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

/// Remove (destructive, outlined) and Keep (primary).
class _Footer extends StatelessWidget {
  const _Footer({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
    child: Row(
      spacing: 10,
      children: [
        Expanded(
          child: Text(
            'Tap a booking to open it.',
            style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
          ),
        ),
        OutlinedButton.icon(
          onPressed: () =>
              Navigator.of(context).pop(const SaveBookingRemoveUnavailable()),
          icon: const Icon(
            Icons.delete_outline_rounded,
            size: 18,
            color: AppColors.red,
          ),
          label: Text(count > 1 ? 'Remove all' : 'Remove'),
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.red,
            side: const BorderSide(color: AppColors.redLight),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        FilledButton(
          onPressed: () =>
              Navigator.of(context).pop(const SaveBookingKeepUnavailable()),
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.purple,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: const Text('Keep selected'),
        ),
      ],
    ),
  );
}

/// One unavailable line: the product, how many are needed vs free, and the
/// bookings holding it.
class _LineCard extends StatelessWidget {
  const _LineCard({required this.line, required this.conflicts});

  final ProductSelectedEntity line;
  final List<ProductVariantConflictEntity> conflicts;

  @override
  Widget build(BuildContext context) {
    final product = line.variant;
    final category = product.category;
    final detail = product.mainServiceType.isDress
        ? 'Size ${product.variantAttribute ?? '-'}'
        : product.model;
    final subtitle = [
      if (category != null && category.isNotEmpty) category,
      if (detail != null && detail.isNotEmpty) detail,
    ].join(' · ');
    final available = product.remainingStock;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              spacing: 12,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: CustomNetworkImage(
                    imageUrl: product.productImage ?? '',
                    height: 56,
                    width: 56,
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 3,
                    children: [
                      Text(
                        product.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (subtitle.isNotEmpty)
                        Text(
                          subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade600,
                          ),
                        ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  spacing: 6,
                  children: [
                    Text(
                      line.amount.toCurrency(),
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.purple,
                      ),
                    ),
                    if (available != null)
                      _Pill(
                        text: 'Need ${line.quantity} · $available free',
                        color: AppColors.red,
                        background: AppColors.redLight.withValues(alpha: .5),
                      ),
                  ],
                ),
              ],
            ),
          ),
          if (conflicts.isNotEmpty)
            Container(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                border: Border(top: BorderSide(color: Colors.grey.shade200)),
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(12),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 8,
                children: [
                  Text(
                    conflicts.length > 1
                        ? 'BOOKED IN ${conflicts.length} BOOKINGS'
                        : 'BOOKED IN',
                    style: TextStyle(
                      fontSize: 11,
                      letterSpacing: .6,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey.shade500,
                    ),
                  ),
                  for (final conflict in conflicts)
                    _ConflictTile(conflict: conflict),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// One booking holding the line: invoice, client, units, dates and status.
/// Tapping it closes the dialog and opens that booking.
class _ConflictTile extends StatelessWidget {
  const _ConflictTile({required this.conflict});

  final ProductVariantConflictEntity conflict;

  @override
  Widget build(BuildContext context) {
    final muted = TextStyle(fontSize: 12, color: Colors.grey.shade600);
    final pickup = conflict.pickupAt;
    final returnAt = conflict.returnAt;
    final blockedUntil = conflict.blockedUntil;
    final client = conflict.clientName;
    final status = conflict.deliveryStatus;
    final hasCooling =
        blockedUntil != null &&
        returnAt != null &&
        blockedUntil.isAfter(returnAt);
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        hoverColor: AppColors.purpleLightShade,
        onTap: () =>
            Navigator.of(context)
                .pop(SaveBookingOpenConflict(conflict.bookingId)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            spacing: 12,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4,
                  children: [
                    Row(
                      spacing: 8,
                      children: [
                        Text(
                          '#${conflict.invoiceId ?? conflict.bookingId}',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppColors.purple,
                          ),
                        ),
                        if (client != null && client.isNotEmpty)
                          Flexible(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              spacing: 4,
                              children: [
                                Icon(
                                  Icons.person_outline_rounded,
                                  size: 14,
                                  color: Colors.grey.shade600,
                                ),
                                Flexible(
                                  child: Text(
                                    client,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        if (conflict.quantity > 0)
                          Text(
                            '× ${conflict.quantity}',
                            style: muted.copyWith(fontWeight: FontWeight.w600),
                          ),
                      ],
                    ),
                    if (pickup != null && returnAt != null)
                      Row(
                        spacing: 4,
                        children: [
                          Icon(
                            Icons.schedule_rounded,
                            size: 14,
                            color: Colors.grey.shade500,
                          ),
                          Flexible(
                            child: Text(
                              '${pickup.fullDateTime()}  →  '
                              '${returnAt.fullDateTime()}',
                              style: muted,
                            ),
                          ),
                        ],
                      ),
                    if (hasCooling)
                      Row(
                        spacing: 4,
                        children: [
                          Icon(
                            Icons.ac_unit_rounded,
                            size: 13,
                            color: Colors.blueGrey.shade400,
                          ),
                          Flexible(
                            child: Text(
                              'Cooling till ${blockedUntil.fullDateTime()}',
                              style: muted.copyWith(
                                color: Colors.blueGrey.shade500,
                              ),
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
              if (status != null)
                _Pill(
                  text: status.label,
                  color: Colors.grey.shade700,
                  background: Colors.grey.shade100,
                ),
              Icon(
                Icons.chevron_right_rounded,
                size: 20,
                color: Colors.grey.shade400,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A small rounded label, optionally with a leading icon.
class _Pill extends StatelessWidget {
  const _Pill({
    required this.text,
    required this.color,
    required this.background,
    this.icon,
  });

  final String text;
  final Color color;
  final Color background;
  final IconData? icon;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(
      color: background,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 4,
      children: [
        if (icon != null) Icon(icon, size: 12, color: color),
        Text(
          text,
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ],
    ),
  );
}
