import 'package:bookie_buddy_web/core/common/widgets/apply_tax_switch.dart';
import 'package:bookie_buddy_web/core/common/widgets/custom_phone_number_field.dart';
import 'package:bookie_buddy_web/core/constants/enums/app_premium_features_enum.dart';
import 'package:bookie_buddy_web/core/theme/app_field_theme.dart';
import 'package:bookie_buddy_web/features/auth/presentation/bloc/user_cubit/user_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/sales/controllers/save_sales_form_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/sales/widgets/save_sales_payment_fields.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/sales/widgets/save_sales_summary.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_date_picker_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_details_side_panel.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_form_widgets.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_product_search.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_product_table.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_staff_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_text_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_two_panel_layout.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// The sales form: products on the left, sale details on the right.
///
/// All state lives in [form]; [errors] are the last validation errors (to
/// highlight fields) and [onConfirm] saves.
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
    left: Column(
      children: [
        OrderProductSearch(isSales: true, onAdd: form.cart.add),
        const SizedBox(height: 12),
        Expanded(child: OrderProductTable(cart: form.cart)),
      ],
    ),
    right: _DetailsPanel(form: form, errors: errors, onConfirm: onConfirm),
  );
}

class _DetailsPanel extends StatelessWidget {
  const _DetailsPanel({
    required this.form,
    required this.errors,
    required this.onConfirm,
  });

  final SaveSalesFormController form;
  final List<OrderFieldError> errors;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    //TODO: use a feature gate to handle the feature related hiding and showing for this whatsapp message feature
    final canSendWhatsApp = context.read<UserCubit>().hasFeature(
      AppPremiumFeatures.whatsappMessage,
    );
    // Only the widgets that read form values listen to the form, so typing
    // in a field doesn't rebuild the whole panel.
    return OrderDetailsSidePanel(
      footer: SaveSalesSummary(form: form, onConfirm: onConfirm),
      children: [
        ListenableBuilder(
          listenable: form,
          builder: (_, _) => OrderDatePickerField(
            label: 'Sale Date',
            value: form.saleDate,
            onChanged: form.setSaleDate,
            firstDate: DateTime(2000),
            lastDate: DateTime.now(),
          ),
        ),

        OrderFormWidgets.standardGap,

        CustomPhoneNumberField(
          controller: form.client.phone1,
          hintText: 'Client Phone (WP)',
          isRequired: false,
          theme: AppFieldTheme.order,
        ),

        OrderFormWidgets.standardGap,

        OrderTextField(
          controller: form.client.address,
          hintText: 'Place',
          prefixIcon: Icons.location_on,
        ),

        OrderFormWidgets.standardGap,

        OrderStaffField(
          staff: form.staff,
          errorText: errors.messageFor(OrderField.staff),
        ),
        OrderFormWidgets.standardGap,

        OrderTextField(
          controller: form.description,
          hintText: 'Notes',
          maxLines: 3,
        ),

        OrderFormWidgets.standardGap,

        OrderTextField(
          controller: form.discount,
          hintText: 'Discount amount',
          label: 'Discount amount',
          digitsOnly: true,
          errorText: errors.messageFor(OrderField.discount),
        ),

        OrderFormWidgets.largeGap,

        SaveSalesPaymentFields(payment: form.payment),
        ListenableBuilder(
          listenable: form,
          builder: (_, _) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!form.isEdit && canSendWhatsApp) ...[
                OrderFormWidgets.standardGap,
                OrderFormWidgets.checkRow(
                  label: 'Send invoice to WhatsApp',
                  value: form.sendInvoice,
                  onChanged: form.setSendInvoice,
                ),
              ],
              if (!form.isEdit && form.isPastDate) ...[
                OrderFormWidgets.standardGap,
                OrderFormWidgets.checkRow(
                  label: 'Decrease stock quantity',
                  hint: 'If unchecked, the stock quantity will not be decreased from the inventory',
                  value: form.decreaseStockForPastDate,
                  onChanged: form.setDecreaseStockForPastDate,
                ),
              ],
              if (form.showTaxSwitch) ...[
                OrderFormWidgets.standardGap,
                ApplyTaxSwitch(
                  value: form.isTaxApplied,
                  onChanged: form.setTaxApplied,
                  itemName: 'sale',
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
