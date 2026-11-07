import 'package:freezed_annotation/freezed_annotation.dart';

part 'client_section_values.freezed.dart';

/// Snapshot of the client section. Strings are trimmed; empty phones are
/// `null`. Value equality drives the form's dirty check.
@freezed
abstract class ClientSectionValues with _$ClientSectionValues {
  const factory ClientSectionValues({
    /// Set while the fields still match a client picked from search.
    int? clientId,
    @Default('') String name,
    String? phone1E164,
    String? phone2E164,
    @Default('') String address,
  }) = _ClientSectionValues;
}
