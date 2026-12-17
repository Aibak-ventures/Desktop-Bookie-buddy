import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/cubit/order_product_scan_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_product_scan_errors.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Adds products by typing their codes (or scanning into the field). Stays
/// open for the next code, and shows the last product added and the codes
/// that weren't. Those stay in the form too, so closing it early loses none.
class OrderProductCodeDialog extends StatefulWidget {
  const OrderProductCodeDialog({super.key});

  static Future<void> show(
    BuildContext context, {
    required OrderProductScanCubit scan,
  }) => showDialog<void>(
    context: context,
    builder: (_) =>
        BlocProvider.value(value: scan, child: const OrderProductCodeDialog()),
  );

  @override
  State<OrderProductCodeDialog> createState() => _OrderProductCodeDialogState();
}

class _OrderProductCodeDialogState extends State<OrderProductCodeDialog> {
  final _code = TextEditingController();
  final _focus = FocusNode(debugLabel: 'product code');
  String? _lastAdded;

  @override
  void dispose() {
    _code.dispose();
    _focus.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final code = _code.text.trim();
    // Ready for the next code while this one is looked up.
    _code.clear();
    _focus.requestFocus();
    if (code.isEmpty) return;
    final added = await context.read<OrderProductScanCubit>().addByCode(code);
    if (mounted && added != null) setState(() => _lastAdded = added);
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    backgroundColor: Colors.white,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    title: const Text(
      'Add product by code',
      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    ),
    content: SizedBox(
      width: 420,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _code,
            focusNode: _focus,
            autofocus: true,
            // Keeps the focus on Enter, for the next code.
            onEditingComplete: () {},
            onSubmitted: (_) => _submit(),
            style: const TextStyle(fontSize: 14),
            decoration: const InputDecoration(
              hintText: 'Type or scan a code, e.g. S3-P125-V480',
              prefixIcon: Icon(Icons.qr_code_scanner, size: 18),
              border: OutlineInputBorder(),
              isDense: true,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(height: 20, child: _status()),
          const OrderProductScanErrors(),
        ],
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Done'),
      ),
      FilledButton(
        style: FilledButton.styleFrom(backgroundColor: AppColors.purple),
        onPressed: _submit,
        child: const Text('Add'),
      ),
    ],
  );

  Widget _status() {
    final isLookingUp = context.select(
      (OrderProductScanCubit c) => c.state.isLookingUp,
    );
    return Text(
      isLookingUp ? 'Finding product…' : _lastAdded ?? '',
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: 12,
        color: isLookingUp ? Colors.grey.shade600 : Colors.green.shade700,
      ),
    );
  }
}
