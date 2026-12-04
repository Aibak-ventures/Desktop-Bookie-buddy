import 'package:bookie_buddy_web/core/common/widgets/dialogs/show_discard_dialog.dart';
import 'package:bookie_buddy_web/utils/extensions/context_extensions.dart';
import 'package:material_ui/material_ui.dart';

/// Wraps a form screen with the "discard unsaved changes?" guard.
///
/// Ported from the mobile app (`core/ui/mixins/discard_on_pop_mixin.dart`)
/// and adapted for desktop, where a form is not always a pushed route:
/// - the "New Order" form lives inside the app shell as a tab, and leaves
///   through an `onClose` callback instead of `Navigator.pop`
///   → override [closeScreen];
/// - the shell (and in-form tab switches) ask before leaving without popping
///   anything → call [confirmLeave].
///
/// Will move to `bookie_buddy_shared` once the order refactor is verified.
///
/// ```dart
/// class _SaveOrderScreenState extends State<SaveOrderScreen>
///     with DiscardOnPopMixin {
///   @override
///   bool get isDirty => _activeForm.isDirty;
///
///   @override
///   void closeScreen([dynamic result]) =>
///       widget.onClose != null ? widget.onClose!() : super.closeScreen(result);
///
///   @override
///   Widget build(BuildContext context) => guardDiscard(child: ...);
/// }
/// ```
///
/// Only one [PopScope] should sit at the root of a screen. Extra behaviour
/// belongs in the hooks below: [isDirty] for the check, [isBusy] to block
/// leaving while a save is in flight, [onDiscard] for cleanup after the user
/// confirms, [closeScreen] for how the screen leaves.
///
/// A manual "Cancel"/"✕" button must call [requestPop], never
/// `Navigator.pop` / `onClose` directly — those bypass this guard. A pop
/// after a successful save is the exception: call [closeScreen] directly,
/// since the form is legitimately "dirty" with what was just saved.
mixin DiscardOnPopMixin<T extends StatefulWidget> on State<T> {
  /// Whether the form currently differs from its initial state.
  bool get isDirty;

  /// Extra work to run after the user confirms discarding, before leaving.
  Future<void> onDiscard() async {}

  /// Whether leaving should be blocked outright right now — e.g. while a
  /// save request is in flight (the request would finish with no listener
  /// left, so the user could believe they discarded an update that went
  /// through).
  bool get isBusy => false;

  /// Message shown when leaving is blocked by [isBusy].
  String get busyPopMessage => 'Please wait for this to finish.';

  /// Runs when leaving is blocked by [isBusy].
  void onPopBlockedWhileBusy() {
    if (!mounted) return;
    context.showSnackBar(busyPopMessage, isError: true);
  }

  /// How this screen leaves. Defaults to `Navigator.pop`; override for
  /// screens hosted by a callback (e.g. the shell's `onClose`).
  void closeScreen([dynamic result]) => Navigator.pop(context, result);

  /// Guards against a second attempt (e.g. a fast double back-press)
  /// stacking a second discard dialog on top of the first.
  bool _isHandlingPop = false;

  Widget guardDiscard({required Widget child}) => PopScope(
    canPop: false,
    onPopInvokedWithResult: handlePopAttempt,
    child: child,
  );

  /// Asks the user (if needed) whether it's OK to throw away the current
  /// changes, without leaving. Returns `true` when it's safe to proceed.
  ///
  /// Use for anything that leaves or resets the form without a pop: the
  /// shell switching away from the tab, or switching order type on create.
  Future<bool> confirmLeave() async {
    if (_isHandlingPop) return false;
    if (isBusy) {
      onPopBlockedWhileBusy();
      return false;
    }
    if (!isDirty) return true;

    _isHandlingPop = true;
    try {
      final discard = await showDiscardDialog(context) ?? false;
      if (discard) await onDiscard();
      return discard;
    } finally {
      _isHandlingPop = false;
    }
  }

  /// What a manual "Cancel"/"✕" button should call to leave the screen —
  /// same flow as the system back gesture.
  Future<void> requestPop({dynamic result}) => handlePopAttempt(false, result);

  /// The full pop-attempt flow. Override to customize, calling
  /// `super.handlePopAttempt(didPop, result)` to keep the default.
  Future<void> handlePopAttempt(bool didPop, dynamic result) async {
    if (didPop) return;
    if (await confirmLeave() && mounted) closeScreen(result);
  }
}
