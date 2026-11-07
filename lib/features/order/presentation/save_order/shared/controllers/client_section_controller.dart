import 'package:bookie_buddy_shared/core/features/client/domain/entities/client_entity/client_entity.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/form_section.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/client_section_values.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/field_error.dart';
import 'package:bookie_buddy_web/utils/phone_number_utils.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phone_form_field/phone_form_field.dart';

/// Client name, phones and address.
///
/// Phones are held as real [PhoneNumber]s (via [PhoneController]), so the
/// E.164 value and validity come straight from the input — no digits-only
/// text field or global E.164 cache.
///
/// Picking a client from search ([selectClient]) links the order to that
/// client; editing the name or a phone afterwards unlinks it again (the
/// order then creates/updates the client from the typed values), and
/// [onClientUnlinked] fires so the search UI can clear its selection.
class ClientSectionController implements FormSection<ClientSectionValues> {
  ClientSectionController({
    this.nameRequired = true,
    this.phone1Required = true,
    this.onClientUnlinked,
  }) {
    name.addListener(_unlinkIfEdited);
    phone1.addListener(_unlinkIfEdited);
    phone2.addListener(_unlinkIfEdited);
  }

  /// Sales only need a phone, and that is optional.
  final bool nameRequired;
  final bool phone1Required;
  final VoidCallback? onClientUnlinked;

  final name = TextEditingController();
  final address = TextEditingController();
  final phone1 = PhoneController(initialValue: _emptyPhone);
  final phone2 = PhoneController(initialValue: _emptyPhone);

  static const _emptyPhone = PhoneNumber(isoCode: kDefaultPhoneIsoCode, nsn: '');

  ClientEntity? _linkedClient;
  int? get linkedClientId => _linkedClient?.id;

  @override
  ClientSectionValues get values => ClientSectionValues(
    clientId: _linkedClient?.id,
    name: name.text.trim(),
    phone1E164: _e164(phone1.value),
    phone2E164: _e164(phone2.value),
    address: address.text.trim(),
  );

  /// Fills the fields from a client picked in search and links to it.
  void selectClient(ClientEntity client) {
    _fill(
      name: client.name,
      phone1E164: client.phone1,
      phone2E164: client.phone2,
    );
    _linkedClient = client;
  }

  /// Fills the fields for edit. With [clientId], the order stays linked to
  /// that client until the name/phones are changed.
  void prefill({
    int? clientId,
    String? name,
    String? phone1E164,
    String? phone2E164,
    String? address,
  }) {
    _fill(
      name: name,
      phone1E164: phone1E164,
      phone2E164: phone2E164,
      address: address,
    );
    _linkedClient = clientId == null
        ? null
        : ClientEntity(
            id: clientId,
            name: this.name.text,
            phone1: phone1E164 ?? '',
            phone2: phone2E164,
          );
  }

  void clear() => prefill();

  @override
  List<FieldError> validate() {
    final p1 = phone1.value;
    final p2 = phone2.value;
    return [
      if (nameRequired && name.text.trim().isEmpty)
        const FieldError(
          field: OrderField.clientName,
          message: 'Client name is required',
        ),
      if (p1.nsn.isEmpty && phone1Required)
        const FieldError(
          field: OrderField.phone1,
          message: 'Phone number is required',
        )
      else if (p1.nsn.isNotEmpty && !p1.isValid())
        const FieldError(
          field: OrderField.phone1,
          message: 'Please enter a valid phone number',
        ),
      if (p2.nsn.isNotEmpty && !p2.isValid())
        const FieldError(
          field: OrderField.phone2,
          message: 'Please enter a valid phone 2 number',
        ),
    ];
  }

  @override
  void dispose() {
    name.dispose();
    address.dispose();
    phone1.dispose();
    phone2.dispose();
  }

  bool _filling = false;

  void _fill({
    String? name,
    String? phone1E164,
    String? phone2E164,
    String? address,
  }) {
    _filling = true;
    this.name.text = name ?? '';
    phone1.value = _parse(phone1E164);
    phone2.value = _parse(phone2E164);
    if (address != null) this.address.text = address;
    _filling = false;
  }

  void _unlinkIfEdited() {
    final linked = _linkedClient;
    if (_filling || linked == null) return;
    final edited =
        name.text.trim() != linked.name.trim() ||
        _e164(phone1.value) != _nullIfEmpty(linked.phone1) ||
        _e164(phone2.value) != _nullIfEmpty(linked.phone2);
    if (!edited) return;
    _linkedClient = null;
    onClientUnlinked?.call();
  }

  static PhoneNumber _parse(String? e164) =>
      phoneNumberFromData(e164: e164) ?? _emptyPhone;

  static String? _e164(PhoneNumber phone) => phoneNumberToE164(phone);

  static String? _nullIfEmpty(String? s) =>
      s == null || s.trim().isEmpty ? null : s.trim();
}
