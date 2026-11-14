import 'package:bookie_buddy_shared/core/core/constants/enums/main_service_type_enums.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/payment_method_enums.dart';
import 'package:bookie_buddy_web/core/common/widgets/apply_tax_switch.dart';
import 'package:bookie_buddy_web/core/common/widgets/custom_drop_down_field.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/features/accounts/presentation/common/widgets/account_selection_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_advance_payment_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_charges_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_customization_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_form_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_security_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/widgets/save_booking_add_charge_dialog.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/widgets/save_booking_summary.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_date_picker_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_details_side_panel.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_discount_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_form_widgets.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_split_payment_fields.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_text_field.dart';
import 'package:bookie_buddy_web/utils/extensions/number_extensions.dart';
import 'package:material_ui/material_ui.dart';

/// The second step of the booking's right panel (Back, and ends with
/// Confirm). Today, as in the old screens: purchase type, locations
/// (vehicles), product count (jewellery), then the advance (create only),
/// security deposit, discount, additional charges and the tax switch, with
/// the totals at the bottom.
///
/// Each part listens only to the controller it shows.
///
/// As in the old create screen, the step opens on the advance (edit: the
/// security amount) and Enter moves on: advance → its bank/UPI part while
/// split → security → discount → Confirm.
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
  final _advance = FocusNode();
  final _advanceBank = FocusNode();
  final _security = FocusNode();
  final _discount = FocusNode();
  final _confirm = FocusNode();

  SaveBookingFormController get form => widget.form;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) (form.isEdit ? _security : _advance).requestFocus();
    });
  }

  @override
  void dispose() {
    for (final node in [
      _advance,
      _advanceBank,
      _security,
      _discount,
      _confirm,
    ]) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => OrderDetailsSidePanel(
    footer: SaveBookingSummary(
      form: form,
      buttonLabel: form.isEdit ? 'Save Change' : 'Confirm Booking',
      onPressed: widget.onConfirm,
      buttonFocusNode: _confirm,
      aboveButton: _CustomizeButton(form: form, onPressed: widget.onCustomize),
    ),
    children: [
      Align(
        alignment: Alignment.centerLeft,
        child: TextButton.icon(
          onPressed: widget.onBack,
          icon: const Icon(Icons.arrow_back, size: 20),
          label: const Text('Back'),
        ),
      ),
      OrderFormWidgets.standardGap,
      ListenableBuilder(
        listenable: form,
        builder: (_, _) => CustomDropDownField<PurchaseMode>(
          width: 350,
          selectedValue: form.purchaseMode,
          hintText: 'Select Purchase Type',
          label: 'Purchase Type',
          prefixIcon: const Icon(Icons.shopping_bag),
          items: PurchaseMode.filteredValues,
          itemLabelBuilder: (mode) => mode.label,
          onChanged: (mode) {
            if (mode != null) form.setPurchaseMode(mode);
          },
        ),
      ),
      OrderFormWidgets.standardGap,
      _OtherDetailsFields(form: form),
      OrderFormWidgets.label('Payment details', optional: true),
      if (!form.isEdit) ...[
        _AdvanceFields(
          advance: form.advance,
          focusNode: _advance,
          bankFocusNode: _advanceBank,
          nextFocusNode: _security,
        ),
        OrderFormWidgets.standardGap,
      ],
      _SecurityFields(
        security: form.security,
        focusNode: _security,
        nextFocusNode: _discount,
      ),
      OrderFormWidgets.standardGap,
      ListenableBuilder(
        listenable: form,
        builder: (_, _) => OrderDiscountField(
          controller: form.discount,
          errorText: widget.errors.messageFor(OrderField.discount),
          focusNode: _discount,
          nextFocusNode: _confirm,
          isPercentage: form.isDiscountPercentage,
          onPercentageChanged: form.setDiscountPercentage,
          base: form.discountBase,
        ),
      ),
      OrderFormWidgets.standardGap,
      _ChargesField(charges: form.charges),
      ListenableBuilder(
        listenable: form.tax,
        builder: (_, _) => form.tax.showSwitch
            ? Padding(
                padding: const EdgeInsets.only(top: 12),
                child: ApplyTaxSwitch(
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
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (details.hasVehicles()) ...[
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
            OrderFormWidgets.standardGap,
          ],
          if (details.hasTotalProductCount()) ...[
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
    required this.nextFocusNode,
  });

  final SaveBookingSecurityController security;
  final FocusNode focusNode;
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
            nextFocusNode: nextFocusNode,
            suffix: security.hasAmount ? _PaidCheck(security: security) : null,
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
  const _PaidCheck({required this.security});

  final SaveBookingSecurityController security;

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
              child: Checkbox(
                value: security.isPaid,
                visualDensity: .compact,
                onChanged: locked
                    ? null
                    : (value) => security.setPaid(value ?? false),
                splashRadius: 0,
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

/// "Additional charges" with + (opens [SaveBookingAddChargeDialog]) and the
/// added charges, each removable; "No charges added" while there are none.
class _ChargesField extends StatelessWidget {
  const _ChargesField({required this.charges});

  final SaveBookingChargesController charges;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Additional charges',
            style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
          ),
          InkWell(
            onTap: () => SaveBookingAddChargeDialog.show(context, charges),
            borderRadius: BorderRadius.circular(4),
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: AppColors.purple.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Icon(Icons.add, size: 16, color: AppColors.purple),
            ),
          ),
        ],
      ),
      const SizedBox(height: 6),
      ListenableBuilder(
        listenable: charges,
        builder: (_, _) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (charges.charges.isEmpty)
              Center(
                child: Text(
                  'No charges added',
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                ),
              ),
            for (final charge in charges.charges)
              Container(
                margin: const EdgeInsets.only(bottom: 6),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: AppColors.offWhite,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: AppColors.purple.withValues(alpha: 0.2),
                    width: 1.5,
                  ),
                ),
                child: Row(
                  spacing: 8,
                  children: [
                    Expanded(
                      child: Text(
                        charge.name ?? 'Charge',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.nearBlack,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.purple.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        (charge.amount ?? 0).toCurrency(),
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColors.purple,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () => charges.remove(charge),
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.red.shade50,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.close,
                          size: 14,
                          color: Colors.red.shade600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    ],
  );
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
