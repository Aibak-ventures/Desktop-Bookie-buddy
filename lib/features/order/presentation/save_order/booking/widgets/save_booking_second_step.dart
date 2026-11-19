import 'package:bookie_buddy_shared/core/core/constants/enums/main_service_type_enums.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/payment_method_enums.dart';
import 'package:bookie_buddy_web/core/common/widgets/key_actions.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/core/ui/focus_chain.dart';
import 'package:bookie_buddy_web/features/accounts/presentation/common/widgets/account_selection_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_advance_payment_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_customization_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_form_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_security_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/widgets/save_booking_additional_charges_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/widgets/save_booking_summary.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_date_picker_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_details_side_panel.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_discount_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_dropdown_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_form_widgets.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_split_payment_fields.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_text_field.dart';
import 'package:material_ui/material_ui.dart';

/// The second step of the booking's right panel (Back, and ends with
/// Confirm). Today, as in the old screens: purchase type, locations
/// (vehicles), product count (jewellery), then the advance (create only),
/// security deposit, discount, additional charges and the tax switch, with
/// the totals at the bottom.
///
/// Each part listens only to the controller it shows.
///
/// The step opens on the purchase type (Enter opens its list, choosing one
/// moves on); then Enter moves down: advance (create only) → its bank/UPI
/// part while split → security → its Paid box (Space ticks, Enter moves on) →
/// the account → discount → Confirm.
/// This panel's fields, in Enter order (see [FocusChain]).
enum _Field {
  purchaseType,
  advance,
  advanceBank,
  security,
  securityPaid,
  discount,
  confirm,
}

class SaveBookingSecondStep extends StatefulWidget {
  const SaveBookingSecondStep({
    required this.form,
    required this.errors,
    required this.onBack,
    required this.onConfirm,
    required this.onCustomize,
    super.key,
  });

  final SaveBookingFormController form;
  final List<OrderFieldError> errors;
  final VoidCallback onBack;
  final VoidCallback onConfirm;

  /// Opens the customization view (shown while the cart has a line to
  /// customize).
  final VoidCallback onCustomize;

  @override
  State<SaveBookingSecondStep> createState() => _SaveBookingSecondStepState();
}

class _SaveBookingSecondStepState extends State<SaveBookingSecondStep> {
  final _focus = FocusChain(_Field.values);

  SaveBookingFormController get form => widget.form;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _focus[.purchaseType].requestFocus();
    });
  }

  /// Locations / product count aside, the first money field of this step.
  void _focusAfterPurchaseType() =>
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        (form.isEdit ? _focus[.security] : _focus[.advance]).requestFocus();
      });

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => OrderDetailsSidePanel(
    footer: SaveBookingSummary(
      form: form,
      buttonLabel: form.isEdit ? 'Save Change' : 'Confirm Booking',
      onPressed: widget.onConfirm,
      buttonFocusNode: _focus[.confirm],
      aboveButton: _CustomizeButton(form: form, onPressed: widget.onCustomize),
    ),
    children: [
      Align(
        alignment: Alignment.centerLeft,
        // Mouse only, so Tab into this step lands on the purchase type.
        child: ExcludeFocus(
          child: TextButton.icon(
            onPressed: widget.onBack,
            icon: const Icon(Icons.arrow_back, size: 20),
            label: const Text('Back'),
          ),
        ),
      ),
      OrderFormWidgets.standardGap,

      ListenableBuilder(
        listenable: form,
        builder: (_, _) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            OrderFormWidgets.fieldLabel('Purchase type'),
            OrderDropdownField<PurchaseMode>(
              focusNode: _focus[.purchaseType],
              selectedValue: form.purchaseMode,
              hintText: 'Select purchase type',
              prefixIcon: const Icon(
                Icons.shopping_bag_outlined,
                size: 16,
                color: Colors.grey,
              ),
              items: PurchaseMode.filteredValues,
              itemLabelBuilder: (mode) => mode.label,
              onChanged: (mode) {
                form.setPurchaseMode(mode);
                _focusAfterPurchaseType();
              },
            ),
          ],
        ),
      ),
      OrderFormWidgets.standardGap,

      _OtherDetailsFields(form: form),

      OrderFormWidgets.label('Payment details', optional: true),
      if (!form.isEdit) ...[
        _AdvanceFields(
          advance: form.advance,
          focusNode: _focus[.advance],
          bankFocusNode: _focus[.advanceBank],
          nextFocusNode: _focus[.security],
        ),
        OrderFormWidgets.standardGap,
      ],

      _SecurityFields(
        security: form.security,
        focusNode: _focus[.security],
        paidFocusNode: _focus[.securityPaid],
        nextFocusNode: _focus[.discount],
      ),
      OrderFormWidgets.standardGap,

      ListenableBuilder(
        listenable: form,
        builder: (_, _) => OrderDiscountField(
          controller: form.discount,
          errorText: widget.errors.messageFor(OrderField.discount),
          focusNode: _focus[.discount],
          nextFocusNode: _focus.next(.discount),
          isPercentage: form.isDiscountPercentage,
          onPercentageChanged: form.setDiscountPercentage,
          base: form.discountBase,
        ),
      ),
      OrderFormWidgets.standardGap,

      SaveBookingAdditionalChargesField(charges: form.charges),
      OrderFormWidgets.largeGap,

      OrderFormWidgets.label('Other details', optional: true),
      ListenableBuilder(
        listenable: form,
        builder: (_, _) => OrderFormWidgets.sendInvoiceOption(
          value: form.sendInvoice,
          onChanged: form.setSendInvoice,
        ),
      ),

      ListenableBuilder(
        listenable: form.tax,
        builder: (_, _) => form.tax.showSwitch
            ? Padding(
                padding: const EdgeInsets.only(top: 12),
                child: OrderFormWidgets.taxOption(
                  value: form.tax.isApplied,
                  onChanged: form.tax.setApplied,
                  itemName: 'booking',
                ),
              )
            : const SizedBox.shrink(),
      ),
      OrderFormWidgets.largeGap,
    ],
  );
}

