import 'package:bookie_buddy_shared/core/core/common/entities/tax_summary_entity/tax_summary_entity.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/helpers/order_tax_rules.dart';
import 'package:material_ui/material_ui.dart';

/// An order's tax: its [OrderTaxRules] plus the "apply tax" toggle, which
/// exists only when creating, for shops with tax enabled ([showSwitch]).
class OrderTaxController extends ChangeNotifier {
  OrderTaxController(this._rules, {required bool isEdit})
    : showSwitch = !isEdit && _rules.canToggle;

  final OrderTaxRules _rules;
  final bool showSwitch;

  bool _isApplied = true;
  bool get isApplied => _isApplied;

  /// The toggle to send: only while it is shown.
  bool? get requestValue => showSwitch ? _isApplied : null;

  void setApplied(bool value) {
    _isApplied = value;
    notifyListeners();
  }

  /// Tax on the given amounts; none while the toggle is off.
  TaxSummaryEntity summary({
    int productTotal = 0,
    int additionalCharges = 0,
    int discountAmount = 0,
  }) => _rules.summary(
    enabled: !showSwitch || _isApplied,
    productTotal: productTotal,
    additionalCharges: additionalCharges,
    discountAmount: discountAmount,
  );
}
