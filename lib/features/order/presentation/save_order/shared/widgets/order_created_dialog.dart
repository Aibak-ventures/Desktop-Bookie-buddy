import 'package:bookie_buddy_web/core/app/bloc/details_drawer_cubit/details_drawer_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/helpers/order_invoice_actions.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_type.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Confirms a newly created order of any [type]. When its [id] is known it
/// offers the invoice PDF and the record's details drawer.
class OrderCreatedDialog extends StatelessWidget {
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
        builder: (_) => OrderCreatedDialog(type: type, id: id),
      ) ??
      false;

  DetailsDrawerType get _drawerType => type == OrderType.sales
      ? DetailsDrawerType.sales
      : DetailsDrawerType.booking;

  void _viewDetails(BuildContext context, int id) {
    context.read<DetailsDrawerCubit>().open(_drawerType, id);
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final id = this.id;
    return AlertDialog(
      icon: const Icon(Icons.check_circle, color: Colors.green, size: 48),
      title: Text('${type.recordName} created successfully'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Close'),
        ),
        if (id != null) ...[
          OutlinedButton(
            onPressed: () =>
                OrderInvoiceActions.openInvoicePdf(context, type: type, id: id),
            child: const Text('View Invoice'),
          ),
          ElevatedButton(
            onPressed: () => _viewDetails(context, id),
            child: Text('View ${type.recordName}'),
          ),
        ],
      ],
    );
  }
}
