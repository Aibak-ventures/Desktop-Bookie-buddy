import 'package:bookie_buddy_shared/core/core/common/utils/date_time_pattern_extensions.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/cooling_period_mode_enum.dart';
import 'package:bookie_buddy_web/core/common/widgets/keyboard_navigable_date_picker.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/core/theme/app_field_theme.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_schedule_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/widgets/save_booking_time_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_date_picker_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_on_enter.dart';
import 'package:material_ui/material_ui.dart';

/// The booking's schedule card: pickup and return dates and times, the
/// cooling period, and (create only) the booked date link. Everything is
/// read from and written to [schedule], which also holds the pickers'
/// limits and the time rules.
///
/// Keyboard: Enter on a field opens its picker, then moves to the next
/// field; Enter on the cooling period (or picking one) calls [onDone] —
/// e.g. to move on to the product search.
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
  final _pickupDate = FocusNode(debugLabel: 'pickup date');
  final _pickupTime = FocusNode(debugLabel: 'pickup time');
  final _returnDate = FocusNode(debugLabel: 'return date');
  final _returnTime = FocusNode(debugLabel: 'return time');
  final _cooling = FocusNode(debugLabel: 'cooling period');

  SaveBookingScheduleController get _schedule => widget.schedule;

  @override
  void dispose() {
    for (final node in [
      _pickupDate,
      _pickupTime,
      _returnDate,
      _returnTime,
      _cooling,
    ]) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Container(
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
          Row(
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
              if (!_schedule.isEdit) ...[
                const Spacer(),
                _BookedDateLink(schedule: _schedule),
              ],
            ],
          ),
          const SizedBox(height: 7),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(flex: 3, child: _dateField(isPickup: true)),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: SaveBookingTimeField(
                  label: 'Pickup time',
                  value: _schedule.pickupTime,
                  onChanged: _schedule.setPickupTime,
                  focusNode: _pickupTime,
                  nextFocusNode: _returnDate,
                ),
              ),
              const _Divider(),
              Expanded(flex: 3, child: _dateField(isPickup: false)),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: SaveBookingTimeField(
                  label: 'Return time',
                  value: _schedule.returnTime,
                  onChanged: _schedule.setReturnTime,
                  focusNode: _returnTime,
                  nextFocusNode: _cooling,
                ),
              ),
              const _Divider(),
              Expanded(
                flex: 2,
                child: _CoolingField(
                  schedule: _schedule,
                  focusNode: _cooling,
                  onDone: widget.onDone,
                ),
              ),
            ],
          ),
        ],
      ),
    ),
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
      focusNode: isPickup ? _pickupDate : _returnDate,
      nextFocusNode: isPickup ? _pickupTime : _returnTime,
      autofocus: isPickup && !_schedule.isEdit,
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

/// "Cooling period (after|before)" with the mode toggle, and the days
/// dropdown: None, 1–10 days, or the saved number when it's above 10.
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
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Cooling period',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    mode.isAfter ? '(after)' : '(before)',
                    style: TextStyle(fontSize: 10, color: Colors.grey.shade400),
                  ),
                ],
              ),
            ),
            TextButton(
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
          ],
        ),
        const SizedBox(height: 8),
        Container(
          height: 42,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
          ),
          child: OrderOnEnter(
            focusNode: focusNode,
            onEnter: onDone,
            child: DropdownButtonHideUnderline(
              child: DropdownButton<int>(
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