/// Locations for vehicles and the total product count for jewellery,
/// shown only while the cart has such products.
class _OtherDetailsFields extends StatelessWidget {
  const _OtherDetailsFields({required this.form});

  final SaveBookingFormController form;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: form.cart,
    builder: (_, _) {
      final details = form.otherDetails;
      final hasVehicle = details.hasVehicles();
      final hasTotalProductCount = details.hasTotalProductCount();

      if (!hasVehicle && !hasTotalProductCount) return const SizedBox.shrink();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (hasVehicle) ...[
            OrderFormWidgets.label('Locations', optional: true),

            OrderTextField(
              controller: details.locationStart,
              hintText: 'Start location',
            ),
            OrderFormWidgets.standardGap,

            OrderTextField(
              controller: details.locationFrom,
              hintText: 'Pickup location',
            ),
            OrderFormWidgets.standardGap,

            OrderTextField(
              controller: details.locationTo,
              hintText: 'Destination',
            ),
            OrderFormWidgets.largeGap,
          ],

          if (hasTotalProductCount) ...[
            OrderFormWidgets.label('Total product count', optional: true),

            OrderTextField(
              controller: details.totalProductCount,
              hintText: 'Total Product Count',
              digitsOnly: true,
            ),
            OrderFormWidgets.standardGap,
          ],
        ],
      );
    },
  );
}

/// The advance amount with its split menu; the accounts show once there's
/// an amount.
class _AdvanceFields extends StatelessWidget {
  const _AdvanceFields({
    required this.advance,
    required this.focusNode,
    required this.bankFocusNode,
    required this.nextFocusNode,
  });

