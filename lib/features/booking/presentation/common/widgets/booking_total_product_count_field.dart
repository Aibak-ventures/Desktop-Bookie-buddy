import 'package:bookie_buddy_shared/core/core/constants/enums/main_service_type_enums.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/helpers/booking_text_field_builder.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_selected_entity/product_selected_entity.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

/// "Total product count" section for the new/edit booking side panel.
///
/// Only shown when a selected product's service type has a total product
/// count (jewellery — mirrors the mobile app's
/// `MainServiceType.hasTotalProductCount`).
class BookingTotalProductCountField extends StatelessWidget {
  const BookingTotalProductCountField({
    super.key,
    required this.selectedProductsNotifier,
    required this.controller,
  });

  final ValueListenable<List<ProductSelectedEntity>> selectedProductsNotifier;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<ProductSelectedEntity>>(
      valueListenable: selectedProductsNotifier,
      builder: (context, products, _) {
        final hasCount = products.hasServiceType((t) => t.hasTotalProductCount);
        if (!hasCount) return const SizedBox.shrink();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BookingTextFieldBuilder.buildSectionHeader(
              'Total product count',
              optional: true,
            ),
            const SizedBox(height: 8),
            BookingTextFieldBuilder.buildRightPanelTextField(
              controller: controller,
              hint: 'Total Product Count',
              isNumber: true,
            ),
            const SizedBox(height: 14),
          ],
        );
      },
    );
  }
}
