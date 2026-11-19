import 'package:bookie_buddy_shared/core/core/common/entities/tax_summary_entity/tax_summary_entity.dart';
import 'package:bookie_buddy_shared/core/features/accounts/domain/entities/account_entity/account_entity.dart';
import 'package:bookie_buddy_shared/core/utils/extensions/string_extensions.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/old_booking_create_entity/old_booking_create_entity.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_schedule_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/old_booking/models/save_old_booking_form_values.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_client_section_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_discount_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_form_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_product_cart_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_staff_section_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_tax_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/helpers/order_tax_rules.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_type.dart';
import 'package:bookie_buddy_web/utils/extensions/list_extensions.dart';
import 'package:material_ui/material_ui.dart';

/// State + rules of the old-booking form (create only): a past booking
/// entered after the fact, saved as returned, completed and paid in full.
///
/// Composed of the shared sections (client, staff, products) and the
/// booking's schedule in its old-booking mode (past dates, no times or
/// cooling). The tax is typed by hand ([taxAmount]), so the calculated tax
/// is [OrderTaxRules.none]. Its [values] snapshot drives the discard check
/// ([isDirty]) and the request ([buildCreate]).
class SaveOldBookingFormController
    extends OrderFormController<SaveOldBookingFormValues> {
  SaveOldBookingFormController() {
    for (final notifier in [staff, cart, schedule, discount, taxAmount]) {
      notifier.addListener(notifyListeners);
    }
    captureInitialValues();
  }

  @override
  bool get isEdit => false;

  // As the old screen: the name is needed, the phone isn't.
  @override
  final client = OrderClientSectionController(phone1Required: false);

  @override
  final staff = OrderStaffSectionController(isRequired: false);

  @override
  final cart = OrderProductCartController(type: OrderType.oldBooking);

  @override
  final tax = OrderTaxController(const OrderTaxRules.none(), isEdit: false);

  final schedule = SaveBookingScheduleController.oldBooking();

  @override
  late final discount = OrderDiscountController(base: () => productTotal);

  /// The tax as the user types it.
  final taxAmount = TextEditingController();

  @override
  final description = TextEditingController();

  AccountEntity? _account;

  /// The account the whole amount was paid into.
  AccountEntity? get account => _account;

  /// The shop's default account, picked as the accounts load: the form
  /// starts with it, so it isn't an edit. Ignored once one is chosen.
  void setDefaultAccount(AccountEntity account) {
    if (_account != null) return;
    _account = account;
    updateInitialValues((initial) => initial.copyWith(accountId: account.id));
    notifyListeners();
  }

  void setAccount(AccountEntity? account) {
    _account = account;
    notifyListeners();
  }

  /// Old bookings send no invoice.
  @override
  bool get sendInvoice => false;

  @override
  void setSendInvoice(bool value) {}

  // ── Totals ─────────────────────────────────────────────────────────────

  /// Σ line totals (unit price × quantity × days).
  int get productTotal => cart.products.sum(schedule.lineTotal);

  @override
  int get discountAmount => discount.amount;

  int get typedTaxAmount => taxAmount.text.toIntOrDefault();

  @override
  TaxSummaryEntity get taxSummary => OrderTaxRules.noTax;

  /// Products − discount + the typed tax, never below zero.
  @override
  int get payableTotal {
    final total = productTotal - discountAmount + typedTaxAmount;
    return total > 0 ? total : 0;
  }

  // ── Values, validation, request ────────────────────────────────────────

  @override
  SaveOldBookingFormValues get values => SaveOldBookingFormValues(
    schedule: schedule.values,
    extraDays: schedule.extraDays,
    bookedDate: schedule.bookedDateToSend,
    client: client.values,
    clientAddress: client.addressValue,
    staffId: staff.values,
    variants: [for (final line in cart.products) schedule.variantOf(line)],
    discountAmount: discountAmount,
    taxAmount: typedTaxAmount,
    accountId: _account?.id,
    description: description.text.trim(),
  );

  /// What the old screen checked (products, client name, account, booked
  /// date, a typed but unpicked staff), plus a discount above the products.
  @override
  List<OrderFieldError> validate() => [
    ...cart.validate(),
    ...client.validate(),
    ...staff.validate(),
    ...schedule.validate(),
    if (discountAmount > productTotal)
      const OrderFieldError(
        field: OrderField.discount,
        message: 'Discount cannot be greater than total amount',
      ),
    if (_account == null)
      const OrderFieldError(
        field: OrderField.payment,
        message: 'Please select a payment option',
      ),
  ];

  /// The old booking to save. Call after [validate] found nothing.
  OldBookingCreateEntity buildCreate() {
    final now = values;
    return OldBookingCreateEntity(
      schedule: now.schedule,
      bookedDate: now.bookedDate,
      clientId: client.linkedClientId,
      newClient: client.newClient,
      clientAddress: now.clientAddress,
      staffId: now.staffId,
      variants: now.variants,
      discountAmount: now.discountAmount,
      taxAmount: now.taxAmount,
      accountId: now.accountId!,
      description: now.description.trimmedOrNull,
    );
  }

  @override
  void dispose() {
    schedule.dispose();
    taxAmount.dispose();
    super.dispose();
  }
}
