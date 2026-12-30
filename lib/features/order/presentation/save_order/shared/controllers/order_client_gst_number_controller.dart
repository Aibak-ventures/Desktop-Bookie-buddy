import 'package:bookie_buddy_web/utils/extensions/string_extensions.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phone_form_field/phone_form_field.dart';

/// The saved GSTIN belongs to the loaded client only while [_phoneController]
/// still holds that client's number. A client loaded without a valid number
/// keeps it.
class OrderClientGstNumberController extends TextEditingController {
  OrderClientGstNumberController({required PhoneController phoneController})
    : _phoneController = phoneController {
    _phoneController.addListener(_syncWithPhone);
  }

  final PhoneController _phoneController;
  final ValueNotifier<bool> isEnabledNotifier = ValueNotifier(false);
  final ValueNotifier<bool> hasSavedGstNumberNotifier = ValueNotifier(false);

  String? _clientPhone;
  String _clientGstNumber = '';
  String _savedGstNumber = '';

  bool get isEnabled => isEnabledNotifier.value;

  String get gstNumber => text.trimmedUpperCase;

  bool get isChanged => gstNumber != _savedGstNumber;

  String? get gstNumberIfChanged => isChanged ? gstNumber : null;

  /// `''` clears the client's GSTIN; `null` leaves it unchanged.
  String? get gstNumberToSend =>
      isEnabled && (gstNumber.isNotEmpty || isChanged) ? gstNumber : null;

  /// Call after the phone controller holds the client's number.
  void load(String? gstNumber) {
    final phone = _phoneController.value;
    _clientPhone = phone.isValid() ? phone.international : null;
    _clientGstNumber = gstNumber.trimmedUpperCase;
    _applySaved(_clientGstNumber, keepText: false);
  }

  /// A saved GSTIN is always shown, so it can't be turned off.
  void setEnabled(bool enabled) {
    if (!enabled && _savedGstNumber.isNotEmpty) return;
    isEnabledNotifier.value = enabled;
    if (!enabled) clear();
  }

  void _syncWithPhone() {
    // A GSTIN the user cleared stays cleared until another client is loaded.
    final isCleared = _savedGstNumber.isNotEmpty && gstNumber.isEmpty;
    if (isCleared) return;

    final isLoadedClient =
        _clientPhone == null ||
        _phoneController.value.international == _clientPhone;
    final saved = isLoadedClient ? _clientGstNumber : '';
    if (saved == _savedGstNumber) return;

    // Keep a GSTIN the user typed; drop only the prefilled one.
    _applySaved(saved, keepText: isChanged);
  }

  void _applySaved(String saved, {required bool keepText}) {
    _savedGstNumber = saved;
    if (!keepText) text = saved;
    hasSavedGstNumberNotifier.value = saved.isNotEmpty;
    isEnabledNotifier.value = gstNumber.isNotEmpty;
  }

  @override
  void dispose() {
    _phoneController.removeListener(_syncWithPhone);
    isEnabledNotifier.dispose();
    hasSavedGstNumberNotifier.dispose();
    super.dispose();
  }
}
