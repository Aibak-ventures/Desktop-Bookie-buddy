import 'package:bookie_buddy_web/core/constants/enums/app_premium_features_enum.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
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
  /// "(optional)" after it, and [trailing] (e.g. an [addButton]) sits at
  /// the end of the row.
  static Widget label(String text, {bool optional = false, Widget? trailing}) =>
      _Label(text, optional: optional, trailing: trailing);

  /// The small grey title of a single field (as above a date picker);
  /// [optional] adds "(optional)", and [trailing] sits at the end of the
  /// row. Use [label] for a section that groups several fields.
  static Widget fieldLabel(
    String text, {
    bool optional = false,
    Widget? trailing,
  }) => _FieldLabel(text, optional: optional, trailing: trailing);

  /// The small purple "+" that adds an item to a section (documents,
  /// charges).
  static Widget addButton({
    required VoidCallback onPressed,
    required String tooltip,
  }) => _AddButton(onPressed: onPressed, tooltip: tooltip);

  /// An option card with a tick box: [label], an optional [hint] below it
  /// and an optional [icon] before them. Tinted purple while ticked.
  static Widget checkRow({
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
    String? hint,
    IconData? icon,
  }) => _CheckRow(
    label: label,
    value: value,
    onChanged: onChanged,
    hint: hint,
    icon: icon,
  );

  /// "Apply Tax" for [itemName] ("sale", "booking"): the old screens'
  /// switch row (label and hint, a small switch at the end); the whole row
  /// toggles it.
  static Widget taxOption({
    required bool value,
    required ValueChanged<bool> onChanged,
    required String itemName,
  }) => _TaxOption(value: value, onChanged: onChanged, itemName: itemName);

  /// "Send invoice to WhatsApp", after a [standardGap] — only for shops with
  /// the WhatsApp feature; nothing (not even the gap) otherwise. With
  /// [sectionLabel] it starts its own optional section instead of the gap,
  /// so the title never shows without the option.
  static Widget sendInvoiceOption({
    required bool value,
    required ValueChanged<bool> onChanged,
    String? sectionLabel,
  }) => _SendInvoiceOption(
    value: value,
    onChanged: onChanged,
    sectionLabel: sectionLabel,
  );
}

class _SendInvoiceOption extends StatelessWidget {
  const _SendInvoiceOption({
    required this.value,
    required this.onChanged,
    this.sectionLabel,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final String? sectionLabel;

  @override
  Widget build(BuildContext context) {
    //TODO: use a feature gate to handle the feature related hiding and showing for this whatsapp message feature. not important
    final canSendWhatsApp = context.read<UserCubit>().hasFeature(
      AppPremiumFeatures.whatsappMessage,
    );
    if (!canSendWhatsApp) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (sectionLabel case final title?)
          OrderFormWidgets.label(title, optional: true)
        else
          OrderFormWidgets.standardGap,
        OrderFormWidgets.checkRow(
          label: 'Send invoice to WhatsApp',
          hint: 'The invoice will be sent to the client\'s WhatsApp.',
          icon: Icons.chat_outlined,
          value: value,
          onChanged: onChanged,
        ),
      ],
    );
  }
}

class _Label extends StatelessWidget {
  const _Label(this.text, {required this.optional, this.trailing});

  final String text;
  final bool optional;
  final Widget? trailing;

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
        if (trailing case final trailing?) ...[const Spacer(), trailing],
      ],
    ),
  );
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text, {required this.optional, this.trailing});

  final String text;
  final bool optional;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(
      spacing: 4,
      mainAxisAlignment: .spaceBetween,
      children: [
        // Flexible, so the text wraps on a narrow field (e.g. "Booked date
        // (optional)") instead of overflowing.
        Flexible(
          child: Row(
            mainAxisSize: .min,
            children: [
              Flexible(
                child: Text(
                  text,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              if (optional)
                Text(
                  ' (optional)',
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                ),
            ],
          ),
        ),
        if (trailing case final trailing?) trailing,
      ],
    ),
  );
}

class _AddButton extends StatelessWidget {
  const _AddButton({required this.onPressed, required this.tooltip});

  final VoidCallback onPressed;
  final String tooltip;

  @override
  Widget build(BuildContext context) => Tooltip(
    message: tooltip,
    child: InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: AppColors.purple.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(6),
        ),
        child: const Icon(Icons.add, color: AppColors.purple, size: 18),
      ),
    ),
  );
}

/// An option card: a soft panel that turns purple when ticked, with an
/// optional icon tile, the label and hint, and a rounded tick box at the
/// end. The whole card is the tap target; it takes keyboard focus, and
/// Space or Enter toggles it.
class _CheckRow extends StatefulWidget {
  const _CheckRow({
    required this.label,
    required this.value,
    required this.onChanged,
    this.hint,
    this.icon,
  });

