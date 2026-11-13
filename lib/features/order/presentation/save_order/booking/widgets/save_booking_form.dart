import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_form_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/widgets/save_booking_first_step.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/widgets/save_booking_left_panel.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/widgets/save_booking_second_step.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_two_panel_layout.dart';
import 'package:bookie_buddy_web/utils/extensions/context_extensions.dart';
import 'package:material_ui/material_ui.dart';

/// The booking form: the schedule and products on the left; on the right,
/// two steps as in the old screens — the first ends with Continue, the
/// second with Confirm.
///
/// All state lives in [form]. The panel remembers the step and the errors of
/// its last Continue; [errors] are the screen's, from the last Confirm, and
/// [onConfirm] saves.
class SaveBookingForm extends StatefulWidget {
  const SaveBookingForm({
    required this.form,
    required this.errors,
    required this.onConfirm,
    super.key,
  });

  final SaveBookingFormController form;
  final List<OrderFieldError> errors;
  final VoidCallback onConfirm;

  @override
  State<SaveBookingForm> createState() => _SaveBookingFormState();
}

class _SaveBookingFormState extends State<SaveBookingForm> {
  bool _isSecondStep = false;
  List<OrderFieldError> _continueErrors = const [];

  void _continue() {
    final errors = widget.form.validateFirstStep();
    setState(() => _continueErrors = errors);
    if (errors.isNotEmpty) {
      context.showSnackBar(errors.first.message, isError: true);
      return;
    }
    setState(() => _isSecondStep = true);
  }

  @override
  Widget build(BuildContext context) => OrderTwoPanelLayout(
    left: SaveBookingLeftPanel(form: widget.form),
    right: AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child: _isSecondStep
          ? SaveBookingSecondStep(
              key: const ValueKey('second'),
              form: widget.form,
              errors: widget.errors,
              onBack: () => setState(() => _isSecondStep = false),
              onConfirm: widget.onConfirm,
            )
          : SaveBookingFirstStep(
              key: const ValueKey('first'),
              form: widget.form,
              errors: _continueErrors,
              onContinue: _continue,
            ),
    ),
  );
}
