import 'package:material_ui/material_ui.dart';

/// The white strip at the top of the order screens. [OrderTypeTabs] (create)
/// and [OrderEditAppBar] (edit) put their content in it, so both screens
/// share one header look.
class OrderTopBar extends StatelessWidget {
  const OrderTopBar({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    height: 56,
    padding: const EdgeInsets.symmetric(horizontal: 16),
    alignment: Alignment.centerLeft,
    decoration: BoxDecoration(
      color: Colors.white,
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.05),
          blurRadius: 4,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: child,
  );
}
