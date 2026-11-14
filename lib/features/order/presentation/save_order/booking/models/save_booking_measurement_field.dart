import 'package:bookie_buddy_shared/core/core/constants/enums/gender_type_enums.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/measurement_value_entity/measurement_value_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/measurement_value_entity/standard_measurement_fields.dart';
import 'package:material_ui/material_ui.dart';

/// One measurement input of the customization form (copied from the old
/// booking screen's `MeasurementFieldFormState`): what it measures and its
/// text controller.
class SaveBookingMeasurementField {
  SaveBookingMeasurementField({
    required this.name,
    required this.key,
    required this.gender,
    this.description = '',
    String value = '',
  }) : controller = TextEditingController(text: value);

  final String name;
  final String key;
  final String description;
  final GenderType gender;
  final TextEditingController controller;

  /// Every standard measurement (see [StandardMeasurementFields]), filled
  /// from [saved], then the [saved] ones that aren't standard.
  static List<SaveBookingMeasurementField> forValues(
    List<MeasurementValueEntity> saved,
  ) {
    String valueOf(String key) =>
        saved.where((m) => m.key == key).firstOrNull?.value ?? '';
    final standardKeys = {for (final d in StandardMeasurementFields.all) d.key};
    return [
      for (final d in StandardMeasurementFields.all)
        SaveBookingMeasurementField(
          name: d.name,
          key: d.key,
          description: d.description,
          gender: d.gender,
          value: valueOf(d.key),
        ),
      for (final m in saved)
        if (!standardKeys.contains(m.key))
          SaveBookingMeasurementField(
            name: m.name,
            key: m.key,
            gender: m.gender ?? GenderType.unisex,
            value: m.value,
          ),
    ];
  }

  /// Shown for [selected]: unisex fields always, others for their gender
  /// (everything when [selected] is unisex).
  bool isShownFor(GenderType selected) =>
      selected == GenderType.unisex ||
      gender == GenderType.unisex ||
      gender == selected;

  /// The typed value as a measurement, or `null` when empty.
  MeasurementValueEntity? get value {
    final text = controller.text.trim();
    return text.isEmpty
        ? null
        : MeasurementValueEntity(
            name: name,
            key: key,
            value: text,
            gender: gender,
          );
  }
}
