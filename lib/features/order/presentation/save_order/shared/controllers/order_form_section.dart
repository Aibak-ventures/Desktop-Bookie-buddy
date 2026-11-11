import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';

/// Contract every form section follows, so a form controller can be built
/// by composing sections:
///
/// - [values] — what the user entered (an entity, a list of entities, an
///   id…). The form puts these into its own freezed values, which compare
///   them by content for the dirty check and build the request.
/// - [validate] — the section's own rules; cross-section rules live in the
///   form controller.
/// - [dispose] — releases the section's controllers.
///
/// Each section also has its own `prefill(...)` for edit, with whatever
/// input it needs.
abstract interface class OrderFormSection<V> {
  V get values;

  List<OrderFieldError> validate();

  void dispose();
}
