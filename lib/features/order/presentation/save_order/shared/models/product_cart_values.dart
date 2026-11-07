import 'package:bookie_buddy_web/features/product/domain/entities/product_selected_entity/product_selected_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_cart_values.freezed.dart';

/// Snapshot of the selected products (deep equality on the list).
@freezed
abstract class ProductCartValues with _$ProductCartValues {
  const factory ProductCartValues({
    @Default([]) List<ProductSelectedEntity> products,
  }) = _ProductCartValues;
}
