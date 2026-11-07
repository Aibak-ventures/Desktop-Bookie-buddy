import 'package:material_ui/material_ui.dart';

/// Gives a form controller a one-line `isDirty` check.
///
/// Ported from the mobile app (`core/ui/mixins/dirty_snapshot_mixin.dart`).
/// Will move to `bookie_buddy_shared` once the order refactor is verified.
///
/// Mix into an `XFormController` that exposes a freezed `values` snapshot
/// (`==`/`hashCode` derived, so the comparison below is structural):
///
/// ```dart
/// class SaveSalesFormController with DirtySnapshotMixin<SaveSalesFormValues> {
///   SaveSalesFormController({SaleDetailsEntity? existing}) {
///     if (existing != null) _prefill(existing);
///     captureInitialValues(); // after prefill, so isDirty starts false
///   }
///
///   @override
///   SaveSalesFormValues get values => SaveSalesFormValues(...);
/// }
/// ```
///
/// `V` must have value equality (a `@freezed` class gets this for free) —
/// without it every read counts as dirty, since default `==` is identity.
/// `values` must include everything the user can edit (products, charges,
/// documents, toggles…) or edits to the missing parts won't count as dirty.
mixin DirtySnapshotMixin<V> {
  /// The form's current, resolved values. Implement as a getter that reads
  /// live controllers/notifiers — called every time [isDirty] is checked.
  V get values;

  late V _initialValues;

  /// The baseline [values] were captured at. Useful for building an edit
  /// diff (`values.diffFrom(initialValues)`).
  V get initialValues => _initialValues;

  /// Snapshots [values] as the form's starting point. Call after the
  /// controller has finished prefilling from any existing record, and again
  /// after a reset — calling it before prefill (or not at all) makes
  /// [isDirty] compare against the wrong baseline.
  @protected
  void captureInitialValues() => _initialValues = values;

  /// Whether [values] has changed since [captureInitialValues] ran.
  bool get isDirty => values != _initialValues;
}
