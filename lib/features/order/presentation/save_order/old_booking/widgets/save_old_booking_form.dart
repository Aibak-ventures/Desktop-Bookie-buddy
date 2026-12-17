import 'package:bookie_buddy_web/core/common/widgets/custom_phone_number_field.dart';
import 'package:bookie_buddy_web/core/theme/app_field_theme.dart';
import 'package:bookie_buddy_web/core/ui/focus_chain.dart';
import 'package:bookie_buddy_web/features/accounts/presentation/common/widgets/account_selection_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/widgets/save_booking_schedule_section.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/old_booking/controllers/save_old_booking_form_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_client_name_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_details_side_panel.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_discount_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_form_widgets.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_products_panel.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_staff_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_summary_footer.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_text_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_two_panel_layout.dart';
import 'package:material_ui/material_ui.dart';

/// The old-booking form, laid out as the old screen's tab: the dates card
/// above the products on the left; staff, client, notes, discount, tax and
/// the payment account on the right, with the total and "Save Old Booking".
///
/// All state lives in [form]; [errors] are the last validation errors (to
/// highlight fields) and [onConfirm] saves.
/// This panel's fields, in Enter order (see [FocusChain]).
enum _Field { staff, name, phone1, phone2, place, discount, tax, notes, save }

class SaveOldBookingForm extends StatefulWidget {
  const SaveOldBookingForm({
    required this.form,
    required this.errors,
    required this.onConfirm,
    super.key,
  });

  final SaveOldBookingFormController form;
  final List<OrderFieldError> errors;
  final VoidCallback onConfirm;

  @override
  State<SaveOldBookingForm> createState() => _SaveOldBookingFormState();
}

class _SaveOldBookingFormState extends State<SaveOldBookingForm> {
  final _search = FocusNode(debugLabel: 'product search');

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final form = widget.form;
    return OrderTwoPanelLayout(
      left: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SaveBookingScheduleSection(
            schedule: form.schedule,
            onDone: _search.requestFocus,
          ),
          const SizedBox(height: 16),
          Expanded(
            child: OrderProductsPanel(
              cart: form.cart,
              isSales: false,
              isEdit: form.isEdit,
              days: form.schedule,
              searchFocusNode: _search,
            ),
          ),
        ],
      ),
      right: _RightPanel(
        form: form,
        errors: widget.errors,
        onConfirm: widget.onConfirm,
      ),
    );
  }
}

/// The same blocks as sales: staff; client details; payment details
/// (discount, typed tax, the account); other details (notes).
///
/// Enter moves down the fields to the button: staff → name → phone →
/// phone 2 → place → discount → tax → notes → Save (the account is picked
/// with the mouse). Picking a client skips its phones: to the place, or to
/// the discount when it has one.
class _RightPanel extends StatefulWidget {
  const _RightPanel({
    required this.form,
    required this.errors,
    required this.onConfirm,
  });

  final SaveOldBookingFormController form;
  final List<OrderFieldError> errors;
  final VoidCallback onConfirm;

  @override
  State<_RightPanel> createState() => _RightPanelState();
}

class _RightPanelState extends State<_RightPanel> {
  final _focus = FocusChain(_Field.values);

  SaveOldBookingFormController get form => widget.form;
  List<OrderFieldError> get errors => widget.errors;

