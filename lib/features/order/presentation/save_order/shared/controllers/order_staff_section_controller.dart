import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_form_section.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:bookie_buddy_web/features/staff/domain/entities/staff_entity/staff_entity.dart';
import 'package:material_ui/material_ui.dart';

/// The staff member handling the order. Values = the staff id.
///
/// [name] is the text of the staff picker field (`StaffSearchNameField`,
/// backed by `StaffSearchCubit`); the screen calls [select] when a staff
/// member is picked. Typing over the picked name unpicks it again, so typed
/// text that doesn't match a staff member never counts as a selection.
class OrderStaffSectionController extends ChangeNotifier
    implements OrderFormSection<int?> {
  OrderStaffSectionController({this.isRequired = true}) {
    name.addListener(_unpickIfEdited);
  }

  /// `false` e.g. when editing a sale that was saved without staff.
  final bool isRequired;

  final name = TextEditingController();

  int? _staffId;
  String _pickedName = '';

  int? get staffId => _staffId;

  @override
  int? get values => _staffId;

  void prefill({required int? id, String? name}) {
    _staffId = id;
    _pickedName = id == null ? '' : (name ?? '').trim();
    this.name.text = name ?? '';
    notifyListeners();
  }

  void select(StaffEntity staff) => prefill(id: staff.id, name: staff.name);

  void clear() => prefill(id: null);

  /// A name typed without picking a staff member is an error even when
  /// staff is optional (it would be dropped silently otherwise).
  @override
  List<OrderFieldError> validate() => [
    if (_staffId == null && name.text.trim().isNotEmpty)
      const OrderFieldError(
        field: OrderField.staff,
        message: 'Select a staff from the list',
      )
    else if (isRequired && _staffId == null)
      const OrderFieldError(
        field: OrderField.staff,
        message: 'Please select a staff member',
      ),
  ];

  @override
  void dispose() {
    name.dispose();
    super.dispose();
  }

  void _unpickIfEdited() {
    if (_staffId == null || name.text.trim() == _pickedName) return;
    _staffId = null;
    _pickedName = '';
    notifyListeners();
  }
}
