import 'package:bookie_buddy_web/features/product/domain/entities/product_selected_entity/product_selected_entity.dart';
import 'package:material_ui/material_ui.dart';

/// What the products table multiplies each line's total by (the booking's
/// rental days, for services rented by date). Notifies when it changes.
abstract interface class OrderRentalDays implements Listenable {
  int daysFor(ProductSelectedEntity line);
}
