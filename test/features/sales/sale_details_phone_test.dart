import 'package:bookie_buddy_web/features/sales/data/models/sale_details_model/sale_details_model.dart';
import 'package:bookie_buddy_web/utils/extensions/string_extensions.dart';
import 'package:flutter_test/flutter_test.dart';

Map<String, dynamic> _json({Object? phone, String? e164}) => {
  'id': 1,
  'description': '',
  'sale_date': '05-03-2026',
  'total_amount_after_discount': 0,
  'discount': 0,
  'paid_amount': 0,
  'balance_due': 0,
  'items': <Object>[],
  'client_phone': phone,
  'client_phone_e164': e164,
};

void main() {
  group('toE164OrNull', () {
    test('national digits are taken as Indian', () {
      expect('9898998988'.toE164OrNull(), '+919898998988');
    });

    test('a number with its own country code keeps it', () {
      expect('+971501234567'.toE164OrNull(), '+971501234567');
    });

    test('empty is null', () {
      expect(''.toE164OrNull(), isNull);
    });
  });

  group('SaleDetailsModel phone', () {
    test('uses client_phone_e164 when present', () {
      final sale = SaleDetailsModel.fromJson(
        _json(phone: '9898998988', e164: '+14155552671'),
      );
      expect(sale.clientPhone, '+14155552671');
    });

    test('converts client_phone when e164 is missing', () {
      expect(
        SaleDetailsModel.fromJson(_json(phone: '9898998988')).clientPhone,
        '+919898998988',
      );
      expect(
        SaleDetailsModel.fromJson(_json(phone: 9898998988)).clientPhone,
        '+919898998988',
      );
    });

    test('no phone at all is null', () {
      expect(SaleDetailsModel.fromJson(_json()).clientPhone, isNull);
    });
  });
}
