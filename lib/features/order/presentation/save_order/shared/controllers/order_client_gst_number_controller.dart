import 'package:bookie_buddy_web/utils/extensions/string_extensions.dart';
import 'package:material_ui/material_ui.dart';

class OrderClientGstNumberController extends TextEditingController {
  final ValueNotifier<bool> isEnabledNotifier = ValueNotifier(false);
  String _savedGstNumber = '';

  bool get isEnabled => isEnabledNotifier.value;

  String get gstNumber => text.trimmedUpperCase;

  bool get isChanged => gstNumber != _savedGstNumber;

  String? get gstNumberIfChanged => isChanged ? gstNumber : null;

  /// What the order sends. The backend finds the client by name and phone and
  /// makes a new one when neither matches, so a shown GSTIN is always sent.
  /// `''` clears a saved one; `null` (hidden, or never had one) leaves the
  /// client's GSTIN as it is.
  String? get gstNumberToSend =>
      isEnabled && (gstNumber.isNotEmpty || isChanged) ? gstNumber : null;

  void load(String? gstNumber) {
    _savedGstNumber = gstNumber.trimmedUpperCase;
    isEnabledNotifier.value = _savedGstNumber.isNotEmpty;
    text = _savedGstNumber;
  }

  /// Turning it off restores the saved value, so the order leaves the
  /// client's GSTIN untouched.
  void setEnabled(bool enabled) {
    isEnabledNotifier.value = enabled;
    if (!enabled) {
      text = _savedGstNumber;
    }
  }

  @override
  void dispose() {
    isEnabledNotifier.dispose();
    super.dispose();
  }
}
