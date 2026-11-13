import 'package:bookie_buddy_web/core/constants/enums/app_premium_features_enum.dart';
import 'package:bookie_buddy_web/features/auth/presentation/bloc/user_cubit/user_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// The small widgets shared by the order forms.
abstract final class OrderFormWidgets {
  /// A small vertical gap.
  static const smallGap = SizedBox(height: 8);

  /// A standard vertical gap.
  static const standardGap = SizedBox(height: 12);

  // A larger vertical gap.
  static const largeGap = SizedBox(height: 20);

  /// A section title above a group of fields; [optional] adds a grey
  /// "(optional)" after it.
  static Widget label(String text, {bool optional = false}) =>
      _Label(text, optional: optional);

  /// A checkbox with a label and an optional hint below it.
  static Widget checkRow({
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
    String? hint,
  }) => _CheckRow(label: label, value: value, onChanged: onChanged, hint: hint);

  /// "Send invoice to WhatsApp", after a [standardGap] — only for shops with
  /// the WhatsApp feature; nothing (not even the gap) otherwise.
  static Widget sendInvoiceOption({
    required bool value,
    required ValueChanged<bool> onChanged,
  }) => _SendInvoiceOption(value: value, onChanged: onChanged);
}

class _SendInvoiceOption extends StatelessWidget {
  const _SendInvoiceOption({required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    //TODO: use a feature gate to handle the feature related hiding and showing for this whatsapp message feature
    final canSendWhatsApp = context.read<UserCubit>().hasFeature(
      AppPremiumFeatures.whatsappMessage,
    );
    if (!canSendWhatsApp) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        OrderFormWidgets.standardGap,
        OrderFormWidgets.checkRow(
          label: 'Send invoice to WhatsApp',
          value: value,
          onChanged: onChanged,
        ),
      ],
    );
  }
}

class _Label extends StatelessWidget {
  const _Label(this.text, {required this.optional});

  final String text;
  final bool optional;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 7),
    child: Row(
      spacing: 4,
      children: [
        Text(
          text,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        if (optional)
          Text(
            '(optional)',
            style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
          ),
      ],
    ),
  );
}

class _CheckRow extends StatelessWidget {
  const _CheckRow({
    required this.label,
    required this.value,
    required this.onChanged,
    this.hint,
  });

  final String label;
  final String? hint;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Checkbox(
        value: value,
        onChanged: (v) => onChanged(v ?? false),
        activeColor: Colors.black87,
      ),
      Expanded(
        child: Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(fontSize: 13)),
              if (hint != null)
                Text(
                  hint!,
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                ),
            ],
          ),
        ),
      ),
    ],
  );
}
