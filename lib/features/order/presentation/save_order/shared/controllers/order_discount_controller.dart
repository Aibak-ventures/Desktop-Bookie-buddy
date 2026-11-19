import 'package:bookie_buddy_shared/core/utils/extensions/string_extensions.dart';
import 'package:material_ui/material_ui.dart';

/// The discount input of an order form: what's typed, either an amount
/// (whole ₹) or a percentage (up to 2 decimals) of [base].
class OrderDiscountController extends TextEditingController {
  OrderDiscountController({required int Function() base}) : _base = base;

  final int Function() _base;

  /// What a percentage is taken from (e.g. products + charges).
  int get base => _base();

  bool _isPercentage = false;
  bool get isPercentage => _isPercentage;

  /// The discount as an amount (a percentage resolved against [base]).
  int get amount {
    if (!_isPercentage) return text.toIntOrDefault();
    return (base * text.toDoubleOrDefault() / 100).round();
  }

  /// Switches between an amount and a percentage, converting what was
  /// typed so the discount stays about the same.
  void setPercentage(bool percentage) {
    if (percentage == _isPercentage) return;
    final input = text.toDoubleOrDefault();
    final total = base;
    _isPercentage = percentage;
    if (input > 0 && total > 0) {
      // Setting the text notifies.
      text = percentage
          ? percentText((input / total * 100).clamp(0, 100).toDouble())
          : '${(total * input / 100).round()}';
    } else {
      notifyListeners();
    }
  }

  /// Shows a saved amount (the API stores amounts only).
  void prefillAmount(int amount) {
    _isPercentage = false;
    text = amount > 0 ? '$amount' : '';
  }

  /// [percent] to at most 2 decimals, without trailing zeros: 12.5, 10.
  static String percentText(double percent) =>
      percent.toStringAsFixed(2).replaceFirst(RegExp(r'\.?0+$'), '');
}
