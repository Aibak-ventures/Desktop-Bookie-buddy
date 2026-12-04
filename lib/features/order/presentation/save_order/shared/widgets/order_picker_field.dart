import 'package:bookie_buddy_web/core/common/widgets/key_actions.dart';
import 'package:bookie_buddy_web/core/theme/app_field_theme.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_form_widgets.dart';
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
    this.isPlaceholder = false,
    this.onClear,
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

  /// [text] is a hint (e.g. "Select booked date"), shown grey.
  final bool isPlaceholder;

  /// Shows a ✕ in place of the arrow that empties the field.
  final VoidCallback? onClear;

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
        OrderFormWidgets.fieldLabel(label),
        KeyActions(
          focusNode: focusNode,
          autofocus: autofocus,
          onEnter: () => _pick(context),
          child: InkWell(
            // The KeyActions node above is the field's one focus stop.
            canRequestFocus: false,
            onTap: () => _pick(context),
            borderRadius: BorderRadius.circular(theme.radius),
            child: ListenableBuilder(
              listenable: focusNode ?? Listenable.merge(const []),
              builder: (_, child) => InputDecorator(
                isFocused: focusNode?.hasFocus ?? false,
                decoration: theme
                    .decoration(
                      prefixIcon: icon == null
                          ? null
                          : Icon(
                              icon,
                              size: 16,
                              color: const Color(0xFF9A76E8),
                            ),
                      prefixIconConstraints: const BoxConstraints(minWidth: 36),
                      suffixIcon: onClear == null
                          ? Icon(
                              Icons.keyboard_arrow_down,
                              size: 18,
                              color: Colors.grey.shade500,
                            )
                          // Mouse only: not a Tab stop of its own.
                          : ExcludeFocus(
                              child: IconButton(
                                tooltip: 'Clear',
                                onPressed: onClear,
                                icon: Icon(
                                  Icons.close,
                                  size: 16,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ),
                    )
                    .copyWith(fillColor: _fillColor),
                child: child,
              ),
              child: Text(
                text,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textStyle.copyWith(
                  fontWeight: FontWeight.w500,
                  color: isPlaceholder ? Colors.grey.shade500 : null,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
