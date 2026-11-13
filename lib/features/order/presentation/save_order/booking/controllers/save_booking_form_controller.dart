import 'package:bookie_buddy_shared/core/core/common/entities/tax_summary_entity/tax_summary_entity.dart';
import 'package:bookie_buddy_shared/core/core/common/entities/user_shop_entity/user_shop_entity.dart';
import 'package:bookie_buddy_shared/core/core/common/utils/date_time_extensions.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/booking_status_enums.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/cooling_period_mode_enum.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/main_service_type_enums.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/payment_method_enums.dart';
import 'package:bookie_buddy_shared/core/core/constants/measurement_constants.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/booking_details_entity/booking_details_entity.dart';
import 'package:bookie_buddy_shared/core/features/product/domain/entities/product_info_entity/product_info_entity.dart';
import 'package:bookie_buddy_shared/core/utils/extensions/string_extensions.dart';
import 'package:bookie_buddy_web/core/common/entities/shop_settings_entity/shop_settings_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_create_entity/booking_create_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_payment_request_entity/booking_payment_request_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_update_entity/booking_update_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_variant_entity/booking_variant_entity.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_advance_payment_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_charges_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_documents_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_other_details_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_schedule_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_security_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/models/save_booking_date_bounds.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/models/save_booking_form_values.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_client_section_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_form_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_product_cart_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_staff_section_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_tax_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/helpers/order_tax_rules.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_type.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_selected_entity/product_selected_entity.dart';
import 'package:bookie_buddy_web/utils/extensions/list_extensions.dart';
import 'package:material_ui/material_ui.dart';

