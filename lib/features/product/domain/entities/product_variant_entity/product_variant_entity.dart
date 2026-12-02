import 'package:bookie_buddy_web/features/product/domain/entities/product_variant_conflict_entity/product_variant_conflict_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_variant_entity.freezed.dart';

@freezed
abstract class ProductVariantEntity with _$ProductVariantEntity {
  const factory ProductVariantEntity({
    required int id,
    required String attribute,
    required int stock,
    int? remainingStock,
    int? price,
    int? salePrice,
    String? externalQrCode,

    /// Bookings holding this variant on the checked dates (availability
    /// check only).
    @Default([]) List<ProductVariantConflictEntity> conflicts,
  }) = _ProductVariantEntity;
}
