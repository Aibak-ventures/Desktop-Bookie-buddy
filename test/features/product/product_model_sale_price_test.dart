import 'package:bookie_buddy_web/features/product/data/models/product_model/product_model.dart';
import 'package:flutter_test/flutter_test.dart';

int? _salePrice(Object? json) => ProductModel.fromJson({
  'id': 1,
  'name': 'Shirt',
  'description': null,
  'sale_price': json,
  'variants': <Object>[],
}).salePrice;

void main() {
  group('ProductModel sale_price', () {
    test('reads ints, decimal strings and doubles as whole numbers', () {
      expect(_salePrice(150), 150);
      expect(_salePrice('150'), 150);
      expect(_salePrice('150.50'), 150);
      expect(_salePrice(150.5), 150);
    });

    test('stays null when missing or unparsable, so prices fall back', () {
      expect(_salePrice(null), isNull);
      expect(_salePrice(''), isNull);
      expect(_salePrice('abc'), isNull);
    });
  });
}
