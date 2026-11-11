import 'package:material_ui/material_ui.dart';

/// The small widgets shared by the order forms.
abstract final class OrderFormWidgets {
  /// A small vertical gap.
  static const smallGap = SizedBox(height: 8);

  /// A standard vertical gap.
  static const standardGap = SizedBox(height: 12);

  // A larger vertical gap.
  static const largeGap = SizedBox(height: 20);

  /// A section title above a group of fields.
  static Widget label(String text) => _Label(text);

  /// A checkbox with a label and an optional hint below it.
  static Widget checkRow({
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
    String? hint,
  }) => _CheckRow(label: label, value: value, onChanged: onChanged, hint: hint);
}

class _Label extends StatelessWidget {
  const _Label(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 7),
    child: Text(
      text,
      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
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
