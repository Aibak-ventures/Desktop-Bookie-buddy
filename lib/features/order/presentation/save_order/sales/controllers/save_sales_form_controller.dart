import 'dart:math';

import 'package:bookie_buddy_shared/core/core/common/entities/tax_summary_entity/tax_summary_entity.dart';
import 'package:bookie_buddy_shared/core/core/common/entities/user_shop_entity/user_shop_entity.dart';
import 'package:bookie_buddy_shared/core/core/common/utils/date_time_extensions.dart';
import 'package:bookie_buddy_shared/core/core/common/utils/string_date_extensions.dart';
import 'package:bookie_buddy_shared/core/features/product/domain/entities/product_info_entity/product_info_entity.dart';
import 'package:bookie_buddy_shared/core/features/sales/domain/entities/sale_details_entity/sale_details_entity.dart';
import 'package:bookie_buddy_shared/core/features/sales/domain/entities/sale_payment_entity/sale_payment_entity.dart';
import 'package:bookie_buddy_shared/core/features/sales/domain/entities/sales_payment_request_entity/sales_payment_request_entity.dart';
import 'package:bookie_buddy_shared/core/utils/extensions/string_extensions.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/sales/controllers/save_sales_payment_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_client_section_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_discount_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_form_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_product_cart_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_staff_section_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_tax_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/helpers/order_tax_rules.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_type.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_selected_entity/product_selected_entity.dart';
import 'package:bookie_buddy_web/features/sales/domain/entities/sales_request_entity/sales_request_entity.dart';
import 'package:material_ui/material_ui.dart';

/// State + rules of the sales form, for both create and edit.
///
/// Composed of the shared sections (client, staff, products) plus the
/// sale's payment ([SaveSalesPaymentController]). Its [values] is the full
/// [SalesRequestEntity] the form currently describes — that same snapshot
/// drives the discard check ([isDirty]), the create request and the edit
/// diff ([buildRequest]).
///
/// Notifies listeners whenever anything the UI shows (totals, toggles,
/// payment state) may have changed.
class SaveSalesFormController extends OrderFormController<SalesRequestEntity> {
  /// New sale. Tax comes from the shop's live tax config, when enabled.
  SaveSalesFormController.create({required UserShopEntity? shop})
    : existing = null,
      tax = OrderTaxController(OrderTaxRules.shop(shop), isEdit: false),
      staff = OrderStaffSectionController() {
    _listenToTotals();
    captureInitialValues();
  }

  /// Edit [sale]. Tax comes from the sale's frozen applied-tax snapshot.
  SaveSalesFormController.edit(SaleDetailsEntity sale)
    : existing = sale,
      tax = OrderTaxController(
        OrderTaxRules.snapshot(sale.appliedTaxes),
        isEdit: true,
      ),
      // A sale saved without staff can still be saved without staff.
      staff = OrderStaffSectionController(isRequired: sale.staffId != null) {
    _listenToTotals();
    _prefill(sale);
  }

  /// The sale being edited, or `null` when creating.
  final SaleDetailsEntity? existing;

  /// The shop's live tax (with the "apply tax" toggle) on create; the
  /// sale's saved tax on edit.
  @override
  final OrderTaxController tax;

  @override
  bool get isEdit => existing != null;

  // Sales only ask for the client's phone (optional) and place.
  @override
  final client = OrderClientSectionController(
    nameRequired: false,
    phone1Required: false,
  );
  @override
  final OrderStaffSectionController staff;
  @override
  final cart = OrderProductCartController(type: OrderType.sales);
  late final payment = SaveSalesPaymentController(
    payableTotal: () => payableTotal,
  );
  @override
  late final discount = OrderDiscountController(base: () => cart.productTotal);
  @override
  final description = TextEditingController();

  DateTime _saleDate = DateTime.now().dateOnly;
  DateTime get saleDate => _saleDate;

  bool _sendInvoice = false;
  @override
  bool get sendInvoice => _sendInvoice;

  /// Only asked for back-dated sales; today's sales always decrease stock.
  bool _decreaseStockForPastDate = false;
  bool get decreaseStockForPastDate => _decreaseStockForPastDate;

  bool get isPastDate => _saleDate.isBefore(DateTime.now().dateOnly);

  @override
  int get discountAmount => discount.amount;

  @override
  TaxSummaryEntity get taxSummary => tax.summary(
    productTotal: cart.productTotal,
    discountAmount: discountAmount,
  );

  /// Products − discount + exclusive tax, never below zero.
  @override
  int get payableTotal {
    final total =
        cart.productTotal -
        discountAmount +
        taxSummary.additionalTaxAmount.round();
    return total > 0 ? total : 0;
  }

  void setSaleDate(DateTime date) {
    _saleDate = date.dateOnly;
    notifyListeners();
  }

  @override
  void setSendInvoice(bool value) {
    _sendInvoice = value;
    notifyListeners();
  }

