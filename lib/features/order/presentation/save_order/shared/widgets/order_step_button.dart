import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// The small purple − / + of the order forms (a quantity, the rental days),
/// greyed out and disabled without [onTap].
///
/// It is never a focus stop itself: keyboard focus belongs to whatever
/// wraps it (a row control in the products table, the days field), so Tab
/// doesn't stop on it twice.
class OrderStepButton extends StatelessWidget {
  const OrderStepButton({required this.icon, required this.onTap, super.key});

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    return InkWell(
      onTap: onTap,
      canRequestFocus: false,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        width: 20,
        height: 20,
        decoration: BoxDecoration(
          color: enabled ? const Color(0xFFF3F0FF) : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(
          icon,
          size: 12,
          color: enabled ? AppColors.purple : Colors.grey.shade500,
        ),
      ),
    );
  }
}
