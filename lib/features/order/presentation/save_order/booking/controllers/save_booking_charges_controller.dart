import 'package:bookie_buddy_shared/core/core/common/entities/additional_charge_request_entity/additional_charge_request_entity.dart';
import 'package:bookie_buddy_shared/core/core/common/entities/additional_charges_entity/additional_charges_entity.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_form_section.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:bookie_buddy_web/utils/extensions/list_extensions.dart';
import 'package:material_ui/material_ui.dart';

/// The booking's additional charges (delivery, ironing…). Values = the
/// charges in the order they were added.
class SaveBookingChargesController extends ChangeNotifier
    implements OrderFormSection<List<AdditionalChargeRequestEntity>> {
  var _charges = <AdditionalChargeRequestEntity>[];

  List<AdditionalChargeRequestEntity> get charges =>
      List.unmodifiable(_charges);

  /// Sum of the charges' amounts.
  int get total => _charges.sum((c) => c.amount);

  @override
  List<AdditionalChargeRequestEntity> get values => charges;

  /// Adds a charge, or returns why it can't be added.
  String? add({required String name, required int? amount}) {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return 'Please enter charge name';
    if (amount == null || amount <= 0) {
      return 'Please enter a valid amount greater than 0';
    }
    _charges = [
      ..._charges,
      AdditionalChargeRequestEntity(name: trimmed, amount: amount),
    ];
    notifyListeners();
    return null;
  }

  void remove(AdditionalChargeRequestEntity charge) {
    _charges = [..._charges]..remove(charge);
    notifyListeners();
  }

  /// Restores a saved booking's charges (with their ids, so they are
  /// updated rather than added again). One without a name or amount can't
  /// be sent, so it is left out.
  void prefill(List<AdditionalChargesEntity> charges) {
    _charges = [
      for (final c in charges)
        if (c.name case final name?)
          if (c.amount case final amount?)
            AdditionalChargeRequestEntity(id: c.id, name: name, amount: amount),
    ];
    notifyListeners();
  }

  /// Charges are checked when added.
  @override
  List<OrderFieldError> validate() => const [];
}
