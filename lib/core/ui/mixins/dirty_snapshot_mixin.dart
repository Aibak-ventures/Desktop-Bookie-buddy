import 'package:material_ui/material_ui.dart';

/// Gives a form controller a one-line `isDirty` check.
///
/// Ported from the mobile app (`core/ui/mixins/dirty_snapshot_mixin.dart`).
/// Will move to `bookie_buddy_shared` once the order refactor is verified.
///
/// Mix into a form controller whose `values` is a freezed entity describing
/// the whole form (`==`/`hashCode` derived, so the comparison below is
/// structural):
///
/// ```dart
/// class SaveSalesFormController extends ChangeNotifier
///     with DirtySnapshotMixin<SalesRequestEntity> {
///   SaveSalesFormController.edit(SaleDetailsEntity sale) {
///     _prefill(sale);
///     captureInitialValues(); // after prefill, so isDirty starts false
///   }
///
///   @override
///   SalesRequestEntity get values => SalesRequestEntity(...);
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

  /// The baseline [values] were captured at. For an edit request that sends
  /// only what changed, see [changedOrNull].
  V get initialValues => _initialValues;

  /// Snapshots [values] as the form's starting point. Call after the
  /// controller has finished prefilling from any existing record, and again
  /// after a reset — calling it before prefill (or not at all) makes
  /// [isDirty] compare against the wrong baseline.
  @protected
  void captureInitialValues() => _initialValues = values;

  /// Changes the baseline by [update] — for a starting value that arrives
  /// after the snapshot (e.g. a default loaded later), so it doesn't count
  /// as an edit while the user's own changes still do.
  @protected
  void updateInitialValues(V Function(V initial) update) =>
      _initialValues = update(_initialValues);

  /// Whether [values] has changed since [captureInitialValues] ran.
  bool get isDirty => values != _initialValues;

  /// The [field] of [values] when it differs from the same field of
  /// [initialValues], else `null` — for building an edit request that sends
  /// only what changed. `R` needs value equality (a plain `List` field would
  /// always count as changed):
  ///
  /// ```dart
  /// SalesRequestEntity(
  ///   saleDate: changedOrNull((v) => v.saleDate),
  ///   description: changedOrNull((v) => v.description),
  /// );
  /// ```
  @protected
  R? changedOrNull<R extends Object>(R? Function(V values) field) {
    final current = field(values);
    return current == field(_initialValues) ? null : current;
  }
}