  void setDecreaseStockForPastDate(bool value) {
    _decreaseStockForPastDate = value;
    notifyListeners();
  }

  /// What the form currently describes. On edit, the create-only flags
  /// (stock, invoice) are left out: they are never sent, so they must not
  /// make the form dirty either.
  @override
  SalesRequestEntity get values => SalesRequestEntity(
    saleDate: _saleDate.format(),
    staffId: staff.values,
    // `''` rather than null when empty, so clearing the phone on edit is a
    // change that gets sent (create trims it back to null).
    clientPhone: client.values.phone1 ?? '',
    address: client.addressValue,
    description: description.text.trim(),
    discountAmount: discountAmount,
    products: cart.values,
    payments: payment.values
        ?.map(
          (leg) => SalesPaymentRequestEntity(
            id: leg.paymentId,
            accountId: leg.accountId,
            amount: leg.amount,
          ),
        )
        .toList(),
    stockCountDecrease: isEdit
        ? null
        : _decreaseStockForPastDate || !isPastDate,
    sendPdfToWhatsApp: !isEdit && _sendInvoice,
    isTaxApplied: tax.requestValue,
  );

  @override
  List<OrderFieldError> validate() {
    final productTotal = cart.productTotal;
    return [
      ...cart.validate(),
      ...client.validate(),
      ...staff.validate(),
      if (discountAmount > 0 && discountAmount >= productTotal)
        const OrderFieldError(
          field: OrderField.discount,
          message: 'Discount cannot be greater than total amount',
        ),
      if (!cart.isEmpty && payableTotal <= 0)
        const OrderFieldError(
          field: OrderField.payment,
          message: 'Total amount must be greater than zero',
        ),
      ...payment.validate(),
    ];
  }

  /// The request to send, or `null` when editing and nothing changed.
  ///
  /// - Create: the full form.
  /// - Edit (`PATCH`, nulls omitted): only the changed fields, plus the
  ///   product list and payments, which are always resent (the backend
  ///   replaces them as a whole, and every payment needs its `account_id`).
  ///   Stock and invoice flags are create-only.
  SalesRequestEntity? buildRequest() {
    final now = values;
    final sale = existing;
    if (sale == null) {
      return now.copyWith(
        clientPhone: now.clientPhone.trimmedOrNull,
        address: now.address.trimmedOrNull,
        description: now.description.trimmedOrNull,
      );
    }
    if (!isDirty) return null;

    return SalesRequestEntity(
      id: sale.id,
      saleDate: changedOrNull((v) => v.saleDate),
      staffId: changedOrNull((v) => v.staffId),
      clientPhone: changedOrNull((v) => v.clientPhone),
      address: changedOrNull((v) => v.address),
      description: changedOrNull((v) => v.description),
      discountAmount: changedOrNull((v) => v.discountAmount),
      products: now.products,
      payments: now.payments,
    );
  }

  @override
  void dispose() {
    payment.dispose();
    super.dispose();
  }

  void _listenToTotals() {
    cart.addListener(_onTotalInputsChanged);
    discount.addListener(_onTotalInputsChanged);
    tax.addListener(_onTotalInputsChanged);
    for (final notifier in [staff, payment]) {
      notifier.addListener(notifyListeners);
    }
  }

  void _onTotalInputsChanged() {
    payment.onTotalChanged();
    notifyListeners();
  }

  void _prefill(SaleDetailsEntity sale) {
    _saleDate = sale.saleDate.parseToDateTime().dateOnly;
    client.prefill(phone1E164: sale.clientPhone, address: sale.address);
    staff.prefill(id: sale.staffId, name: sale.staffName);
    description.text = sale.description;
    if (sale.discountAmount > 0) {
      discount.prefillAmount(sale.discountAmount);
    }
    cart.prefill(sale.products.map(_lineFromSale).toList());
    _prefillPayments(sale.payments);
    captureInitialValues();
  }

  /// A split sale has two payments: the cash one (or the first, when
  /// neither is cash) and the other one.
  void _prefillPayments(List<SalePaymentEntity> payments) {
    if (payments.length < 2) {
      payment.prefill(single: payments.firstOrNull);
      return;
    }
    final cash = max(0, payments.indexWhere((p) => p.paymentMethod.isCash));
    payment.prefill(cash: payments[cash], bank: payments[cash == 0 ? 1 : 0]);
  }

  static ProductSelectedEntity _lineFromSale(ProductSaleInfoEntity p) =>
      ProductSelectedEntity(
        amount: p.price,
        quantity: p.quantity,
        variant: ProductInfoEntity(
          id: p.id,
          productId: p.productId,
          variantId: p.variantId,
          name: p.name,
          productImage: p.image,
          thumbnailImage: p.thumbnailImage,
          fabricLength: 0,
          quantity: p.quantity,
          amount: p.price,
          category: p.category,
          color: p.color,
          mainServiceType: p.mainServiceType,
          model: p.model,
          variantAttribute: p.variantAttribute,
        ),
      );
}
