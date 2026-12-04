import 'package:bookie_buddy_shared/core/core/common/entities/applied_tax_entity/applied_tax_entity.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/tax_calculation_type_enum.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/taxable_component_enum.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/helpers/order_tax_rules.dart';
import 'package:flutter_test/flutter_test.dart';

AppliedTaxEntity _tax(List<TaxableComponent> on) => AppliedTaxEntity(
  isTaxApplied: true,
  taxName: 'GST',
  taxRate: 10,
  taxCalculationType: TaxCalculationType.exclusive,
  taxableComponents: on,
  subtotal: 0,
  taxableAmount: 0,
  taxAmount: 0,
);

void main() {
  test('snapshot taxes only the components it was saved with', () {
    final productsOnly = OrderTaxRules.snapshot([
      _tax([TaxableComponent.productTotal]),
    ]);
    final both = OrderTaxRules.snapshot([
      _tax([TaxableComponent.productTotal, TaxableComponent.additionalCharges]),
    ]);
    expect(
      productsOnly
          .summary(productTotal: 1000, additionalCharges: 200)
          .additionalTaxAmount,
      100,
    );
    expect(
      both
          .summary(productTotal: 1000, additionalCharges: 200)
          .additionalTaxAmount,
      120,
    );
    expect(productsOnly.canToggle, isFalse);
  });

  test('disabled, none, and a shop without tax give no tax', () {
    final snapshot = OrderTaxRules.snapshot([
      _tax([TaxableComponent.productTotal]),
    ]);
    expect(
      snapshot.summary(enabled: false, productTotal: 1000),
      OrderTaxRules.noTax,
    );
    expect(
      const OrderTaxRules.none().summary(productTotal: 1000),
      OrderTaxRules.noTax,
    );
    expect(OrderTaxRules.shop(null).canToggle, isFalse);
    expect(
      OrderTaxRules.shop(null).summary(productTotal: 1000),
      OrderTaxRules.noTax,
    );
  });
}