  /// After a pick, on to the phone (Enter then moves down the rest).
  void _onClientSelected() => WidgetsBinding.instance.addPostFrameCallback((_) {
    if (mounted) _focus[.phone1].requestFocus();
  });

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final client = form.client;
    return OrderDetailsSidePanel(
      footer: _Summary(
        form: form,
        onConfirm: widget.onConfirm,
        focusNode: _focus[.save],
      ),
      children: [
        OrderStaffField(
          staff: form.staff,
          errorText: errors.messageFor(OrderField.staff),
          focusNode: _focus[.staff],
          nextFocusNode: _focus.next(.staff),
        ),
        OrderFormWidgets.largeGap,

        OrderFormWidgets.label('Client details'),
        OrderClientNameField(
          client: client,
          hintText: 'Type or search name',
          errorText: errors.messageFor(OrderField.clientName),
          focusNode: _focus[.name],
          onSubmitName: _focus[.phone1].requestFocus,
          onClientSelected: _onClientSelected,
        ),
        OrderFormWidgets.standardGap,
        CustomPhoneNumberField(
          controller: client.phone1,
          hintText: 'Client Phone',
          isRequired: false,
          textInputAction: TextInputAction.next,
          focusNode: _focus[.phone1],
          nextFocusNode: _focus.next(.phone1),
          theme: AppFieldTheme.order,
        ),
        OrderFormWidgets.standardGap,
        CustomPhoneNumberField(
          controller: client.phone2,
          hintText: 'Client Phone 2 (Optional)',
          isRequired: false,
          textInputAction: TextInputAction.next,
          focusNode: _focus[.phone2],
          nextFocusNode: _focus.next(.phone2),
          theme: AppFieldTheme.order,
        ),
        OrderFormWidgets.standardGap,
        OrderTextField(
          controller: client.address,
          hintText: 'Place / Address',
          prefixIcon: Icons.location_on,
          focusNode: _focus[.place],
          nextFocusNode: _focus.next(.place),
        ),
        OrderFormWidgets.largeGap,

        OrderFormWidgets.label('Payment details'),
        OrderDiscountField(
          controller: form.discount,
          errorText: errors.messageFor(OrderField.discount),
          focusNode: _focus[.discount],
          nextFocusNode: _focus.next(.discount),
        ),
        OrderFormWidgets.standardGap,
        OrderTextField(
          controller: form.taxAmount,
          label: 'Tax Amount (Optional)',
          hintText: 'Tax Amount (Optional)',
          prefixIcon: Icons.currency_rupee_sharp,
          digitsOnly: true,
          focusNode: _focus[.tax],
          // The payment account follows (Tab order).
        ),
        OrderFormWidgets.standardGap,
        ListenableBuilder(
          listenable: form,
          builder: (_, _) => AccountSelectionField(
            fieldTheme: .order,
            selectedAccount: form.account,
            onChanged: form.setAccount,
            onDefaultSelected: form.setDefaultAccount,
            label: 'Payment Option',
          ),
        ),
        OrderFormWidgets.largeGap,

        OrderFormWidgets.label('Other details', optional: true),
        OrderTextField(
          controller: form.description,
          hintText: 'Notes / Description',
          maxLines: 3,
          focusNode: _focus[.notes],
          nextFocusNode: _focus.next(.notes),
        ),
        OrderFormWidgets.largeGap,
      ],
    );
  }
}

/// The total (products − discount + tax), expandable to the breakdown, and
/// "Save Old Booking".
class _Summary extends StatelessWidget {
  const _Summary({
    required this.form,
    required this.onConfirm,
    required this.focusNode,
  });

  final SaveOldBookingFormController form;
  final VoidCallback onConfirm;
  final FocusNode focusNode;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: form,
    builder: (_, _) {
      final days = form.schedule.effectiveRentalDays;
      return OrderSummaryFooter(
        total: form.payableTotal,
        totalLabel: days > 1 ? 'Total amount ($days days)' : 'Total amount',
        confirmLabel: 'Save Old Booking',
        onConfirm: onConfirm,
        confirmFocusNode: focusNode,
        fields: [
          OrderSummaryFooter.row('Product total', form.productTotal),
          if (form.discountAmount > 0)
            OrderSummaryFooter.discount(form.discountAmount),
          if (form.typedTaxAmount > 0)
            OrderSummaryFooter.row('Tax', form.typedTaxAmount),
          OrderSummaryFooter.totalRow(form.payableTotal),
        ],
      );
    },
  );
}
