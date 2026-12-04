import 'package:bookie_buddy_shared/core/core/common/utils/date_time_pattern_extensions.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/cooling_period_mode_enum.dart';
import 'package:bookie_buddy_web/core/common/widgets/key_actions.dart';
import 'package:bookie_buddy_web/core/common/widgets/keyboard_navigable_date_picker.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/core/theme/app_field_theme.dart';
import 'package:bookie_buddy_web/core/ui/focus_chain.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_schedule_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/widgets/save_booking_time_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_date_picker_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_picker_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_step_button.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_two_panel_layout.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// The booking's schedule card: pickup and return dates and times, the
/// cooling period, the rental days, and (create only) the booked date link.
/// Everything is read from and written to [schedule], which also holds the
/// pickers' limits and the time rules.
///
/// Keyboard: Tab moves through the fields in reading order (… return time,
/// days, cooling period). Enter on a field opens its picker, then moves to
/// the next field: pickup date → time → return date → time → days (create;
/// on edit the days can't change, so the cooling period). Enter on the days
/// (↑ ↓ ← → change them) or the cooling period (or picking one) calls
/// [onDone] — e.g. to move on to the product search.
///
/// An old booking ([SaveBookingScheduleController.isOldBooking]) shows only
/// "Booked date (optional)" (with a ✕), the pickup and return dates and the
/// days, in that order and that Enter order.
/// The card's fields (see [FocusChain]); create goes pickup date → time →
/// return date → time → cooling period → days, an old booking booked date
/// → pickup → return → days.
enum _Field {
  pickupDate,
  pickupTime,
  returnDate,
  returnTime,
  coolingPeriod,
  rentalDays,
  bookedDate,
}

class SaveBookingScheduleSection extends StatefulWidget {
  const SaveBookingScheduleSection({
    required this.schedule,
    this.onDone,
    super.key,
  });

  final SaveBookingScheduleController schedule;
  final VoidCallback? onDone;

  @override
  State<SaveBookingScheduleSection> createState() =>
      _SaveBookingScheduleSectionState();
}

