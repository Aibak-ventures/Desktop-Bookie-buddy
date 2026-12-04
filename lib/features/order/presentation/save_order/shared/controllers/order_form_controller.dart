import 'package:bookie_buddy_shared/core/core/common/entities/tax_summary_entity/tax_summary_entity.dart';
import 'package:bookie_buddy_web/core/ui/mixins/dirty_snapshot_mixin.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_client_section_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_discount_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_product_cart_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_staff_section_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_tax_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:material_ui/material_ui.dart';

/// What every order form (sales, booking, old booking) has: the shared
/// sections, the totals the summary shows, validation, and the dirty check
/// on its [values] snapshot ([V]).
///
/// Each form keeps its own rules (how its totals are worked out) and its own
/// requests: sales sends one request, booking a create or an update, so
/// saving isn't part of this contract.
abstract class OrderFormController<V> extends ChangeNotifier
    with DirtySnapshotMixin<V> {
  /// Editing a saved record (else creating one).
  bool get isEdit;

  OrderClientSectionController get client;
  OrderStaffSectionController get staff;
  OrderProductCartController get cart;
  OrderTaxController get tax;
  OrderDiscountController get discount;
  TextEditingController get description;

  bool get sendInvoice;
  void setSendInvoice(bool value);

  /// The discount as an amount.
  int get discountAmount;
  TaxSummaryEntity get taxSummary;

  /// What the customer pays, never below zero.
  int get payableTotal;

  /// Everything wrong with the form, for the whole save.
  List<OrderFieldError> validate();

  /// Disposes the shared sections; a form disposes its own, then calls this.
  @override
  @mustCallSuper
  void dispose() {
    client.dispose();
    staff.dispose();
    cart.dispose();
    tax.dispose();
    discount.dispose();
    description.dispose();
    super.dispose();
  }
}
