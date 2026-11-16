import 'package:material_ui/material_ui.dart';

/// The focus nodes of a form's fields, in the order Enter moves through
/// them. List the fields once, as an enum in that order:
///
/// ```dart
/// enum _Field { staff, phone, place, confirm }
/// final _focus = FocusChain(_Field.values);
///
/// OrderTextField(focusNode: _focus[.place], nextFocusNode: _focus.next(.place))
/// …
/// _focus.dispose();
/// ```
///
/// Each node's debug label is its field's name. A jump that depends on the
/// form (e.g. skip a hidden field) passes the node it wants instead of
/// [next].
class FocusChain<K extends Enum> {
  FocusChain(List<K> order)
    : _order = List.unmodifiable(order),
      _nodes = {
        for (final field in order) field: FocusNode(debugLabel: field.name),
      };

  final List<K> _order;
  final Map<K, FocusNode> _nodes;

  FocusNode operator [](K field) => _nodes[field]!;

  /// The node of the field after [field]; `null` after the last one.
  FocusNode? next(K field) {
    final index = _order.indexOf(field) + 1;
    return index < _order.length ? _nodes[_order[index]] : null;
  }

  void dispose() {
    for (final node in _nodes.values) {
      node.dispose();
    }
  }
}
