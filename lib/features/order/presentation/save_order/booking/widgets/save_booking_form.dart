import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_form_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/widgets/save_booking_client_step.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/widgets/save_booking_left_panel.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_details_side_panel.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_two_panel_layout.dart';
import 'package:bookie_buddy_web/utils/extensions/context_extensions.dart';
import 'package:material_ui/material_ui.dart';

/// The booking form: dates and products on the left; on the right, two
/// steps as in the old screens — "Client details", then payment.
///
/// All state lives in [form]; the panel only remembers the step and the
/// errors of its last Continue.
class SaveBookingForm extends StatefulWidget {
  const SaveBookingForm({required this.form, super.key});

  final SaveBookingFormController form;

  @override
  State<SaveBookingForm> createState() => _SaveBookingFormState();
}

class _SaveBookingFormState extends State<SaveBookingForm> {
  bool _isPaymentStep = false;
  List<OrderFieldError> _errors = const [];

  void _continue() {
    final errors = widget.form.validateClientStep();
    setState(() => _errors = errors);
    if (errors.isNotEmpty) {
      context.showSnackBar(errors.first.message, isError: true);
      return;
    }
    setState(() => _isPaymentStep = true);
  }

  @override
  Widget build(BuildContext context) => OrderTwoPanelLayout(
    left: SaveBookingLeftPanel(form: widget.form),
    right: AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child: _isPaymentStep
          ? _PaymentStepPlaceholder(
              key: const ValueKey('payment'),
              onBack: () => setState(() => _isPaymentStep = false),
            )
          : SaveBookingClientStep(
              key: const ValueKey('client'),
              form: widget.form,
              errors: _errors,
              onContinue: _continue,
            ),
    ),
  );
}

// TODO(order-refactor): the payment step (4d).
class _PaymentStepPlaceholder extends StatelessWidget {
  const _PaymentStepPlaceholder({required this.onBack, super.key});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) => OrderDetailsSidePanel(
    children: [
      TextButton.icon(
        onPressed: onBack,
        icon: const Icon(Icons.arrow_back, size: 20),
        label: const Text('Back'),
      ),
      Text(
        'Payment comes in the next step.',
        style: TextStyle(color: Colors.grey.shade600),
      ),
    ],
  );
}
