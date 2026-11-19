import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/core/ui/mixins/suggestions_highlight_mixin.dart';
import 'package:bookie_buddy_web/features/staff/domain/entities/staff_entity/staff_entity.dart';
import 'package:bookie_buddy_web/features/staff/presentation/bloc/staff_search_cubit/staff_search_cubit.dart';
import 'package:bookie_buddy_web/utils/app_input_validators.dart';
import 'package:bookie_buddy_web/utils/extensions/number_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:material_ui/material_ui.dart';

class StaffSearchNameField extends StatefulWidget {
  const StaffSearchNameField({
    super.key,
    required this.nameController,
    this.errorText,
    this.focusNode,
    this.nextFocusNode,
    this.isRequired = true,
  });
  final TextEditingController nameController;
  final String? errorText;
  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;
  final bool isRequired;

  @override
  State<StaffSearchNameField> createState() => _StaffSearchNameFieldState();
}

class _StaffSearchNameFieldState extends State<StaffSearchNameField>
    with SuggestionsHighlightMixin<StaffEntity, StaffSearchNameField> {
  @override
  void initState() {
    super.initState();
    widget.focusNode?.addListener(_handleFocusChange);
  }

  @override
  void dispose() {
    widget.focusNode?.removeListener(_handleFocusChange);
    super.dispose();
  }

  /// Auto-opens the staff list whenever the field receives focus (e.g. when the
  /// keyboard flow lands here), so the user can immediately arrow + Enter.
  void _handleFocusChange() {
    if (!(widget.focusNode?.hasFocus ?? false)) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted &&
          (widget.focusNode?.hasFocus ?? false) &&
          !suggestionsController.isOpen) {
        suggestionsController.open();
      }
    });
  }

  @override
  void onHighlightedSelected(StaffEntity staff) {
    context.read<StaffSearchCubit>().selectStaff(staff);
    widget.nameController.text = staff.name;
    suggestionsController.close();
    // Advance to the next field (e.g. notes) after picking a staff.
    widget.nextFocusNode?.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StaffSearchCubit, StaffSearchState>(
      builder: (context, state) {
        return TypeAheadField<StaffEntity>(
          controller: widget.nameController,
          focusNode: widget.focusNode,
          suggestionsController: suggestionsController,
          debounceDuration: const Duration(milliseconds: 150),
          hideOnUnfocus: true,
          hideOnSelect: true,
          suggestionsCallback: (search) {
            final staffs = state.staffs;
            currentSuggestions = search.isEmpty
                ? staffs
                : staffs
                      .where(
                        (s) =>
                            s.name.toLowerCase().contains(search.toLowerCase()),
                      )
                      .toList();
            return currentSuggestions;
          },
          onSelected: (staff) {
            context.read<StaffSearchCubit>().selectStaff(staff);
            widget.nameController.text = staff.name;
            widget.nextFocusNode?.requestFocus();
          },
          // The key handler sits inside the builder so it gets the keys
          // before the TypeAheadField's own shortcuts (see SuggestionsHighlightMixin).
          builder: (context, controller, fieldFocusNode) => withHighlightKeys(
            TextFormField(
              focusNode: fieldFocusNode,
              controller: controller,
              keyboardType: TextInputType.name,
              textInputAction: widget.nextFocusNode != null
                  ? TextInputAction.next
                  : TextInputAction.done,
              onEditingComplete: () {
                if (widget.nextFocusNode != null) {
                  widget.nextFocusNode!.requestFocus();
                } else {
                  (widget.focusNode ?? fieldFocusNode).nextFocus();
                }
              },
              style: const TextStyle(
                fontSize: 13,
                fontFamily: 'Inter',
                fontWeight: FontWeight.w500,
              ),
              decoration: InputDecoration(
                errorText: widget.errorText,
                hintText: widget.isRequired
                    ? 'Search or select staff'
                    : 'Search or select staff (Optional)',
                hintStyle: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF8C8C8C),
                  fontFamily: 'Inter',
                ),
                prefixIcon: const Icon(Icons.person, size: 16),
                suffixIcon: ValueListenableBuilder(
                  valueListenable: controller,
                  builder: (_, value, __) => value.text.isEmpty
                      ? const SizedBox.shrink()
                      // Mouse only: not a Tab stop between the fields.
                      : ExcludeFocus(
                          child: IconButton(
                            icon: const Icon(Icons.clear, size: 14),
                            onPressed: () {
                              controller.clear();
                              context
                                  .read<StaffSearchCubit>()
                                  .clearSelectedStaff();
                            },
                          ),
                        ),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 14,
                ),
                isDense: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(
                    color: Color(0xFFE0E0E0),
                    width: 1.0,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(
                    color: Color(0xFFE0E0E0),
                    width: 1.0,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(
                    color: AppColors.purple,
                    width: 1.5,
                  ),
                ),
              ),
              validator: widget.isRequired
                  ? AppInputValidators.name
                  : (value) =>
                        (value ?? '').trim().isNotEmpty &&
                            context
                                    .read<StaffSearchCubit>()
                                    .state
                                    .selectedStaff ==
                                null
                        ? 'Select a staff from the list'
                        : null,
            ),
          ),
          itemBuilder: (context, staff) {
            final index = currentSuggestions.indexOf(staff);
            return Material(
              color: highlightedIndex == index
                  ? AppColors.purple.withValues(alpha: 0.1)
                  : Colors.transparent,
              child: ListTile(
                dense: true,
                title: Text(staff.name, style: const TextStyle(fontSize: 14)),
                subtitle: Text(
                  staff.phoneNumber,
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                ),
              ),
            );
          },
          decorationBuilder: (context, child) => DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: 8.radiusBorder,
              border: BoxBorder.all(color: AppColors.grey300),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: child,
          ),
          emptyBuilder: (_) => const SizedBox(
            height: 70,
            child: Center(
              child: Text('No staff found', style: TextStyle(fontSize: 11)),
            ),
          ),
          errorBuilder: (_, error) => SizedBox(
            height: 70,
            child: Center(
              child: Text(
                error.toString(),
                style: const TextStyle(fontSize: 11),
              ),
            ),
          ),
          loadingBuilder: (_) => const Padding(
            padding: EdgeInsets.all(4),
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        );
      },
    );
  }
}