class _SaveBookingScheduleSectionState
    extends State<SaveBookingScheduleSection> {
  final _focus = FocusChain(_Field.values);

  SaveBookingScheduleController get _schedule => widget.schedule;

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // The form opens on this card's first field: the old booking's booked
    // date, else the pickup date (not the booked date link above it).
    OrderTwoPanelLayout.setFirstFieldOf(
      context,
      _focus[_schedule.isOldBooking ? .bookedDate : .pickupDate],
    );
    return _card();
  }

  Widget _card() => Container(
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.02),
          blurRadius: 10,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: ListenableBuilder(
      listenable: _schedule,
      builder: (context, _) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // The booked date link moves under the title when they don't fit
          // side by side.
          SizedBox(
            width: double.infinity,
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              runSpacing: 4,
              children: [
                const Text(
                  'Select dates',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                // De-emphasized: the booked date matters far less than the
                // pickup/return dates (as in the old screen and on mobile).
                if (!_schedule.isEdit && !_schedule.isOldBooking)
                  _BookedDateLink(schedule: _schedule),
              ],
            ),
          ),
          const SizedBox(height: 7),
          LayoutBuilder(
            builder: (_, constraints) => _schedule.isOldBooking
                ? _oldBookingFields(constraints.maxWidth)
                : _fields(constraints.maxWidth),
          ),
        ],
      ),
    ),
  );

  /// At least this wide, the three groups share one row with dividers.
  static const _oneRowWidth = 850.0;

  /// At least this wide, two groups share a row; below it, one each.
  static const _twoPerRowWidth = 680.0;

  /// Pickup | return + days | cooling: one row when wide; narrower, the
  /// groups move to the next line instead of squeezing their fields.
  Widget _fields(double width) {
    final pickup = _group([
      (3, _dateField(isPickup: true)),
      (
        2,
        SaveBookingTimeField(
          label: 'Pickup time',
          value: _schedule.pickupTime,
          onChanged: _schedule.setPickupTime,
          focusNode: _focus[.pickupTime],
          nextFocusNode: _focus.next(.pickupTime),
        ),
      ),
    ]);
    final ret = _group([
      (3, _dateField(isPickup: false)),
      (
        2,
        SaveBookingTimeField(
          label: 'Return time',
          value: _schedule.returnTime,
          onChanged: _schedule.setReturnTime,
          focusNode: _focus[.returnTime],
          // Days (create); on edit they can't change, so the cooling period.
          nextFocusNode: _schedule.canChangeExtraDays
              ? _focus[.rentalDays]
              : _focus[.coolingPeriod],
        ),
      ),
      (
        2,
        _DaysField(
          schedule: _schedule,
          focusNode: _focus[.rentalDays],
          onDone: widget.onDone,
        ),
      ),
    ]);
    final cooling = _CoolingField(
      schedule: _schedule,
      focusNode: _focus[.coolingPeriod],
      onDone: widget.onDone,
    );

    if (width >= _oneRowWidth) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(flex: 5, child: pickup),
          const _Divider(),
          Expanded(flex: 7, child: ret),
          const _Divider(),
          Expanded(flex: 2, child: cooling),
        ],
      );
    }
    const gap = 16.0;
    final perRow = width >= _twoPerRowWidth ? 2 : 1;
    final groupWidth = (width - gap * (perRow - 1)) / perRow;
    return Wrap(
      spacing: gap,
      runSpacing: 12,
      children: [
        for (final group in [pickup, ret, cooling])
          SizedBox(width: groupWidth, child: group),
      ],
    );
  }

  /// Booked date | pickup | return | days: one row when wide, else two
  /// per row.
  Widget _oldBookingFields(double width) {
    final fields = [
      (
        3,
        _OptionalBookedDateField(
          schedule: _schedule,
          focusNode: _focus[.bookedDate],
        ),
      ),
      (3, _dateField(isPickup: true)),
      (3, _dateField(isPickup: false)),
      (
        2,
        _DaysField(
          schedule: _schedule,
          focusNode: _focus[.rentalDays],
          onDone: widget.onDone,
        ),
      ),
    ];
    if (width >= _twoPerRowWidth) return _group(fields);
    const gap = 12.0;
    final fieldWidth = (width - gap) / 2;
    return Wrap(
      spacing: gap,
      runSpacing: 12,
      children: [
        for (final (_, field) in fields)
          SizedBox(width: fieldWidth, child: field),
      ],
    );
  }

  /// Fields side by side, sharing the width by their flex.
  static Widget _group(List<(int, Widget)> fields) => Row(
    crossAxisAlignment: CrossAxisAlignment.end,
    spacing: 12,
    children: [
      for (final (flex, field) in fields) Expanded(flex: flex, child: field),
    ],
  );

  Widget _dateField({required bool isPickup}) {
    final bounds = isPickup ? _schedule.pickupBounds : _schedule.returnBounds;
    return OrderDatePickerField(
      label: isPickup ? 'Pickup date' : 'Return date',
      value: isPickup ? _schedule.pickupDate : _schedule.returnDate,
      onChanged: isPickup ? _schedule.setPickupDate : _schedule.setReturnDate,
      initialDate: bounds.initial,
      firstDate: bounds.first,
      lastDate: bounds.last,
      focusNode: isPickup ? _focus[.pickupDate] : _focus[.returnDate],
      nextFocusNode: _schedule.isOldBooking
          ? (isPickup ? _focus[.returnDate] : _focus[.rentalDays])
          : (isPickup ? _focus[.pickupTime] : _focus[.returnTime]),
    );
  }
}

/// The thin grey line between the pickup, return and cooling groups.
class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) => Container(
    height: 50,
    width: 2,
    margin: const EdgeInsets.symmetric(horizontal: 16),
    color: Colors.grey.shade400,
  );
}

