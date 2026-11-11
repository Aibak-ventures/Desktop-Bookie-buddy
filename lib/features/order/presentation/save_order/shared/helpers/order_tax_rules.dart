import 'package:bookie_buddy_shared/core/core/common/entities/applied_tax_entity/applied_tax_entity.dart';
import 'package:bookie_buddy_shared/core/core/common/entities/tax_summary_entity/tax_summary_entity.dart';
import 'package:bookie_buddy_shared/core/core/common/entities/user_shop_entity/user_shop_entity.dart';

/// Where an order's tax comes from, behind one [summary] call:
///
/// - [OrderTaxRules.shop] — the shop's live tax config, for a new booking/sale.
///   The user can switch it off ([canToggle]).
/// - [OrderTaxRules.snapshot] — the tax saved on an existing booking/sale, for
///   edit. A shop-wide rate change made after the record was created never
///   leaks into it.
/// - [OrderTaxRules.none] — no calculated tax (e.g. old bookings, where the tax
///   amount is typed by hand).
///
/// Built on the shared calculators (`UserShopEntityX.calculateTaxSummary`,
/// `AppliedTaxListCalculator.calculateTaxSummary`), so every form sums tax
/// the same way.
///
/// TODO(order-refactor): move to `bookie_buddy_shared` next to those
/// calculators once the order refactor is verified.
class OrderTaxRules {
  /// A shop without any enabled tax behaves like [OrderTaxRules.none].
  OrderTaxRules.shop(UserShopEntity? shop)
    : _shop = shop != null && shop.hasEnabledTax ? shop : null,
      _snapshot = null;

  const OrderTaxRules.snapshot(List<AppliedTaxEntity> taxes)
    : _shop = null,
      _snapshot = taxes;

  const OrderTaxRules.none() : _shop = null, _snapshot = null;

  final UserShopEntity? _shop;
  final List<AppliedTaxEntity>? _snapshot;

  static const noTax = TaxSummaryEntity(
    appliedTaxes: [],
    additionalTaxAmount: 0,
    includedTaxAmount: 0,
  );

  /// Only the shop's live config can be switched off by the user; a saved
  /// snapshot is applied as it was.
  bool get canToggle => _shop != null;

  /// Tax on the given amounts. With [enabled] `false` (the user switched a
  /// toggleable tax off), there is no tax.
  TaxSummaryEntity summary({
    bool enabled = true,
    int productTotal = 0,
    int additionalCharges = 0,
    int discountAmount = 0,
  }) {
    if (!enabled) return noTax;
    final shop = _shop;
    if (shop != null) {
      return shop.calculateTaxSummary(
        productTotal: productTotal.toDouble(),
        additionalCharges: additionalCharges.toDouble(),
        discountAmount: discountAmount.toDouble(),
      );
    }
    final snapshot = _snapshot;
    if (snapshot != null) {
      return snapshot.calculateTaxSummary(
        productTotal: productTotal.toDouble(),
        additionalCharges: additionalCharges.toDouble(),
        discountAmount: discountAmount.toDouble(),
      );
    }
    return noTax;
  }
}
