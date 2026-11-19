import 'package:bookie_buddy_shared/core/core/constants/enums/gender_type_enums.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/measurement_value_entity/measurement_categories.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/measurement_value_entity/measurement_value_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/measurement_value_entity/standard_measurement_fields.dart';
import 'package:material_ui/material_ui.dart';

class SaveBookingMeasurementField {
  SaveBookingMeasurementField({
    required this.name,
    required this.key,
    required this.gender,
    required this.controller,
    this.description = '',
  });

  SaveBookingMeasurementField.fromDefinition(
    MeasurementFieldDefinition d, {
    required this.controller,
  }) : name = d.name,
       key = d.key,
       description = d.description,
       gender = d.gender;

  final String name;
  final String key;
  final String description;
  final GenderType gender;
  final TextEditingController controller;

  /// [category]'s fields, then the [saved] and [custom] ones it doesn't
  /// cover, so switching category never hides saved data.
  static List<SaveBookingMeasurementField> forCategory(
    MeasurementCategory category, {
    required List<MeasurementValueEntity> saved,
    required List<SaveBookingMeasurementField> custom,
    required TextEditingController Function(String key) controllerFor,
  }) => [
    for (final d in category.fields)
      SaveBookingMeasurementField.fromDefinition(
        d,
        controller: controllerFor(d.key),
      ),
    for (final m in saved)
      if (!category.contains(m.key))
        SaveBookingMeasurementField(
          name: m.name,
          key: m.key,
          gender: m.gender ?? GenderType.unisex,
          controller: controllerFor(m.key),
        ),
    ...custom,
  ];

  bool isShownFor(GenderType selected) =>
      selected == GenderType.unisex ||
      gender == GenderType.unisex ||
      gender == selected;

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
