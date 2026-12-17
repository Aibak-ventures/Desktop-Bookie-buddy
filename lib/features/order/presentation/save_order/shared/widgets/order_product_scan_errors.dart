import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/cubit/order_product_scan_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// The codes that weren't added and why, until dismissed; nothing when there
/// are none. Shows the newest [_maxShown] and counts the rest.
///
/// Reads [OrderProductScanCubit] from the context.
class OrderProductScanErrors extends StatelessWidget {
  const OrderProductScanErrors({super.key});

  static const _maxShown = 3;

  @override
  Widget build(BuildContext context) {
    final errors = context.select((OrderProductScanCubit c) => c.state.errors);
    if (errors.isEmpty) return const SizedBox.shrink();
    final hidden = errors.length - _maxShown;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      padding: const EdgeInsets.only(left: 12),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                [
                  ...errors.take(_maxShown),
                  if (hidden > 0) '+$hidden more',
                ].join('\n'),
                style: TextStyle(fontSize: 12, color: Colors.red.shade700),
              ),
            ),
          ),
          // Mouse only, like the scan buttons.
          ExcludeFocus(
            child: IconButton(
              onPressed: context.read<OrderProductScanCubit>().dismissErrors,
              tooltip: 'Dismiss',
              icon: const Icon(Icons.close, size: 16),
              color: Colors.red.shade700,
            ),
          ),
        ],
      ),
    );
  }
}
