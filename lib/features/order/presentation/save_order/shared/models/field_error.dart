import 'package:freezed_annotation/freezed_annotation.dart';

part 'field_error.freezed.dart';

/// Every form field a validation rule can point at. Add a value here when a
/// new field gets a rule — the UI uses it to highlight/focus that field.
enum OrderField {
  clientName,
  phone1,
  phone2,
  staff,
  products,
  discount,
  payment,
}

/// One validation failure, returned by a section's `validate()`. Sections
/// never show errors themselves; the form decides how to display them.
@freezed
abstract class FieldError with _$FieldError {
  const factory FieldError({
    required OrderField field,
    required String message,
  }) = _FieldError;
}
