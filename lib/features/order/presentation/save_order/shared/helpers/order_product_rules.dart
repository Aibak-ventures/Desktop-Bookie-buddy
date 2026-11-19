import 'package:bookie_buddy_shared/core/features/product/domain/entities/product_info_entity/product_info_entity.dart';
import 'package:bookie_buddy_shared/core/utils/extensions/string_extensions.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_type.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_entity/product_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_selected_entity/product_selected_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_variant_entity/product_variant_entity.dart';

/// Pure product rules shared by every order type (stock, price, identity).
class OrderProductRules {
  const OrderProductRules._();

  /// Stock used when a product carries no stock info at all.
  static const unknownStock = 999;

  /// Identity of a cart line.
  static int keyOf(ProductSelectedEntity product) =>
      product.variant.variantId ?? product.variant.id;

  /// A line a (partial) return already brought back. It is settled: its
  /// quantity and price can't change and it can't be removed.
  static bool isReturned(ProductSelectedEntity product) =>
      product.variant.deliveryStatus.isReturned;

  static int availableStockOf(ProductSelectedEntity product) =>
      product.variant.remainingStock ?? product.variant.stock ?? unknownStock;

  static bool canHaveQuantity(OrderType type, int quantity, int stock) =>
      !type.enforcesStock || quantity <= stock;

  /// A line wanting more than the known stock, where [type] checks stock
  /// (returned lines are settled, so never).
  static bool exceedsStock(OrderType type, ProductSelectedEntity product) =>
      !isReturned(product) &&
      !canHaveQuantity(type, product.quantity, availableStockOf(product));

  static int priceOf({
    required ProductEntity product,
    required ProductVariantEntity variant,
    required OrderType type,
  }) {
    if (type.usesSalePrice) {
      return variant.salePrice ??
          product.salePrice?.toIntOrNull() ??
          variant.price ??
          product.price ??
          0;
    }
    return variant.price ?? product.price ?? 0;
  }

  static ProductSelectedEntity newLine({
    required ProductEntity product,
    required ProductVariantEntity variant,
    required OrderType type,
  }) {
    final price = priceOf(product: product, variant: variant, type: type);
    return ProductSelectedEntity(
      variant: ProductInfoEntity(
        id: variant.id,
        variantId: variant.id,
        productId: product.id,
        name: product.name,
        productImage: product.image,
        thumbnailImage: product.thumbnailImage,
        fabricLength: 0,
        mainServiceType: product.mainServiceType,
        variantAttribute: variant.attribute.isEmpty
            ? (product.model ?? '')
            : variant.attribute,
        peopleMeasurements: const [],
        quantity: 1,
        amount: price,
        stock: variant.stock,
        remainingStock: variant.remainingStock,
        color: product.color,
        category: product.category,
        model: product.model,
      ),
      quantity: 1,
      amount: price,
    );
  }
}