/// "Booked date: <date> ✎" — opens a picker limited by
/// [SaveBookingScheduleController.bookedBounds].
class _BookedDateLink extends StatelessWidget {
  const _BookedDateLink({required this.schedule});

  final SaveBookingScheduleController schedule;

  Future<void> _pick(BuildContext context) async {
    final bounds = schedule.bookedBounds;
    final picked = await showKeyboardDatePicker(
      context: context,
      initialDate: bounds.initial,
      firstDate: bounds.first,
      lastDate: bounds.last,
      selectedColor: AppColors.purple,
    );
    if (picked != null) schedule.setBookedDate(picked);
  }

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: () => _pick(context),
    borderRadius: BorderRadius.circular(4),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Booked date: ',
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          schedule.bookedDate.uiFormat(),
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppColors.purple,
            decoration: TextDecoration.underline,
            decorationColor: AppColors.purple,
          ),
        ),
        const SizedBox(width: 4),
        Icon(Icons.edit_outlined, size: 13, color: Colors.grey.shade500),
      ],
    ),
  );
}

/// The old booking's "Booked date (optional)": "Select booked date" until
/// one is picked (or follows a past pickup date); ✕ empties it again.
class _OptionalBookedDateField extends StatelessWidget {
  const _OptionalBookedDateField({
    required this.schedule,
    required this.focusNode,
  });

  final SaveBookingScheduleController schedule;
  final FocusNode focusNode;

  Future<void> _pick(BuildContext context) async {
    final bounds = schedule.bookedBounds;
    final picked = await showKeyboardDatePicker(
      context: context,
      initialDate: bounds.initial,
      firstDate: bounds.first,
      lastDate: bounds.last,
      selectedColor: AppColors.purple,
    );
    if (picked != null) schedule.setBookedDate(picked);
  }

  @override
  Widget build(BuildContext context) {
    final date = schedule.bookedDateOrNull;
    return OrderPickerField(
      label: 'Booked date (optional)',
      text: date?.uiFormat() ?? 'Select booked date',
      isPlaceholder: date == null,
      icon: Icons.calendar_today_outlined,
      onPick: () => _pick(context),
      onClear: date == null ? null : schedule.clearBookedDate,
      focusNode: focusNode,
    );
  }
}

/// "Cooling period (after|before)" with the mode toggle, and the days
/// dropdown: None, 1–10 days, or the saved number when it's above 10.
/// Keyboard: the dropdown is the one stop; ← → switch after / before.
class _CoolingField extends StatelessWidget {
  const _CoolingField({
    required this.schedule,
    required this.focusNode,
    required this.onDone,
  });

  final SaveBookingScheduleController schedule;
  final FocusNode focusNode;
  final VoidCallback? onDone;

  static const _maxListedDays = 10;

