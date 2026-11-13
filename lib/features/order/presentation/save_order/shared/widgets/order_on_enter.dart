import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Runs [onEnter] when Enter (or numpad Enter) is pressed while [child] has
/// focus; other keys pass on. With no [onEnter], Enter passes on too.
class OrderOnEnter extends StatelessWidget {
  const OrderOnEnter({
    required this.focusNode,
    required this.onEnter,
    required this.child,
    this.autofocus = false,
    super.key,
  });

  final FocusNode? focusNode;
  final VoidCallback? onEnter;
  final Widget child;
  final bool autofocus;

  @override
  Widget build(BuildContext context) => Focus(
    focusNode: focusNode,
    autofocus: autofocus,
    onKeyEvent: (_, event) {
      final isEnter =
          event.logicalKey == LogicalKeyboardKey.enter ||
          event.logicalKey == LogicalKeyboardKey.numpadEnter;
      if (event is! KeyDownEvent || !isEnter || onEnter == null) {
        return KeyEventResult.ignored;
      }
      onEnter!();
      return KeyEventResult.handled;
    },
    child: child,
  );
}
