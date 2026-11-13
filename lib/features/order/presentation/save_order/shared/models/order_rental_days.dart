import 'package:bookie_buddy_web/features/product/domain/entities/product_selected_entity/product_selected_entity.dart';
import 'package:material_ui/material_ui.dart';

/// What the products table's Days column shows and changes: the rental
/// days (on every row, as the old screens did), what each line's total is
/// multiplied by, and the − / + for the days added by hand.
abstract interface class OrderRentalDays implements Listenable {
  /// The days shown in the column.
  int get effectiveRentalDays;

  /// What [line]'s total is multiplied by.
  int daysFor(ProductSelectedEntity line);

  /// Whether the − / + are shown.
  bool get canChangeExtraDays;

  /// Whether − is enabled (there are days added by hand).
  bool get canRemoveExtraDay;

  void addExtraDay();
  void removeExtraDay();
}
