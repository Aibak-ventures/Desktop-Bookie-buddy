import 'package:bookie_buddy_web/core/common/widgets/custom_phone_number_field.dart';
import 'package:bookie_buddy_web/core/theme/app_field_theme.dart';
import 'package:bookie_buddy_web/core/ui/focus_chain.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_form_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/widgets/save_booking_documents_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/widgets/save_booking_summary.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_client_gst_number_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_client_name_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_details_side_panel.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_form_widgets.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_staff_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_text_field.dart';
import 'package:material_ui/material_ui.dart';

/// The first step of the booking's right panel (ends with Continue). Today:
/// staff, the client (name search, phones, place), documents and notes,
/// with the totals at the bottom. Fields may move between the steps; the
/// step's name stays.
///
/// [errors] highlight fields; [onContinue] checks this step and moves on.
///
/// Enter moves down the fields to Continue: staff → name → phone → phone 2
/// → GSTIN (when shown) → place → notes → Continue. Picking a client also
/// goes to the phone.
/// This panel's fields, in Enter order (see [FocusChain]).
enum _Field {
  staff,
  name,
  phone1,
  phone2,
  gstNumber,
  place,
  notes,
  continueButton,
}

class SaveBookingFirstStep extends StatefulWidget {
  const SaveBookingFirstStep({
    required this.form,
    required this.errors,
    required this.onContinue,
    super.key,
  });

  final SaveBookingFormController form;
  final List<OrderFieldError> errors;
  final VoidCallback onContinue;

  @override
  State<SaveBookingFirstStep> createState() => _SaveBookingFirstStepState();
}

class _SaveBookingFirstStepState extends State<SaveBookingFirstStep> {
  final _focus = FocusChain(_Field.values);

  SaveBookingFormController get form => widget.form;
  List<OrderFieldError> get errors => widget.errors;

  /// After a pick, on to the phone (Enter then Tab through the rest). Waits
  /// a frame so the filled-in details don't steal the focus back.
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
    final gstNumber = client.gstNumber!;
    return OrderDetailsSidePanel(
      footer: SaveBookingSummary(
        form: form,
        buttonLabel: 'Continue',
        onPressed: widget.onContinue,
        buttonFocusNode: _focus[.continueButton],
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
          // The old screens' hints.
          hintText: form.isEdit
              ? 'Search client by name'
              : 'Type or Search name',
          errorText: errors.messageFor(OrderField.clientName),
          focusNode: _focus[.name],
          onSubmitName: _focus[.phone1].requestFocus,
          onClientSelected: _onClientSelected,
        ),
        OrderFormWidgets.standardGap,

        CustomPhoneNumberField(
          controller: client.phone1,
          hintText: form.isEdit ? 'Phone' : 'Whatsapp number',
          textInputAction: TextInputAction.next,
          focusNode: _focus[.phone1],
          nextFocusNode: _focus.next(.phone1),
          theme: AppFieldTheme.order,
        ),
        OrderFormWidgets.standardGap,

        ValueListenableBuilder(
          valueListenable: gstNumber.isEnabledNotifier,
          builder: (context, isGstNumberShown, _) => CustomPhoneNumberField(
            controller: client.phone2,
            hintText: 'Phone 2',
            isRequired: false,
            textInputAction: TextInputAction.next,
            focusNode: _focus[.phone2],
            nextFocusNode: isGstNumberShown
                ? _focus[.gstNumber]
                : _focus[.place],
            theme: AppFieldTheme.order,
          ),
        ),
        OrderFormWidgets.standardGap,

        OrderClientGstNumberField(
          controller: gstNumber,
          errorText: errors.messageFor(OrderField.gstNumber),
          focusNode: _focus[.gstNumber],
          nextFocusNode: _focus.next(.gstNumber),
        ),
        OrderFormWidgets.standardGap,

        OrderTextField(
          controller: client.address,
          hintText: 'place',
          prefixIcon: Icons.location_on,
          focusNode: _focus[.place],
          nextFocusNode: _focus.next(.place),
        ),
        OrderFormWidgets.largeGap,
        SaveBookingDocumentsField(documents: form.documents),

        OrderFormWidgets.standardGap,
        OrderTextField(
          controller: form.description,
          hintText: 'Notes',
          maxLines: 3,
          focusNode: _focus[.notes],
          nextFocusNode: _focus.next(.notes),
        ),
      ],
    );
  }
}