  final SaveBookingAdvancePaymentController advance;
  final FocusNode focusNode;
  final FocusNode bankFocusNode;
  final FocusNode nextFocusNode;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: advance,
    builder: (_, _) => OrderSplitPaymentFields(
      payment: advance,
      amountLabel: 'Advance amount',
      amountHint: 'Enter advance amount',
      cashAmountLabel: 'Advance amount (Cash)',
      cashAmountHint: 'Enter advance cash amount',
      bankAmountLabel: 'Advance amount (Bank/UPI)',
      bankAmountHint: 'Enter advance bank/UPI amount',
      singleAccountLabel: 'Advance Payment Option',
      showAccounts: advance.total > 0,
      amountFocusNode: focusNode,
      bankAmountFocusNode: bankFocusNode,
      nextFocusNode: nextFocusNode,
      amountSuffix: PopupMenuButton<bool>(
        tooltip: 'Advance amount options',
        iconSize: 20,
        icon: const Icon(Icons.more_vert_rounded),
        onSelected: advance.setSplit,
        menuPadding: .zero,
        offset: const Offset(0, 30),
        itemBuilder: (_) => [
          PopupMenuItem(
            value: !advance.isSplit,
            child: Text(
              advance.isSplit ? 'Merge Cash & UPI' : 'Split Cash & UPI',
              style: TextStyle(
                fontSize: 12,
                color: advance.isSplit ? AppColors.red : AppColors.purple,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

/// The deposit. With an amount, a "Paid" box sits at the end of the field;
/// while paid, its account and (when there's a choice) the paid date show
/// below — so ticking it never moves the box itself.
class _SecurityFields extends StatelessWidget {
  const _SecurityFields({
    required this.security,
    required this.focusNode,
    required this.paidFocusNode,
    required this.nextFocusNode,
  });

  final SaveBookingSecurityController security;
  final FocusNode focusNode;
  final FocusNode paidFocusNode;
  final FocusNode nextFocusNode;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: security,
    builder: (_, _) {
      final dateBounds = security.paidDateBounds;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          OrderTextField(
            controller: security.amount,
            hintText: 'Security amount',
            label: 'Security amount',
            digitsOnly: true,
            focusNode: focusNode,
            // Then the Paid box (with an amount), then its account (Tab
            // order) or the next field.
            nextFocusNode: security.hasAmount
                ? paidFocusNode
                : security.needsAccount
                ? null
                : nextFocusNode,
            suffix: security.hasAmount
                ? _PaidCheck(
                    security: security,
                    focusNode: paidFocusNode,
                    onEnter: security.needsAccount
                        ? paidFocusNode.nextFocus
                        : nextFocusNode.requestFocus,
                  )
                : null,
          ),

          if (security.needsAccount) ...[
            OrderFormWidgets.standardGap,
            AccountSelectionField(
              selectedAccount: security.account,
              initialAccountId: security.initialAccountId,
              onChanged: security.selectAccount,
              label: 'Security Payment Option',
            ),

            if (dateBounds != null) ...[
              OrderFormWidgets.standardGap,
              OrderDatePickerField(
                label: 'Security paid date',
                value: dateBounds.initial,
                onChanged: security.setPaidDate,
                firstDate: dateBounds.first,
                lastDate: dateBounds.last,
              ),
            ],
          ],
        ],
      );
    },
  );
}

/// "☑ Paid" at the end of the security amount. Disabled once part of the
/// deposit went back (it stays paid).
class _PaidCheck extends StatelessWidget {
  const _PaidCheck({
    required this.security,
    required this.focusNode,
    required this.onEnter,
  });

  final SaveBookingSecurityController security;

  /// Tab reaches the box; Space ticks it; Enter moves on ([onEnter]).
  final FocusNode focusNode;
  final VoidCallback onEnter;

  @override
  Widget build(BuildContext context) {
    final locked = security.isPaidLocked;
    return Tooltip(
      message: locked
          ? 'Part of the deposit was already refunded or deducted'
          : 'Security deposit paid',
      child: Padding(
        padding: const EdgeInsets.only(right: 10),
        child: Row(
          mainAxisSize: MainAxisSize.min,

          children: [
            Transform.scale(
              scale: .9,
              child: KeyActions(
                onEnter: onEnter,
                child: Checkbox(
                  focusNode: focusNode,
                  value: security.isPaid,
                  visualDensity: .compact,
                  onChanged: locked
                      ? null
                      : (value) => security.setPaid(value ?? false),
                  splashRadius: 0,
                ),
              ),
            ),
            Text(
              'Paid',
              style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }
}

/// "Add customization (Optional)" for dresses and costumes, "Add more
/// details (Optional)" for vehicles (as on mobile), both when the cart has
/// both; "Edit …" once a line has some. Shown only while the cart has a
/// dress, costume or vehicle.
class _CustomizeButton extends StatelessWidget {
  const _CustomizeButton({required this.form, required this.onPressed});

  final SaveBookingFormController form;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) =>
      ListenableBuilder(listenable: form.cart, builder: (_, _) => _button());

  Widget _button() {
    final lines = SaveBookingCustomizationController.customizableIn(
      form.cart.products,
    );
    if (lines.isEmpty) return const SizedBox.shrink();
    final hasAny = lines.any(SaveBookingCustomizationController.isCustomized);
    final hasVehicles = lines.any((l) => l.variant.mainServiceType.isVehicle);
    final hasDresses = lines.any((l) => !l.variant.mainServiceType.isVehicle);
    final what = hasVehicles && hasDresses
        ? 'customization & details'
        : hasVehicles
        ? 'more details'
        : 'customization';
    final color = hasAny ? AppColors.purple : Colors.grey.shade600;
    return SizedBox(
      height: 36,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: Icon(hasAny ? Icons.edit_outlined : Icons.add, size: 16),
        label: Text(
          hasAny ? 'Edit $what' : 'Add $what (Optional)',
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
        ),
        style: OutlinedButton.styleFrom(
          backgroundColor: hasAny ? const Color(0xFFF3F0FF) : null,
          foregroundColor: color,
          side: BorderSide(
            color: hasAny ? AppColors.purple : Colors.grey.shade300,
          ),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        ),
      ),
    );
  }
}