  final String label;
  final String? hint;
  final IconData? icon;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  State<_CheckRow> createState() => _CheckRowState();
}

class _CheckRowState extends State<_CheckRow> {
  bool _hovered = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final on = widget.value;
    final hint = widget.hint;
    final icon = widget.icon;
    return Semantics(
      checked: on,
      child: InkWell(
        onTap: () => widget.onChanged(!on),
        onHover: (v) => setState(() => _hovered = v),
        onFocusChange: (v) => setState(() => _focused = v),
        borderRadius: _CheckStyles.radius,
        // The card draws its own hover and focus states.
        hoverColor: Colors.transparent,
        focusColor: Colors.transparent,
        splashColor: AppColors.purple.withValues(alpha: 0.08),
        highlightColor: Colors.transparent,
        child: AnimatedContainer(
          duration: _CheckStyles.duration,
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: on
                ? _CheckStyles.onBackground
                : _hovered
                ? _CheckStyles.hoverBackground
                : _CheckStyles.offBackground,
            borderRadius: _CheckStyles.radius,
            border: Border.all(
              color: _focused || on
                  ? _CheckStyles.onBorder
                  : _CheckStyles.offBorder,
              width: _focused ? 1.5 : 1,
            ),
          ),
          child: Row(
            spacing: 12,
            children: [
              if (icon != null)
                AnimatedContainer(
                  duration: _CheckStyles.duration,
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: on ? AppColors.purple : Colors.white,
                    borderRadius: BorderRadius.circular(9),
                    border: Border.all(
                      color: on ? AppColors.purple : _CheckStyles.offBorder,
                    ),
                  ),
                  child: Icon(
                    icon,
                    size: 18,
                    color: on ? Colors.white : AppColors.purple,
                  ),
                ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 2,
                  children: [
                    Text(
                      widget.label,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: on ? AppColors.purple600 : AppColors.charcoal,
                      ),
                    ),
                    if (hint != null)
                      Text(
                        hint,
                        style: TextStyle(
                          fontSize: 10,
                          height: 1.3,
                          color: Colors.grey.shade600,
                        ),
                      ),
                  ],
                ),
              ),
              _TickBox(on: on),
            ],
          ),
        ),
      ),
    );
  }
}

/// The old `ApplyTaxSwitch` layout: "Apply Tax" with its hint, and a
/// compact purple switch at the end.
class _TaxOption extends StatelessWidget {
  const _TaxOption({
    required this.value,
    required this.onChanged,
    required this.itemName,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final String itemName;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: () => onChanged(!value),
    borderRadius: BorderRadius.circular(6),
    child: Row(
      spacing: 4,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 2,
            children: [
              const Text(
                'Apply Tax',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
              Text(
                'Turn off to leave your shop tax out of this $itemName',
                style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
              ),
            ],
          ),
        ),
        Transform.scale(
          scale: 0.75,
          // The row is the focus stop (Space / Enter toggle it).
          child: ExcludeFocus(
            child: Switch(
              value: value,
              onChanged: onChanged,
              activeThumbColor: AppColors.purple,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
          ),
        ),
      ],
    ),
  );
}

/// The rounded tick box at the end of [_CheckRow]: an outline when off, a
/// purple square with a white tick when on.
class _TickBox extends StatelessWidget {
  const _TickBox({required this.on});

  final bool on;

  @override
  Widget build(BuildContext context) => AnimatedContainer(
    duration: _CheckStyles.duration,
    curve: Curves.easeOut,
    width: 20,
    height: 20,
    decoration: BoxDecoration(
      color: on ? AppColors.purple : Colors.white,
      borderRadius: BorderRadius.circular(6),
      border: Border.all(
        color: on ? AppColors.purple : Colors.grey.shade400,
        width: 1.5,
      ),
      boxShadow: on
          ? [
              BoxShadow(
                color: AppColors.purple.withValues(alpha: 0.3),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ]
          : null,
    ),
    child: AnimatedScale(
      scale: on ? 1 : 0,
      duration: _CheckStyles.duration,
      curve: Curves.easeOutBack,
      child: const Icon(Icons.check_rounded, size: 14, color: Colors.white),
    ),
  );
}

/// The check row's colours and shape, in one place.
abstract final class _CheckStyles {
  static const duration = Duration(milliseconds: 180);
  static final radius = BorderRadius.circular(10);

  static const offBackground = AppColors.white;
  static final hoverBackground = AppColors.purpleLightShade.withValues(
    alpha: 0.6,
  );
  static const onBackground = AppColors.white;
  static const offBorder = AppColors.softGrey;
  static final onBorder = AppColors.purple.withValues(alpha: 0.45);
}
