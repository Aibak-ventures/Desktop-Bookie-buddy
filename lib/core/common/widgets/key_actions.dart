import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Runs a callback when its key is pressed while [child] has focus: Enter
/// (or numpad Enter), Escape and the four arrows. A key without a callback
/// passes on (e.g. to a text field, or to move focus), so a widget only
/// lists the keys it handles:
///
/// ```dart
/// KeyActions(
///   focusNode: days,
///   onUp: schedule.addExtraDay,
///   onDown: schedule.removeExtraDay,
///   onEnter: onDone,
///   child: …,
/// )
/// ```
///
/// With a [focusNode], that node is the focus stop. Without one, it only
/// listens to the keys of the focused widget below it (e.g. a search
/// field's text field) and is never a focus stop itself.
class KeyActions extends StatelessWidget {
  const KeyActions({
    required this.child,
    this.focusNode,
    this.autofocus = false,
    this.onEnter,
    this.onUp,
    this.onDown,
    this.onLeft,
    this.onRight,
    this.onEscape,
    super.key,
  });

  final Widget child;
  final FocusNode? focusNode;
  final bool autofocus;
  final VoidCallback? onEnter;
  final VoidCallback? onUp;
  final VoidCallback? onDown;
  final VoidCallback? onLeft;
  final VoidCallback? onRight;
  final VoidCallback? onEscape;

  VoidCallback? _actionFor(LogicalKeyboardKey key) => switch (key) {
    LogicalKeyboardKey.enter || LogicalKeyboardKey.numpadEnter => onEnter,
    LogicalKeyboardKey.arrowUp => onUp,
    LogicalKeyboardKey.arrowDown => onDown,
    LogicalKeyboardKey.arrowLeft => onLeft,
    LogicalKeyboardKey.arrowRight => onRight,
    LogicalKeyboardKey.escape => onEscape,
    _ => null,
  };

  @override
  Widget build(BuildContext context) => Focus(
    focusNode: focusNode,
    autofocus: autofocus,
    // Only without a node: a given node keeps its own settings.
    canRequestFocus: focusNode == null ? false : null,
    skipTraversal: focusNode == null ? true : null,
    onKeyEvent: (_, event) {
      final action = event is KeyDownEvent
          ? _actionFor(event.logicalKey)
          : null;
      if (action == null) return KeyEventResult.ignored;
      action();
      return KeyEventResult.handled;
    },
    child: child,
  );
}
