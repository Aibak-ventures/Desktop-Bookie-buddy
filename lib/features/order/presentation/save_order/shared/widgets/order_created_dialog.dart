import 'dart:async';

import 'package:bookie_buddy_web/core/app/bloc/details_drawer_cubit/details_drawer_cubit.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/helpers/order_invoice_actions.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_type.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Confirms a newly created order of any [type], in the old success dialog's
/// design, and closes itself after a 10-second countdown. When the record's [id] is
/// known it also offers the invoice PDF and the record's details drawer.
class OrderCreatedDialog extends StatefulWidget {
  const OrderCreatedDialog({required this.type, required this.id, super.key});

  final OrderType type;
  final int? id;

  /// Returns true when the user opened the details drawer, so the caller
  /// must not navigate away (switching tabs closes the drawer).
  static Future<bool> show(
    BuildContext context, {
    required OrderType type,
    required int? id,
  }) async =>
      await showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (_) => OrderCreatedDialog(type: type, id: id),
      ) ??
      false;

  @override
  State<OrderCreatedDialog> createState() => _OrderCreatedDialogState();
}

class _OrderCreatedDialogState extends State<OrderCreatedDialog> {
  static const _autoCloseSeconds = 10;

  /// Ticks once a second to count down, then closes the dialog.
  late final Timer _timer;
  int _secondsLeft = _autoCloseSeconds;

  OrderType get _type => widget.type;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_secondsLeft <= 1) return _close();
      setState(() => _secondsLeft--);
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void _close({bool openedDetails = false}) {
    _timer.cancel();
    if (mounted) Navigator.pop(context, openedDetails);
  }

  void _viewDetails(int id) {
    context.read<DetailsDrawerCubit>().open(
      _type == OrderType.sales
          ? DetailsDrawerType.sales
          : DetailsDrawerType.booking,
      id,
    );
    _close(openedDetails: true);
  }

  @override
  Widget build(BuildContext context) {
    final id = widget.id;
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_circle_rounded, color: Colors.green, size: 64),
          const SizedBox(height: 16),
          const Text(
            'Successful!',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${_type.recordName} has been successfully created.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 8),
          Text(
            'Auto-closing in $_secondsLeft ${_secondsLeft == 1 ? 'second' : 'seconds'}...',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade500,
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 24),
          // The main actions side by side; Close, the least important,
          // full width below.
          if (id != null) ...[
            Row(
              spacing: 12,
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => OrderInvoiceActions.openInvoicePdf(
                      context,
                      type: _type,
                      id: id,
                    ),
                    style: _Buttons.outlined(AppColors.purple),
                    child: const Text(
                      'View Invoice',
                      style: TextStyle(color: AppColors.purple, fontSize: 13),
                    ),
                  ),
                ),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _viewDetails(id),
                    style: _Buttons.filled,
                    child: Text(
                      'View ${_type.recordName}',
                      style: const TextStyle(color: Colors.white, fontSize: 13),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
          ],
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: _close,
              style: _Buttons.outlined(Colors.grey.shade300),
              child: Text(
                'Close',
                style: TextStyle(color: Colors.grey.shade700),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The old success dialog's button shape.
abstract final class _Buttons {
  static const _padding = EdgeInsets.symmetric(vertical: 12);
  static final _shape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(8),
  );

  static ButtonStyle outlined(Color border) => OutlinedButton.styleFrom(
    padding: _padding,
    side: BorderSide(color: border),
    shape: _shape,
  );

  static final filled = ElevatedButton.styleFrom(
    backgroundColor: AppColors.purple,
    padding: _padding,
    shape: _shape,
  );
}
