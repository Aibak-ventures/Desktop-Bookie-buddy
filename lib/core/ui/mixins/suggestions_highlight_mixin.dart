import 'package:bookie_buddy_web/core/common/widgets/key_actions.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:material_ui/material_ui.dart';

/// Keyboard highlight for a search field built on `TypeAheadField<T>`:
/// ↓ opens the list or moves the highlight down, ↑ moves it up, Escape
/// closes the list, and Enter picks the highlighted item
/// ([onHighlightedSelected]); without a highlight, Enter passes on to the
/// text field. The highlight clears whenever the list closes.
///
/// The field passes [suggestionsController] to its `TypeAheadField`, keeps
/// the shown items in [currentSuggestions], styles the item at
/// [highlightedIndex], and wraps its text field in the builder with
/// [withHighlightKeys].
///
/// Why the keys are handled here, inside the builder: the TypeAheadField's
/// own highlight keeps re-centring the item with `Scrollable.ensureVisible`,
/// which also scrolls every scroll view around the field (the box is an
/// `OverlayPortal` under it) and so resizes the box, again and again — the
/// screen jerks until the highlight is cleared. Inside the builder these
/// keys arrive before the TypeAheadField's shortcuts, so they never reach
/// it.
mixin SuggestionsHighlightMixin<T, W extends StatefulWidget> on State<W> {
  late final suggestionsController = SuggestionsController<T>()
    ..addListener(_onBoxChanged);

  /// The items the list shows, as returned by the suggestions callback.
  List<T> currentSuggestions = [];

  /// The highlighted item's index in [currentSuggestions]; -1 for none.
  int highlightedIndex = -1;

  /// Picks [item] (Enter on the highlighted item).
  void onHighlightedSelected(T item);

  /// [child] (the field's text field) with the highlight keys.
  Widget withHighlightKeys(Widget child) => KeyActions(
    onDown: _highlightNext,
    onUp: _highlightPrevious,
    onEscape: suggestionsController.close,
    onEnter: _hasHighlight
        ? () => onHighlightedSelected(currentSuggestions[highlightedIndex])
        : null,
    child: child,
  );

  bool get _hasHighlight =>
      suggestionsController.isOpen &&
      highlightedIndex >= 0 &&
      highlightedIndex < currentSuggestions.length;

  void _highlightNext() {
    if (!suggestionsController.isOpen) return suggestionsController.open();
    if (highlightedIndex < currentSuggestions.length - 1) {
      setState(() => highlightedIndex++);
    }
  }

  void _highlightPrevious() {
    if (suggestionsController.isOpen && highlightedIndex > 0) {
      setState(() => highlightedIndex--);
    }
  }

  void _onBoxChanged() {
    if (!suggestionsController.isOpen && highlightedIndex != -1) {
      setState(() => highlightedIndex = -1);
    }
  }

  @override
  void dispose() {
    suggestionsController.dispose();
    super.dispose();
  }
}
