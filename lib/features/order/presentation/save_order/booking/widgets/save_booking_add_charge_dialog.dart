import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_charges_controller.dart';
import 'package:bookie_buddy_web/utils/extensions/context_extensions.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// "Add Charge" (copied from the old booking screen): a name and an amount,
/// added to [charges] on Add; [SaveBookingChargesController.add] says what's
/// wrong, if anything.
class SaveBookingAddChargeDialog extends StatefulWidget {
  const SaveBookingAddChargeDialog._({required this.charges});

  final SaveBookingChargesController charges;

  static Future<void> show(
    BuildContext context,
    SaveBookingChargesController charges,
  ) => showDialog<void>(
    context: context,
    builder: (_) => SaveBookingAddChargeDialog._(charges: charges),
  );

  @override
  State<SaveBookingAddChargeDialog> createState() =>
      _SaveBookingAddChargeDialogState();
}

class _SaveBookingAddChargeDialogState
    extends State<SaveBookingAddChargeDialog> {
  final _name = TextEditingController();
  final _amount = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _amount.dispose();
    super.dispose();
  }

  void _add() {
    final error = widget.charges.add(
      name: _name.text,
      amount: int.tryParse(_amount.text),
    );
    if (error != null) {
      context.showSnackBar(error, isError: true);
      return;
    }
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Add Charge', style: TextStyle(fontSize: 16)),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextField(
          controller: _name,
          autofocus: true,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(
            labelText: 'Name',
            hintText: 'e.g., Delivery',
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _amount,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          onSubmitted: (_) => _add(),
          decoration: const InputDecoration(
            labelText: 'Amount',
            prefixText: '₹ ',
          ),
        ),
      ],
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.of(context).pop(),
        child: const Text('Cancel'),
      ),
      ElevatedButton(onPressed: _add, child: const Text('Add')),
    ],
  );
}
