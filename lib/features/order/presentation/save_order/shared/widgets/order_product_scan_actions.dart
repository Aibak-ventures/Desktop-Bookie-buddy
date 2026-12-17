import 'package:bookie_buddy_web/core/app/bloc/details_drawer_cubit/details_drawer_cubit.dart';
import 'package:bookie_buddy_web/core/common/widgets/barcode_scanner_listener.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/cubit/order_product_scan_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_product_code_dialog.dart';
import 'package:bookie_buddy_web/utils/extensions/context_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// The scan buttons next to the product search: scanner mode on/off, and
/// entering a code by hand. Scans are only read while these are on screen,
/// and not under the details drawer.
///
/// Reads [OrderProductScanCubit] from the context.
class OrderProductScanActions extends StatelessWidget {
  const OrderProductScanActions({required this.isEdit, super.key});

  /// Editing opens a page of its own, above the details drawer.
  final bool isEdit;

  /// Says what was added. What wasn't is listed by [OrderProductScanErrors].
  Future<void> _onScan(BuildContext context, String code) async {
    final added = await context.read<OrderProductScanCubit>().addByCode(code);
    if (added == null || !context.mounted) return;
    context.showSnackBar(
      added,
      isTitleVisible: false,
      duration: const Duration(milliseconds: 1500),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scan = context.watch<OrderProductScanCubit>();
    final state = scan.state;
    final isUnderDrawer =
        context.select((DetailsDrawerCubit c) => c.state.isOpen) && !isEdit;
    return BarcodeScannerListener(
      enabled: state.isScannerOn && !isUnderDrawer,
      onScan: (code) => _onScan(context, code),
      onUnreadable: () => context.showSnackBar(
        'Not read as a scan. Scan again, or turn scanner mode off to type.',
        isTitleVisible: false,
        duration: const Duration(seconds: 2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(width: 8),
          _ScanButton(
            tooltip: state.isScannerOn
                ? 'Scanner mode is on: scan products to add them. '
                      'Typing is paused; click to turn it off.'
                : 'Scanner mode: add products with a barcode/QR scanner',
            icon: Icons.qr_code_scanner,
            isActive: state.isScannerOn,
            isBusy: state.isLookingUp,
            onPressed: scan.toggleScanner,
          ),
          const SizedBox(width: 8),
          _ScanButton(
            tooltip: 'Enter a product code',
            icon: Icons.keyboard_alt_outlined,
            onPressed: () => OrderProductCodeDialog.show(context, scan: scan),
          ),
        ],
      ),
    );
  }
}

/// Looks like the filter button; filled while [isActive].
class _ScanButton extends StatelessWidget {
  const _ScanButton({
    required this.tooltip,
    required this.icon,
    required this.onPressed,
    this.isActive = false,
    this.isBusy = false,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback onPressed;
  final bool isActive;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final color = isActive ? Colors.white : AppColors.purple;
    return Container(
      height: 48,
      width: 48,
      decoration: BoxDecoration(
        color: isActive ? AppColors.purple : Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isActive ? AppColors.purple : Colors.grey.shade300,
        ),
      ),
      // Mouse only, like the filter.
      child: ExcludeFocus(
        child: IconButton(
          onPressed: onPressed,
          tooltip: tooltip,
          color: color,
          icon: isBusy
              ? SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: color,
                  ),
                )
              : Icon(icon, size: 20),
        ),
      ),
    );
  }
}
