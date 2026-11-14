import 'package:bookie_buddy_web/core/theme/app_field_theme.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_key_actions.dart';
import 'package:material_ui/material_ui.dart';

/// A field of the order forms that opens a picker: shows [text] under
/// [label]; a click or Enter runs [onPick], then moves focus on. The date
/// and time fields are built on it, so they look and behave the same.
class OrderPickerField extends StatelessWidget {
  const OrderPickerField({
    required this.label,
    required this.text,
    this.icon,
    required this.onPick,
    this.focusNode,
    this.nextFocusNode,
    this.autofocus = false,
    super.key,
  });

  final String label;
  final String text;

  /// Shown before [text], if given.
  final IconData? icon;

  /// Opens the picker and applies what was picked.
  final Future<void> Function() onPick;
  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;
  final bool autofocus;

  /// The old date fields' light fill, so the field reads as a picker.
  static const _fillColor = Color(0xFFF9F9FC);

  Future<void> _pick(BuildContext context) async {
    focusNode?.requestFocus();
    await onPick();
    if (!context.mounted) return;
    nextFocusNode != null
        ? nextFocusNode!.requestFocus()
        : FocusScope.of(context).nextFocus();
  }

  @override
  Widget build(BuildContext context) {
    final theme = AppFieldTheme.order;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        OrderKeyActions(
          focusNode: focusNode,
          autofocus: autofocus,
          onEnter: () => _pick(context),
          child: InkWell(
            onTap: () => _pick(context),
            borderRadius: BorderRadius.circular(theme.radius),
            child: InputDecorator(
              decoration: theme
                  .decoration(
                    prefixIcon: icon == null
                        ? null
                        : Icon(icon, size: 16, color: const Color(0xFF9A76E8)),
                    prefixIconConstraints: const BoxConstraints(minWidth: 36),
                    suffixIcon: Icon(
                      Icons.keyboard_arrow_down,
                      size: 18,
                      color: Colors.grey.shade500,
                    ),
                  )
                  .copyWith(fillColor: _fillColor),
              child: Text(
                text,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textStyle.copyWith(fontWeight: FontWeight.w500),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
