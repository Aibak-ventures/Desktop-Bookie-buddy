import 'package:material_ui/material_ui.dart';

/// The right panel of an order form: the fields scroll, the [footer]
/// (usually the summary) stays at the bottom.
///
/// The padding is on the panel, not the scroll view, so scrolled content is
/// clipped inside it instead of running to the panel's edge.
class OrderDetailsSidePanel extends StatelessWidget {
  const new({required this.children, this.footer, super.key});

  final List<Widget> children;
  final Widget? footer;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: children,
            ),
          ),
        ),
        ?footer,
      ],
    ),
  );
}
