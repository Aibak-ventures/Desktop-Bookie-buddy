import 'package:material_ui/material_ui.dart';

/// A two-column layout used by both the add-booking and edit-booking screens.
///
/// The left panel expands to fill available space (flex [leftFlex]).
/// The right panel has a fixed width ([rightWidth]).
///
/// Keyboard: when it opens (on entering the screen, switching the order type
/// or starting over after a save), the form's first field is focused, so the
/// user can start typing (and Tab) without the mouse: the field a widget
/// named with [setFirstFieldOf], or else the left panel's top-left field.
/// It's always asked for, never left to `autofocus`, which Flutter skips
/// while anything else in the screen has focus. A widget in the left
/// panel can hand focus to the right panel's first field with
/// [focusDetailsOf] (e.g. Tab from the product filter).
class OrderTwoPanelLayout extends StatefulWidget {
  final Widget left;
  final Widget right;
  final int leftFlex;
  final double rightWidth;
  final double gap;

  const OrderTwoPanelLayout({
    super.key,
    required this.left,
    required this.right,
    this.leftFlex = 7,
    this.rightWidth = 340,
    this.gap = 16,
  });

  /// Focuses the first field of the right panel; `null` outside a layout.
  static VoidCallback? focusDetailsOf(BuildContext context) =>
      context.getInheritedWidgetOfExactType<_DetailsFocusScope>()?.focusDetails;

  /// Makes [node] the field focused when the layout opens (e.g. a dates
  /// card whose first field isn't its top-left focusable). Call it while
  /// building; does nothing outside a layout.
  static void setFirstFieldOf(BuildContext context, FocusNode node) => context
      .getInheritedWidgetOfExactType<_DetailsFocusScope>()
      ?.setFirstField(node);

  @override
  State<OrderTwoPanelLayout> createState() => _OrderTwoPanelLayoutState();
}

class _OrderTwoPanelLayoutState extends State<OrderTwoPanelLayout> {
  /// Not a focus stop; only the root of the right panel's focusable fields.
  final _details = FocusNode(
    debugLabel: 'order details panel',
    canRequestFocus: false,
    skipTraversal: true,
  );

  /// Likewise for the left panel.
  final _left = FocusNode(
    debugLabel: 'order left panel',
    canRequestFocus: false,
    skipTraversal: true,
  );

  /// Set with [OrderTwoPanelLayout.setFirstFieldOf].
  FocusNode? _firstField;

  @override
  void initState() {
    super.initState();
    // After the first frame: the fields are built (and [_firstField] set)
    // and laid out.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final first = _firstField;
      if (first != null && first.context != null) {
        first.requestFocus();
      } else {
        _focusFirstIn(_left);
      }
    });
  }

  @override
  void dispose() {
    _details.dispose();
    _left.dispose();
    super.dispose();
  }

  void _focusDetails() => _focusFirstIn(_details);

  /// Focuses the first field under [root] in reading order (as Tab would
  /// reach it): the top-most focusable, the left-most of a row. (Not the
  /// tree order: nodes are listed in the order they were attached.)
  void _focusFirstIn(FocusNode root) {
    FocusNode? first;
    for (final node in root.traversalDescendants) {
      if (first == null ||
          node.rect.top < first.rect.top - 1 ||
          ((node.rect.top - first.rect.top).abs() <= 1 &&
              node.rect.left < first.rect.left)) {
        first = node;
      }
    }
    first?.requestFocus();
  }

  @override
  Widget build(BuildContext context) => _DetailsFocusScope(
    focusDetails: _focusDetails,
    setFirstField: (node) => _firstField = node,
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Each panel is its own Tab group: Tab goes through one panel's
        // fields in order before the other's, instead of jumping between
        // the panels by screen position.
        Expanded(
          flex: widget.leftFlex,
          child: FocusTraversalGroup(
            child: Focus(focusNode: _left, child: widget.left),
          ),
        ),
        SizedBox(width: widget.gap),
        SizedBox(
          width: widget.rightWidth,
          child: FocusTraversalGroup(
            child: Focus(focusNode: _details, child: widget.right),
          ),
        ),
      ],
    ),
  );
}

class _DetailsFocusScope extends InheritedWidget {
  const _DetailsFocusScope({
    required this.focusDetails,
    required this.setFirstField,
    required super.child,
  });

  final VoidCallback focusDetails;
  final ValueSetter<FocusNode> setFirstField;

  @override
  bool updateShouldNotify(_DetailsFocusScope old) => false;
}