/// State + rules of the booking form, for both create and edit.
///
/// Composed of the shared sections (client, staff, products) and the
/// booking ones (dates, advance, security, other details, charges,
/// documents). Its [values] snapshot drives the discard check ([isDirty]),
/// the create request ([buildCreate]) and the edit diff ([buildUpdate]).
///
/// Notifies listeners whenever anything the UI shows (totals, toggles,
/// section state) may have changed.
class SaveBookingFormController
    extends OrderFormController<SaveBookingFormValues> {
  /// New booking: the shop's cooling period ([settings]) and live tax
  /// config ([shop]).
  SaveBookingFormController.create({
    required UserShopEntity? shop,
    required ShopSettingsEntity? settings,
  }) : existing = null,
       tax = OrderTaxController(OrderTaxRules.shop(shop), isEdit: false),
       schedule = SaveBookingScheduleController.create(
         coolingDays: settings?.coolingPeriodDuration ?? 0,
         coolingMode: settings?.coolingPeriodMode ?? CoolingPeriodMode.after,
       ),
       staff = OrderStaffSectionController() {
    _init();
    captureInitialValues();
  }

  /// Edit [booking]. Tax comes from the booking's saved tax snapshot.
  /// [fallbackCoolingMode] (the shop's) is used for a cooling period saved
  /// without its mode.
  SaveBookingFormController.edit(
    BookingDetailsEntity booking, {
    required CoolingPeriodMode fallbackCoolingMode,
  }) : existing = booking,
       tax = OrderTaxController(
         OrderTaxRules.snapshot(booking.appliedTaxes),
         isEdit: true,
       ),
       schedule = SaveBookingScheduleController.edit(
         booking,
         fallbackCoolingMode: fallbackCoolingMode,
       ),
       // A booking saved without staff can still be saved without staff.
       staff = OrderStaffSectionController(
         isRequired: booking.staffId != null,
       ) {
    _init();
    _prefill(booking);
    captureInitialValues();
  }

  /// The booking being edited, or `null` when creating.
  final BookingDetailsEntity? existing;

  /// The shop's live tax (with the "apply tax" toggle) on create; the
  /// booking's saved tax on edit.
  @override
  final OrderTaxController tax;

  @override
  bool get isEdit => existing != null;

  @override
  final client = OrderClientSectionController();
  @override
  final OrderStaffSectionController staff;
  @override
  final cart = OrderProductCartController(type: OrderType.booking);
  final SaveBookingScheduleController schedule;
  late final advance = SaveBookingAdvancePaymentController(
    maxAmount: () => payableTotal,
  );
  late final security = SaveBookingSecurityController(
    paidDateRange: _securityPaidDateRange,
  );
  late final otherDetails = SaveBookingOtherDetailsController(
    hasVehicles: () => cart.products.hasServiceType((t) => t.isVehicle),
    hasTotalProductCount: () =>
        cart.products.hasServiceType((t) => t.hasTotalProductCount),
  );
  final charges = SaveBookingChargesController();
  final documents = SaveBookingDocumentsController();
  @override
  final discount = TextEditingController();
  @override
  final description = TextEditingController();

  bool _isDiscountPercentage = false;
  bool get isDiscountPercentage => _isDiscountPercentage;

  PurchaseMode _purchaseMode = PurchaseMode.normal;
  PurchaseMode get purchaseMode => _purchaseMode;

  DeliveryStatus _deliveryStatus = DeliveryStatus.booked;
  DeliveryStatus get deliveryStatus => _deliveryStatus;

  bool _sendInvoice = false;
  @override
  bool get sendInvoice => _sendInvoice;

  // ── Totals ─────────────────────────────────────────────────────────────

  /// A line's total: unit price × quantity × days.
  int lineTotal(ProductSelectedEntity line) =>
      line.amount * line.quantity * schedule.daysFor(line);

  /// Σ [lineTotal].
  int get productTotal => cart.products.sum(lineTotal);

  /// What a discount is taken from: products + charges.
  int get discountBase => productTotal + charges.total;

  /// The discount as an amount (a percentage resolved against
  /// [discountBase]).
  @override
  int get discountAmount {
    final input = discount.text.toIntOrDefault();
    return _isDiscountPercentage ? (discountBase * input / 100).round() : input;
  }

  @override
  TaxSummaryEntity get taxSummary => tax.summary(
    productTotal: productTotal,
    additionalCharges: charges.total,
    discountAmount: discountAmount,
  );

  /// Products + charges − discount + exclusive tax, never below zero.
  @override
  int get payableTotal {
    final total =
        (discountBase - discountAmount) +
        taxSummary.additionalTaxAmount.round();
    return total > 0 ? total : 0;
  }

  /// Paid so far: the advance being taken (create) or what the booking
  /// already received (edit).
  int get paidAmount => existing?.paidAmount ?? advance.total;

  /// [payableTotal] − [paidAmount], never below zero.
  int get balance {
    final left = payableTotal - paidAmount;
    return left > 0 ? left : 0;
  }

  // ── Changes ────────────────────────────────────────────────────────────

  /// Switches between an amount and a percentage, converting what was
  /// typed so the discount stays about the same.
  void setDiscountPercentage(bool percentage) {
    if (percentage == _isDiscountPercentage) return;
    final input = discount.text.toIntOrDefault();
    final base = discountBase;
    if (input > 0 && base > 0) {
      discount.text = percentage
          ? '${(input / base * 100).round().clamp(0, 100)}'
          : '${(base * input / 100).round()}';
    }
    _isDiscountPercentage = percentage;
    notifyListeners();
  }

  void setPurchaseMode(PurchaseMode mode) {
    _purchaseMode = mode;
    notifyListeners();
  }

  void setDeliveryStatus(DeliveryStatus status) {
    _deliveryStatus = status;
    notifyListeners();
  }

  @override
  void setSendInvoice(bool value) {
    _sendInvoice = value;
    notifyListeners();
  }

  // ── Values, validation, requests ───────────────────────────────────────

  /// What the form currently describes.
  @override
  SaveBookingFormValues get values => SaveBookingFormValues(
    schedule: schedule.values,
    extraDays: schedule.extraDays,
    bookedDate: schedule.bookedDateToSend,
    client: client.values,
    clientAddress: client.addressValue,
    staffId: staff.values,
    variants: [for (final line in cart.products) _variantOf(line)],
    additionalCharges: charges.values,
    discountAmount: discountAmount,
    advanceAmount: advance.total,
    advancePayments: [
      for (final leg in advance.values ?? const [])
        BookingPaymentRequestEntity(
          accountId: leg.accountId,
          amount: leg.amount,
        ),
    ],
    security: security.values,
    purchaseMode: _purchaseMode,
    deliveryStatus: _deliveryStatus,
    otherDetails: otherDetails.values,
    description: description.text.trim(),
    documents: documents.values,
    sendInvoice: _sendInvoice,
    isTaxApplied: tax.requestValue,
  );

  /// What Continue on the first step checks: products, client and staff —
  /// what the old screens checked before their payment step.
  List<OrderFieldError> validateFirstStep() => [
    ...cart.validate(),
    ...client.validate(),
    ...staff.validate(),
  ];

  @override
  List<OrderFieldError> validate() {
    final booking = existing;
    return [
      ...cart.validate(),
      ...client.validate(),
      ...staff.validate(),
      ...schedule.validate(),
      if (discountAmount > discountBase)
        const OrderFieldError(
          field: OrderField.discount,
          message: 'Discount cannot be greater than total amount',
        ),
      // Create takes an advance; edit can't go below what was already paid.
      if (booking == null)
        ...advance.validate()
      else if (booking.paidAmount > payableTotal)
        OrderFieldError(
          field: OrderField.payment,
          message:
              'Paid amount (${booking.paidAmount}) cannot be greater than '
              'total payable amount ($payableTotal)',
        ),
      ...security.validate(),
    ];
  }

  /// The new booking. Call after [validate] found nothing.
  BookingCreateEntity buildCreate() {
    final now = values;
    final linked = client.linkedClientId;
    return BookingCreateEntity(
      schedule: now.schedule,
      bookedDate: now.bookedDate,
      clientId: linked,
      newClient: linked == null ? now.client : null,
      clientAddress: now.clientAddress,
      staffId: now.staffId!,
      variants: now.variants,
      additionalCharges: now.additionalCharges,
      discountAmount: now.discountAmount,
      advancePayments: now.advancePayments,
      security: now.security,
      purchaseMode: now.purchaseMode,
      deliveryStatus: now.deliveryStatus,
      otherDetails: otherDetails.createDetails,
      description: now.description.trimmedOrNull,
      sendInvoice: now.sendInvoice,
      isTaxApplied: now.isTaxApplied,
      documents: now.documents,
    );
  }

  /// The changes to send, or `null` when nothing changed. Follows the old
  /// edit screen's rules:
  ///
  /// - Dates/times changed → the schedule; only the cooling changed → the
  ///   schedule without the pickup date.
  /// - Client or address changed → the whole client + address.
  /// - Security or discount changed → both, as one group; the paid date
  ///   only when the deposit became paid or its date was edited.
  /// - Always: the product lines, the purchase mode and (when paid) the
  ///   security account.
  /// - Otherwise only what changed. A cleared amount or note is a change
  ///   (sent as 0 / `''`).
  BookingUpdateEntity? buildUpdate() {
    if (existing == null || !isDirty) return null;
    final now = values;
    final before = initialValues;
    final (s, b) = (now.schedule, before.schedule);
    final datesChanged =
        s.pickupDate != b.pickupDate ||
        s.returnDate != b.returnDate ||
        s.pickupTime != b.pickupTime ||
        s.returnTime != b.returnTime;
    final coolingChanged =
        s.coolingPeriodDays != b.coolingPeriodDays ||
        s.coolingPeriodMode != b.coolingPeriodMode;
    final clientChanged =
        now.client != before.client ||
        now.clientAddress != before.clientAddress;
    final sec = now.security;
    final amountsChanged =
        sec != before.security || now.discountAmount != before.discountAmount;
    final sendPaidDate =
        sec.paidDate != null &&
        (sec.isPaid != before.security.isPaid ||
            sec.paidDate != before.security.paidDate);
    return BookingUpdateEntity(
      schedule: datesChanged || coolingChanged ? s : null,
      includePickupDate: datesChanged,
      client: clientChanged ? now.client : null,
      clientAddress: clientChanged ? now.clientAddress : null,
      staffId: changedOrNull((v) => v.staffId),
      amounts: amountsChanged
          ? BookingAmountsUpdateEntity(
              securityAmount: sec.amount,
              isSecurityPaid: sec.isPaid,
              securityPaidDate: sendPaidDate ? sec.paidDate : null,
              discountAmount: now.discountAmount,
            )
          : null,
      securityAccountId: sec.accountId,
      variants: now.variants,
      additionalCharges: changedOrNull((v) => v.additionalCharges),
      purchaseMode: now.purchaseMode,
      deliveryStatus: changedOrNull((v) => v.deliveryStatus),
      description: changedOrNull((v) => v.description),
      sendInvoice: now.sendInvoice,
      otherDetails: otherDetails.changesFrom(before.otherDetails),
      newDocuments: documents.newFiles,
      removedDocumentUrls: documents.removedUrlsSince(before.documents),
    );
  }

  @override
  void dispose() {
    schedule.dispose();
    advance.dispose();
    security.dispose();
    otherDetails.dispose();
    charges.dispose();
    documents.dispose();
    super.dispose();
  }

  // ── Helpers ────────────────────────────────────────────────────────────

  void _init() {
    for (final notifier in [
      staff,
      cart,
      schedule,
      advance,
      security,
      charges,
      documents,
      discount,
      tax,
    ]) {
      notifier.addListener(notifyListeners);
    }
  }

  BookingVariantEntity _variantOf(ProductSelectedEntity line) =>
      BookingVariantEntity(
        variantId: line.variant.variantId ?? line.variant.id,
        quantity: line.quantity,
        lineAmount: lineTotal(line),
        peopleMeasurements: line.peopleMeasurements,
        runningKilometers: line.runningKilometers,
      );

  /// Create: from a past booked date to today. Edit: the saved booking's
  /// allowed days, when there is more than one.
  SaveBookingDateRange? _securityPaidDateRange() {
    final booking = existing;
    if (booking != null) {
      return booking.canEditSecurityPaidDate()
          ? (
              first: booking.bookedDateOnly,
              last: booking.securityPaidLastDate(),
            )
          : null;
    }
    final booked = schedule.bookedDateToSend;
    return booked == null
        ? null
        : (first: booked, last: DateTime.now().dateOnly);
  }

  void _prefill(BookingDetailsEntity booking) {
    client.prefill(
      clientId: booking.client.id,
      name: booking.client.name,
      phone1E164: booking.client.phone1,
      phone2E164: booking.client.phone2,
      address: booking.address ?? '',
    );
    staff.prefill(id: booking.staffId, name: booking.staffName);
    final days = schedule.rentalDays;
    final legacyKm = booking.otherDetails.runningKilometers;
    cart.prefill([
      for (final item in booking.bookedItems)
        _lineFromBooked(item, rentalDays: days, legacyKm: legacyKm),
    ]);
    charges.prefill(booking.additionalCharges);
    documents.prefill(booking.documents);
    security.prefill(booking);
    otherDetails.prefill(booking);
    final saved = booking.discountAmount ?? 0;
    discount.text = saved > 0 ? '$saved' : '';
    description.text = booking.description ?? '';
    _purchaseMode = booking.purchaseMode;
    _deliveryStatus = booking.deliveryStatus;
  }

  /// A saved line back as a cart line: the unit price is the line total
  /// divided by quantity (and the days, for services rented by date). A
  /// vehicle's running kilometers move out of the people's measurements
  /// onto the line (`''` when none, so a cleared field reads the same).
  static ProductSelectedEntity _lineFromBooked(
    ProductInfoEntity item, {
    required int rentalDays,
    String? legacyKm,
  }) {
    final type = item.mainServiceType;
    final days = type.requiresDateRange ? rentalDays : 1;
    final quantity = item.quantity > 0 ? item.quantity : 1;
    final people = [
      for (final person in item.peopleMeasurements)
        if (person.measurements.any(
          (m) => !VehicleMeasurementKeys.isVehicleKey(m.key),
        ))
          person.copyWith(
            measurements: [
              for (final m in person.measurements)
                if (!VehicleMeasurementKeys.isVehicleKey(m.key)) m,
            ],
          ),
    ];
    final km = item.peopleMeasurements
        .expand((p) => p.measurements)
        .where((m) => VehicleMeasurementKeys.isRunningKilometers(m.key))
        .firstOrNull
        ?.value;
    return ProductSelectedEntity(
      variant: item,
      quantity: item.quantity,
      amount: item.amount ~/ (quantity * days),
      peopleMeasurements: people,
      runningKilometers: (type?.isVehicle ?? false)
          ? km ?? legacyKm ?? ''
          : null,
    );
  }
}
