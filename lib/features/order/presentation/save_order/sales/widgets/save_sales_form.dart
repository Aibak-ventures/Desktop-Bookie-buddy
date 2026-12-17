import 'package:bookie_buddy_web/core/common/widgets/custom_phone_number_field.dart';
import 'package:bookie_buddy_web/core/theme/app_field_theme.dart';
import 'package:bookie_buddy_web/core/ui/focus_chain.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/sales/controllers/save_sales_form_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/sales/widgets/save_sales_payment_fields.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/sales/widgets/save_sales_summary.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_date_picker_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_details_side_panel.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_discount_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_form_widgets.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_products_panel.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_staff_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_text_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_two_panel_layout.dart';
import 'package:material_ui/material_ui.dart';

/// The sales form: products on the left; the sale details on the right, in
/// one panel (sales has no steps).
///
/// All state lives in [form]; [errors] are the last validation errors (to
/// highlight fields) and [onConfirm] saves.
/// This panel's fields, in Enter order (see [FocusChain]).
enum _Field { staff, date, phone, place, discount, cash, bank, notes, confirm }

class SaveSalesForm extends StatelessWidget {
  const SaveSalesForm({
    required this.form,
    required this.errors,
    required this.onConfirm,
    super.key,
  });

  final SaveSalesFormController form;
  final List<OrderFieldError> errors;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) => OrderTwoPanelLayout(
    left: OrderProductsPanel(
      cart: form.cart,
      isSales: true,
      isEdit: form.isEdit,
    ),
    right: _RightPanel(form: form, errors: errors, onConfirm: onConfirm),
  );
}

class _RightPanel extends StatefulWidget {
  const _RightPanel({
    required this.form,
    required this.errors,
    required this.onConfirm,
  });

  final SaveSalesFormController form;
  final List<OrderFieldError> errors;
  final VoidCallback onConfirm;

  @override
  State<_RightPanel> createState() => _RightPanelState();
}

class _RightPanelState extends State<_RightPanel> {
  final _focus = FocusChain(_Field.values);

  SaveSalesFormController get form => widget.form;
  List<OrderFieldError> get errors => widget.errors;

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Only the widgets that read form values listen to the form, so typing
    // in a field doesn't rebuild the whole panel.
    return OrderDetailsSidePanel(
      footer: SaveSalesSummary(
        form: form,
        onConfirm: widget.onConfirm,
        confirmFocusNode: _focus[.confirm],
      ),
      children: [
        // 1. The sale
        OrderStaffField(
          staff: form.staff,
          errorText: errors.messageFor(OrderField.staff),
          focusNode: _focus[.staff],
          nextFocusNode: _focus.next(.staff),
        ),
        OrderFormWidgets.standardGap,
        ListenableBuilder(
          listenable: form,
          builder: (_, _) => OrderDatePickerField(
            label: 'Sale date',
            value: form.saleDate,
            onChanged: form.setSaleDate,
            // Like the old screens: a year back on create, 5 years on edit.
            firstDate: form.isEdit
                ? DateTime(DateTime.now().year - 5)
                : DateTime.now().subtract(const Duration(days: 365)),
            lastDate: DateTime.now(),
            focusNode: _focus[.date],
            nextFocusNode: _focus.next(.date),
          ),
        ),
        OrderFormWidgets.largeGap,

        // 2. Client
        OrderFormWidgets.label('Client details'),
        CustomPhoneNumberField(
          controller: form.client.phone1,
          hintText: 'Client Phone (WP)',
          isRequired: false,
          textInputAction: TextInputAction.next,
          focusNode: _focus[.phone],
          nextFocusNode: _focus.next(.phone),
          theme: AppFieldTheme.order,
        ),
        OrderFormWidgets.standardGap,
        OrderTextField(
          controller: form.client.address,
          hintText: 'Place',
          prefixIcon: Icons.location_on,
          focusNode: _focus[.place],
          nextFocusNode: _focus.next(.place),
        ),
        OrderFormWidgets.largeGap,

        // 3. Payment
        OrderFormWidgets.label('Payment details'),
        ListenableBuilder(
          // The cash amount only shows while split.
          listenable: form.payment,
          builder: (_, _) => OrderDiscountField(
            controller: form.discount,
            errorText: errors.messageFor(OrderField.discount),
            focusNode: _focus[.discount],
            // Not split: the account picker follows (Tab order).
            nextFocusNode: form.payment.isSplit ? _focus[.cash] : null,
          ),
        ),

        OrderFormWidgets.smallGap,
        SaveSalesPaymentFields(
          payment: form.payment,
          amountFocusNode: _focus[.cash],
          bankAmountFocusNode: _focus[.bank],
          nextFocusNode: _focus[.notes],
        ),
        OrderFormWidgets.largeGap,

        // 4. Other
        OrderFormWidgets.label('Other details', optional: true),
        OrderTextField(
          controller: form.description,
          hintText: 'Notes',
          maxLines: 3,
          focusNode: _focus[.notes],
          nextFocusNode: _focus.next(.notes),
        ),
        ListenableBuilder(
          listenable: form,
          builder: (_, _) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Adds its own gap, and nothing for shops without WhatsApp.
              if (!form.isEdit)
                OrderFormWidgets.sendInvoiceOption(
                  value: form.sendInvoice,
                  onChanged: form.setSendInvoice,
                ),
              if (!form.isEdit && form.isPastDate) ...[
                OrderFormWidgets.standardGap,
                OrderFormWidgets.checkRow(
                  label: 'Decrease stock quantity',
                  icon: Icons.inventory_2_outlined,
                  hint:
                      'If unchecked, the stock quantity will not be '
                      'decreased from the inventory',
                  value: form.decreaseStockForPastDate,
                  onChanged: form.setDecreaseStockForPastDate,
                ),
              ],
            ],
          ),
        ),
        ListenableBuilder(
          listenable: form.tax,
          builder: (_, _) => form.tax.showSwitch
              ? Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: OrderFormWidgets.taxOption(
                    value: form.tax.isApplied,
                    onChanged: form.tax.setApplied,
                    itemName: 'sale',
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}
