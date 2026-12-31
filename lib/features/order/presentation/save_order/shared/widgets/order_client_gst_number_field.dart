import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_client_gst_number_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_form_widgets.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_text_field.dart';
import 'package:material_ui/material_ui.dart';

/// The client's GSTIN, behind a "+ Add GST" checkbox. A client who already
/// has one gets the field alone.
class OrderClientGstNumberField extends StatelessWidget {
  const OrderClientGstNumberField({
    required this.controller,
    this.errorText,
    this.focusNode,
    this.nextFocusNode,
    super.key,
  });

  final OrderClientGstNumberController controller;
  final String? errorText;
  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([
      controller.isEnabledNotifier,
      controller.hasSavedGstNumberNotifier,
    ]),
    builder: (context, _) {
      final isEnabled = controller.isEnabled;
      final hasSavedGstNumber = controller.hasSavedGstNumberNotifier.value;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (!hasSavedGstNumber)
            InkWell(
              onTap: () => controller.setEnabled(!isEnabled),
              borderRadius: BorderRadius.circular(6),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Transform.scale(
                    scale: .9,
                    child: Checkbox(
                      value: isEnabled,
                      visualDensity: .compact,
                      onChanged: (value) =>
                          controller.setEnabled(value ?? false),
                      splashRadius: 0,
                    ),
                  ),
                  Text(
                    '+ Add GST',
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
          if (isEnabled) ...[
            if (!hasSavedGstNumber) OrderFormWidgets.standardGap,
            OrderTextField(
              controller: controller,
              hintText: 'GSTIN',
              prefixIcon: Icons.receipt_long,
              upperCase: true,
              errorText: errorText,
              focusNode: focusNode,
              nextFocusNode: nextFocusNode,
            ),
          ],
        ],
      );
    },
  );
}
