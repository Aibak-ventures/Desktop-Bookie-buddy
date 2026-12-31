import 'package:bookie_buddy_shared/core/features/client/domain/entities/client_entity/client_entity.dart';
import 'package:bookie_buddy_shared/core/features/client/domain/entities/client_request_entity/client_request_entity.dart';
import 'package:bookie_buddy_web/core/constants/app_constants.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_client_gst_number_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_form_section.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:bookie_buddy_web/utils/app_input_validators.dart';
import 'package:bookie_buddy_web/utils/extensions/string_extensions.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phone_form_field/phone_form_field.dart';

/// Client name and phones (+ the order's address field next to them).
///
/// [values] is the shared [ClientRequestEntity] (phones in E.164). The
/// address is not part of the client — both the booking and sales APIs take
/// it as an order field (`client_address`) — so it is read separately via
/// [addressValue].
///
/// Phones are held as real [PhoneNumber]s via [PhoneController] — bind them
/// to `CustomPhoneNumberField(controller: ...)` — so any country works and
/// E.164 comes straight from the input.
///
/// Picking a client from search ([selectClient]) links the order to that
/// client; editing the name, a phone or the GSTIN afterwards unlinks it
/// again (the order then creates/updates the client from the typed values),
/// and [onClientUnlinked] fires so the search UI can clear its selection.
class OrderClientSectionController
    implements OrderFormSection<ClientRequestEntity> {
  OrderClientSectionController({
    this.nameRequired = true,
    this.phone1Required = true,
    bool hasGstNumber = false,
    this.onClientUnlinked,
  }) {
    gstNumber = hasGstNumber
        ? OrderClientGstNumberController(phoneController: phone1)
        : null;
    name.addListener(_unlinkIfEdited);
    phone1.addListener(_unlinkIfEdited);
    phone2.addListener(_unlinkIfEdited);
    gstNumber?.addListener(_unlinkIfEdited);
  }

  /// Sales only need a phone, and that is optional.
  final bool nameRequired;
  final bool phone1Required;
  final VoidCallback? onClientUnlinked;

  final name = TextEditingController();
  final address = TextEditingController();
  final phone1 = PhoneController(initialValue: _emptyPhone);
  final phone2 = PhoneController(initialValue: _emptyPhone);

  /// `null` for orders whose API doesn't save the client's GSTIN.
  late final OrderClientGstNumberController? gstNumber;

  static final _emptyPhone = PhoneNumber.parse(
    AppConstants.defaultCountryDialCode,
  );

  ClientEntity? _linkedClient;
  int? get linkedClientId => _linkedClient?.id;

  @override
  ClientRequestEntity get values => ClientRequestEntity(
    id: _linkedClient?.id,
    name: name.text.trimmedOrNull,
    phone1: _e164(phone1.value),
    phone2: _e164(phone2.value),
    gstNumber: gstNumber?.gstNumberIfChanged,
  );

  String get addressValue => address.text.trim();

  /// [values] as sent to the API: with the GSTIN whenever it is shown, not
  /// only when it changed.
  ClientRequestEntity get request =>
      values.copyWith(gstNumber: gstNumber?.gstNumberToSend);

  /// The client to create with a new order: [request] when no saved client
  /// is linked ([linkedClientId] is sent instead), else `null`.
  ClientRequestEntity? get newClient => _linkedClient == null ? request : null;

  /// Fills the fields from a client picked in search and links to it.
  void selectClient(ClientEntity client) => _fill(
    name: client.name,
    phone1E164: client.phone1,
    phone2E164: client.phone2,
    gstNumber: client.gstNumber,
    linkTo: client.id,
  );

  /// Fills the fields for edit. With [clientId], the order stays linked to
  /// that client until the name/phones are changed.
  void prefill({
    int? clientId,
    String? name,
    String? phone1E164,
    String? phone2E164,
    String? gstNumber,
    String? address,
  }) => _fill(
    name: name,
    phone1E164: phone1E164,
    phone2E164: phone2E164,
    gstNumber: gstNumber,
    address: address,
    linkTo: clientId,
  );

  void clear() => prefill(address: '');

  @override
  List<OrderFieldError> validate() {
    final nameError = AppInputValidators.basicText(
      name.text,
      fieldName: 'Client name',
      isRequired: nameRequired,
    );
    final phone1Error = _phoneError(phone1.value, isRequired: phone1Required);
    final phone2Error = _phoneError(phone2.value, isRequired: false);
    final gstNumberError = gstNumber != null && gstNumber!.isEnabled
        ? AppInputValidators.basicText(
            gstNumber!.text,
            fieldName: 'GSTIN',
            isRequired: false,
          )
        : null;
    return [
      if (nameError != null)
        OrderFieldError(field: OrderField.clientName, message: nameError),
      if (phone1Error != null)
        OrderFieldError(field: OrderField.phone1, message: phone1Error),
      if (phone2Error != null)
        OrderFieldError(field: OrderField.phone2, message: phone2Error),
      if (gstNumberError != null)
        OrderFieldError(field: OrderField.gstNumber, message: gstNumberError),
    ];
  }

  /// Same rule `CustomPhoneNumberField` shows inline
  /// (`PhoneValidator.validMobile`), via the library's own [PhoneNumber.isValid].
  static String? _phoneError(PhoneNumber phone, {required bool isRequired}) {
    if (phone.nsn.isEmpty)
      return isRequired ? 'Phone number is required' : null;
    return phone.isValid(type: PhoneNumberType.mobile)
        ? null
        : 'Enter a valid phone number';
  }

  @override
  void dispose() {
    name.dispose();
    address.dispose();
    gstNumber?.dispose();
    phone1.dispose();
    phone2.dispose();
  }

  /// Writes the fields, then links the order to client [linkTo] (if any).
  ///
  /// Unlinks first, so [_unlinkIfEdited] — triggered by these writes — has
  /// nothing to compare against and ignores them. The link is a snapshot of
  /// the fields as parsed, so the edit check compares like with like.
  void _fill({
    String? name,
    String? phone1E164,
    String? phone2E164,
    String? gstNumber,
    String? address,
    int? linkTo,
  }) {
    _linkedClient = null;
    this.name.text = name ?? '';
    phone1.value = _parse(phone1E164);
    phone2.value = _parse(phone2E164);
    this.gstNumber?.load(gstNumber);
    if (address != null) this.address.text = address;
    if (linkTo != null) {
      _linkedClient = ClientEntity(
        id: linkTo,
        name: this.name.text,
        phone1: _e164(phone1.value) ?? '',
        phone2: _e164(phone2.value),
      );
    }
  }

  void _unlinkIfEdited() {
    final linked = _linkedClient;
    if (linked == null) return;
    final edited =
        name.text.trim() != linked.name.trim() ||
        _e164(phone1.value) != linked.phone1.trimmedOrNull ||
        _e164(phone2.value) != linked.phone2.trimmedOrNull ||
        (gstNumber?.isChanged ?? false);
    if (!edited) return;
    _linkedClient = null;
    onClientUnlinked?.call();
  }

  /// E.164 of [phone], or `null` when no number was typed.
  static String? _e164(PhoneNumber phone) =>
      phone.nsn.isEmpty ? null : phone.international;

  /// An unreadable or missing number becomes an empty field.
  static PhoneNumber _parse(String? e164) =>
      (e164.isNullOrEmpty ? null : e164!.tryParsePhoneNumber()) ?? _emptyPhone;
}
