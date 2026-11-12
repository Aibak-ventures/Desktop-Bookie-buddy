import 'package:bookie_buddy_shared/core/core/common/entities/additional_charges_entity/additional_charges_entity.dart';
import 'package:bookie_buddy_web/features/booking/data/models/additional_charge_request_model/additional_charge_request_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'skips charges without a name or amount; keeps the id of saved ones',
    () {
      final charges = AdditionalChargeRequestModel.fromEntities(const [
        AdditionalChargesEntity(id: 4, name: 'Delivery', amount: 100),
        AdditionalChargesEntity(name: 'Ironing', amount: 50),
        AdditionalChargesEntity(name: 'No amount'),
        AdditionalChargesEntity(amount: 30),
      ]);

      expect(charges.map((c) => c.toJson()), [
        {'id': 4, 'name': 'Delivery', 'amount': 100},
        {'name': 'Ironing', 'amount': 50},
      ]);
    },
  );
}