  @override
  Widget build(BuildContext context) {
    final days = schedule.coolingDays;
    final mode = schedule.coolingMode;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            // One line: shrinks to fit a narrow column instead of wrapping.
            Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  'Cooling period',
                  maxLines: 1,
                  softWrap: false,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            // Not a Tab stop: ← → on the days dropdown switch it.
            ExcludeFocus(
              child: TextButton(
                onPressed: schedule.toggleCoolingMode,
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  mode.isAfter ? 'After' : 'Before',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ListenableBuilder(
          listenable: focusNode,
          builder: (_, child) => Container(
            height: 42,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              border: Border.all(
                color: focusNode.hasFocus
                    ? AppColors.purple
                    : Colors.grey.shade300,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: child,
          ),
          // The dropdown is the focus stop: Enter opens the list, ↑ ↓ pick,
          // Enter chooses and calls [onDone].
          child: Focus(
            skipTraversal: true,
            canRequestFocus: false,
            // The last field of the card: Tab goes on to the product search
            // (not to whatever lies next on the screen). ← → switch the
            // mode (after / before); arrows never move focus.
            onKeyEvent: (_, event) {
              if (event.logicalKey == LogicalKeyboardKey.arrowLeft ||
                  event.logicalKey == LogicalKeyboardKey.arrowRight) {
                if (event is KeyDownEvent) schedule.toggleCoolingMode();
                return KeyEventResult.handled;
              }
              if (onDone == null ||
                  event is! KeyDownEvent ||
                  event.logicalKey != LogicalKeyboardKey.tab ||
                  HardwareKeyboard.instance.isShiftPressed) {
                return KeyEventResult.ignored;
              }
              onDone!();
              return KeyEventResult.handled;
            },
            child: DropdownButtonHideUnderline(
              child: DropdownButton<int>(
                focusNode: focusNode,
                value: days,
                isExpanded: true,
                icon: const Icon(Icons.keyboard_arrow_down, size: 18),
                style: AppFieldTheme.order.textStyle.copyWith(
                  fontWeight: FontWeight.w500,
                ),
                items: [
                  const DropdownMenuItem(value: 0, child: Text('None')),
                  if (days > _maxListedDays)
                    DropdownMenuItem(value: days, child: Text('$days days')),
                  for (var d = 1; d <= _maxListedDays; d++)
                    DropdownMenuItem(
                      value: d,
                      child: Text('$d day${d > 1 ? 's' : ''}'),
                    ),
                ],
                onChanged: (value) {
                  if (value == null) return;
                  schedule.setCoolingDays(value);
                  onDone?.call();
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// "Days": the booking's rental days (from the dates and times, plus the
/// days added by hand). On create, − / + (or ↑ / ↓ while focused) change
/// the added days (so do → / ←); − stops at none. On edit it only shows the count.
class _DaysField extends StatelessWidget {
  const _DaysField({
    required this.schedule,
    required this.focusNode,
    required this.onDone,
  });

  final SaveBookingScheduleController schedule;
  final FocusNode focusNode;
  final VoidCallback? onDone;

  @override
  Widget build(BuildContext context) {
    final days = schedule.effectiveRentalDays;
    final count = Text(
      '$days day${days > 1 ? 's' : ''}',
      style: AppFieldTheme.order.textStyle.copyWith(
        fontWeight: FontWeight.w600,
      ),
    );
    final canChange = schedule.canChangeExtraDays;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Days',
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
            fontWeight: FontWeight.w500,
          ),
        ),
        // Same height as the cooling label (two lines) so the boxes line up.
        if (schedule.extraDays > 0)
          Text(
            schedule.extraDays > 0 ? '(+${schedule.extraDays} added)' : '',
            style: TextStyle(fontSize: 10, color: Colors.grey.shade400),
          ),
        const SizedBox(height: 8),
        // On edit the box only shows the count, so it isn't a focus stop.
        if (canChange)
          KeyActions(
            focusNode: focusNode,
            onUp: schedule.addExtraDay,
            onRight: schedule.addExtraDay,
            onDown: schedule.removeExtraDay,
            onLeft: schedule.removeExtraDay,
            onEnter: onDone,
            child: _box(
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  OrderStepButton(
                    icon: Icons.remove,
                    onTap: schedule.canRemoveExtraDay
                        ? schedule.removeExtraDay
                        : null,
                  ),
                  Flexible(child: FittedBox(child: count)),
                  OrderStepButton(icon: Icons.add, onTap: schedule.addExtraDay),
                ],
              ),
            ),
          )
        else
          _box(Align(alignment: Alignment.centerLeft, child: count)),
      ],
    );
  }

  /// The bordered box, purple while focused (like the other fields).
  Widget _box(Widget child) => ListenableBuilder(
    listenable: focusNode,
    builder: (_, child) => Container(
      height: 42,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        border: Border.all(
          color: focusNode.hasFocus ? AppColors.purple : Colors.grey.shade300,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: child,
    ),
    child: child,
  );
}
