import 'package:bookie_buddy_web/core/common/widgets/custom_phone_number_field.dart';
import 'package:bookie_buddy_web/core/theme/app_field_theme.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_form_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/widgets/save_booking_documents_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/widgets/save_booking_summary.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_client_name_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_details_side_panel.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_form_widgets.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_staff_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_text_field.dart';
import 'package:material_ui/material_ui.dart';

/// The first step of the booking's right panel (ends with Continue). Today:
/// the client (name search, phones, place), the WhatsApp invoice option,
/// documents, staff and notes, with the totals at the bottom. Fields may
/// move between the steps; the step's name stays.
///
/// [errors] highlight fields; [onContinue] checks this step and moves on.
class SaveBookingFirstStep extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final client = form.client;
    return OrderDetailsSidePanel(
      footer: SaveBookingSummary(
        form: form,
        buttonLabel: 'Continue',
        onPressed: onContinue,
      ),
      children: [
        OrderFormWidgets.label('Client details'),
        OrderClientNameField(
          client: client,
          // The old screens' hints.
          hintText: form.isEdit
              ? 'Search client by name'
              : 'Type or Search name',
          errorText: errors.messageFor(OrderField.clientName),
        ),
        OrderFormWidgets.standardGap,
        CustomPhoneNumberField(
          controller: client.phone1,
          hintText: form.isEdit ? 'Phone' : 'Whatsapp number',
          textInputAction: TextInputAction.next,
          theme: AppFieldTheme.order,
        ),
        OrderFormWidgets.standardGap,
        CustomPhoneNumberField(
          controller: client.phone2,
          hintText: 'Phone 2',
          isRequired: false,
          textInputAction: TextInputAction.next,
          theme: AppFieldTheme.order,
        ),
        OrderFormWidgets.standardGap,
        OrderTextField(
          controller: client.address,
          hintText: 'place',
          prefixIcon: Icons.location_on,
        ),
        ListenableBuilder(
          listenable: form,
          builder: (_, _) => OrderFormWidgets.sendInvoiceOption(
            value: form.sendInvoice,
            onChanged: form.setSendInvoice,
          ),
        ),
        OrderFormWidgets.standardGap,
        SaveBookingDocumentsField(documents: form.documents),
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
      ],
    );
  }
}
