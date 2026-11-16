import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_staff_section_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/widgets/order_form_widgets.dart';
import 'package:bookie_buddy_web/features/staff/presentation/bloc/staff_search_cubit/staff_search_cubit.dart';
import 'package:bookie_buddy_web/features/staff/presentation/widgets/staff_search_name_field.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// The "Staff" picker of an order form, bound to [staff]. Reads
/// [StaffSearchCubit] from the context.
class OrderStaffField extends StatelessWidget {
  const OrderStaffField({
    required this.staff,
    this.errorText,
    this.focusNode,
    this.nextFocusNode,
    super.key,
  });

  final OrderStaffSectionController staff;
  final String? errorText;
  final FocusNode? focusNode;

  /// Focused after a staff member is picked, or on Enter.
  final FocusNode? nextFocusNode;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // A single field, so a field title (not a section title).
      OrderFormWidgets.fieldLabel('Staff', optional: !staff.isRequired),
      BlocListener<StaffSearchCubit, StaffSearchState>(
        listenWhen: (a, b) => a.selectedStaff != b.selectedStaff,
        listener: (_, state) {
          final picked = state.selectedStaff;
          if (picked != null) staff.select(picked);
        },
        child: StaffSearchNameField(
          nameController: staff.name,
          errorText: errorText,
          isRequired: staff.isRequired,
          focusNode: focusNode,
          nextFocusNode: nextFocusNode,
        ),
      ),
    ],
  );
}
