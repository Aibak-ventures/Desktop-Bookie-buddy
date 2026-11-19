import 'package:bookie_buddy_shared/core/core/constants/enums/booking_status_enums.dart';
import 'package:bookie_buddy_shared/core/features/product/domain/entities/product_info_entity/product_info_entity.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/helpers/order_product_rules.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_type.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_selected_entity/product_selected_entity.dart';
import 'package:flutter_test/flutter_test.dart';

ProductSelectedEntity _line({
  required int quantity,
  int? stock,
  bool returned = false,
}) => ProductSelectedEntity(
  variant: ProductInfoEntity(
    id: 1,
    productId: 1,
    variantId: 1,
    name: 'Item',
    thumbnailImage: null,
    quantity: quantity,
    fabricLength: 0,
    amount: 0,
    stock: stock,
    deliveryStatus: returned
        ? ProductDeliveryStatus.returned
        : ProductDeliveryStatus.notReturned,
  ),
  quantity: quantity,
  amount: 100,
);

void main() {
  test('exceedsStock: more than the known stock, where stock is checked', () {
    bool exceeds(ProductSelectedEntity line, [OrderType t = OrderType.sales]) =>
        OrderProductRules.exceedsStock(t, line);

    expect(exceeds(_line(quantity: 3, stock: 2)), isTrue);
    expect(exceeds(_line(quantity: 2, stock: 2)), isFalse);
    expect(exceeds(_line(quantity: 3)), isFalse, reason: 'unknown stock');
    expect(
      exceeds(_line(quantity: 3, stock: 2), OrderType.oldBooking),
      isFalse,
      reason: 'old bookings do not check stock',
    );
    expect(
      exceeds(_line(quantity: 3, stock: 2, returned: true)),
      isFalse,
      reason: 'returned lines are settled',
    );
  });
}
