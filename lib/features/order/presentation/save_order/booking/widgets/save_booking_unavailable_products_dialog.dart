import 'package:bookie_buddy_shared/core/core/common/utils/date_time_pattern_extensions.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/main_service_type_enums.dart';
import 'package:bookie_buddy_web/core/common/widgets/custom_network_image.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_selected_entity/product_selected_entity.dart';
import 'package:bookie_buddy_web/utils/extensions/number_extensions.dart';
import 'package:material_ui/material_ui.dart';

/// Lists the cart lines that aren't available for the new dates (copied
/// from the old booking screen's dialog). The user removes them or keeps
/// them; it can't be dismissed otherwise.
class SaveBookingUnavailableProductsDialog extends StatelessWidget {
  const SaveBookingUnavailableProductsDialog._({
    required this.lines,
    required this.pickupDate,
    required this.returnDate,
  });

  final List<ProductSelectedEntity> lines;

  /// The booking's own dates (not the cooling-widened ones checked).
  final DateTime pickupDate;
  final DateTime returnDate;

  /// Shows the dialog; `true` when the user chose to remove the [lines].
  static Future<bool> show(
    BuildContext context, {
    required List<ProductSelectedEntity> lines,
    required DateTime pickupDate,
    required DateTime returnDate,
  }) async =>
      await showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (_) => SaveBookingUnavailableProductsDialog._(
          lines: lines,
          pickupDate: pickupDate,
          returnDate: returnDate,
        ),
      ) ??
      false;

  @override
  Widget build(BuildContext context) => Dialog(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 700, maxHeight: 520),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              spacing: 10,
              children: [
                Icon(
                  Icons.warning_amber_rounded,
                  color: Colors.orange,
                  size: 28,
                ),
                Expanded(
                  child: Text(
                    'Unavailable Products',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              'The product is already booked on '
              '${pickupDate.uiFormat()} - ${returnDate.uiFormat()}',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
            ),
            const SizedBox(height: 16),
            const Divider(),
            Flexible(
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: lines.length,
                separatorBuilder: (_, _) => const Divider(height: 1),
                itemBuilder: (_, index) => _LineTile(line: lines[index]),
              ),
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              spacing: 8,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: Text(
                    lines.length > 1 ? 'Remove All' : 'Remove Product',
                    style: TextStyle(
                      color: Colors.red.shade600,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: const Text('Keep Selected'),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

/// Image, name, category and model (size for dresses), and the price.
class _LineTile extends StatelessWidget {
  const _LineTile({required this.line});

  final ProductSelectedEntity line;

  @override
  Widget build(BuildContext context) {
    final product = line.variant;
    final detailStyle = TextStyle(fontSize: 12, color: Colors.grey.shade600);
    final category = product.category;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CustomNetworkImage(
              imageUrl: product.productImage ?? '',
              height: 64,
              width: 64,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Category: ${category != null && category.isNotEmpty ? category : '-'}',
                  style: detailStyle,
                ),
                Text(
                  product.mainServiceType.isDress
                      ? 'Size: ${product.variantAttribute ?? '-'}'
                      : 'Model: ${product.model ?? '-'}',
                  style: detailStyle,
                ),
              ],
            ),
          ),
          Text(
            line.amount.toCurrency(),
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.purple,
            ),
          ),
        ],
      ),
    );
  }
}
