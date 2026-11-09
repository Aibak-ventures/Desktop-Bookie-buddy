import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/form_section.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/field_error.dart';
import 'package:bookie_buddy_web/features/staff/domain/entities/staff_entity/staff_entity.dart';
import 'package:material_ui/material_ui.dart';

/// The staff member handling the order. Values = the staff id.
///
/// The staff picker widget (backed by `StaffSearchCubit`) calls [select] /
/// [clear]; this section is the form's single source of truth for it.
class StaffSectionController extends ChangeNotifier
    implements FormSection<int?> {
  StaffSectionController({this.isRequired = true});

  /// `false` e.g. when editing a sale that was saved without staff.
  final bool isRequired;

  int? _staffId;
  String _staffName = '';

  int? get staffId => _staffId;
  String get staffName => _staffName;

  @override
  int? get values => _staffId;

  void prefill({required int? id, String? name}) {
    _staffId = id;
    _staffName = name ?? '';
    notifyListeners();
  }

  void select(StaffEntity staff) => prefill(id: staff.id, name: staff.name);

  void clear() => prefill(id: null);

  @override
  List<FieldError> validate() => [
    if (isRequired && _staffId == null)
      const FieldError(
        field: OrderField.staff,
        message: 'Please select a staff member',
      ),
  ];
}
