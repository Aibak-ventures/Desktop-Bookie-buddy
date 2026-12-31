import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_field_error.freezed.dart';

/// Every form field a validation rule can point at. Add a value here when a
/// new field gets a rule — the UI uses it to highlight/focus that field.
enum OrderField {
  clientName,
  phone1,
  phone2,
  gstNumber,
  staff,
  products,
  discount,
  payment,
  pickupDate,
  security,
}

/// One validation failure, returned by a section's `validate()`. Sections
/// never show errors themselves; the form decides how to display them.
@freezed
abstract class OrderFieldError with _$OrderFieldError {
  const factory OrderFieldError({
    required OrderField field,
    required String message,
  }) = _FieldError;
}

extension OrderFieldErrorsX on List<OrderFieldError> {
  /// The message of the first error on [field], if any.
  String? messageFor(OrderField field) =>
      where((e) => e.field == field).firstOrNull?.message;
}
