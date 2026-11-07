import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/field_error.dart';

/// Contract every form section follows, so a form controller can be built
/// by composing sections:
///
/// - [values] — a freezed snapshot (value equality) of what the user
///   entered; the form combines these into its own values for the dirty
///   check and the request.
/// - [validate] — the section's own rules; cross-section rules live in the
///   form controller.
/// - [dispose] — releases the section's controllers.
///
/// Each section also has its own `prefill(...)` for edit, with whatever
/// input it needs.
abstract interface class FormSection<V> {
  V get values;

  List<FieldError> validate();

  void dispose();
}
