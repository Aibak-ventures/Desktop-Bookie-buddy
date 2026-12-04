import 'package:bookie_buddy_shared/core/core/constants/enums/gender_type_enums.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/measurement_value_entity/measurement_categories.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/person_measurements_entity/person_measurement_rules.dart';
import 'package:bookie_buddy_web/core/common/widgets/custom_filter_chip.dart';
import 'package:bookie_buddy_web/core/common/widgets/custom_textfield.dart';
import 'package:bookie_buddy_web/core/common/widgets/person_measurement_widgets.dart';
import 'package:bookie_buddy_web/core/theme/app_colors.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_customization_controller.dart';
import 'package:bookie_buddy_web/utils/app_input_validators.dart';
import 'package:bookie_buddy_web/utils/extensions/context_extensions.dart';
import 'package:bookie_buddy_web/utils/extensions/string_extensions.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// The right side of the customization view for the open line: running
/// kilometers for a vehicle, the people list, or a person's measurements
/// (copied from the old booking screen). Inputs are validated by the
/// view's form.
class SaveBookingCustomizationEditor extends StatelessWidget {
  const SaveBookingCustomizationEditor({
    required this.customization,
    required this.onDonePerson,
    required this.onBackToList,
    super.key,
  });

  final SaveBookingCustomizationController customization;

  /// Validates and keeps the open person, back to the list.
  final VoidCallback onDonePerson;

  /// Back to the list, asking before dropping the open person's changes.
  final VoidCallback onBackToList;

  @override
  Widget build(BuildContext context) {
    if (customization.selected == null) {
      return Center(
        child: Text(
          'No products to customize',
          style: TextStyle(color: Colors.grey.shade600),
        ),
      );
    }
    if (customization.isVehicle) {
      return _KilometersEditor(customization: customization);
    }
    if (customization.showsPeopleList) {
      return _PeopleList(customization: customization);
    }
    return _MeasurementsForm(
      customization: customization,
      onDonePerson: onDonePerson,
      onBackToList: onBackToList,
    );
  }
}

/// The grey rounded card the editor's groups sit in.
class _Card extends StatelessWidget {
  const _Card({required this.child, this.width});

  final Widget child;
  final double? width;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    width: width,
    decoration: BoxDecoration(
      color: AppColors.offWhite,
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: Colors.grey.shade200),
    ),
    child: child,
  );
}

/// The icon + title row at the top of an editor.
class _EditorTitle extends StatelessWidget {
  const _EditorTitle({required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) => _Card(
    child: Row(
      spacing: 12,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.purpleSoft.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Icon(icon, color: AppColors.purpleSoft, size: 18),
        ),
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.charcoal,
          ),
        ),
      ],
    ),
  );
}

/// A vehicle line's running kilometers (the old mobile "More Details").
class _KilometersEditor extends StatelessWidget {
  const _KilometersEditor({required this.customization});

  final SaveBookingCustomizationController customization;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.all(20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _EditorTitle(icon: Icons.speed, title: 'Vehicle details'),
        const SizedBox(height: 20),
        _Card(
          child: Row(
            spacing: 12,
            children: [
              const Expanded(
                flex: 2,
                child: Text(
                  'Running kilometers',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                    color: AppColors.charcoal,
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: CustomTextField(
                  controller: customization.kilometers,
                  hintText: 'Eg: 1000 or 2800',
                  keyboardType: TextInputType.number,
                  textInputFormatter: [FilteringTextInputFormatter.digitsOnly],
                  suffixText: 'Km',
                  autofocus: true,
                  validator: (value) => AppInputValidators.basicText(
                    value,
                    isRequired: false,
                    fieldName: 'Running kilometers',
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

/// The people of a line of several units (copied from the old
/// `PersonMeasurementsPanel`): one card per person, add up to the quantity.
class _PeopleList extends StatelessWidget {
  const _PeopleList({required this.customization});

  final SaveBookingCustomizationController customization;

  @override
  Widget build(BuildContext context) {
    final people = customization.people;
    final capacity = PersonMeasurementRules.capacity(
      people.length,
      customization.selected!.quantity,
    );
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _CapacityHeader(count: people.length, max: capacity),
          const SizedBox(height: 16),
          for (final (i, person) in people.indexed)
            _PersonCard(
              name: PersonMeasurementRules.displayName(person.name, i),
              measurementCount: person.measurements.length,
              onTap: () => customization.editPerson(i),
              onDelete: people.length > 1
                  ? () => customization.deletePerson(i)
                  : null,
            ),
          if (people.length < capacity)
            OutlinedButton.icon(
              onPressed: customization.addPerson,
              icon: const Icon(Icons.person_add_alt_1_outlined),
              label: const Text('Add person'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.purple,
                side: const BorderSide(color: AppColors.purple),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            )
          else
            Center(
              child: Text(
                'All $capacity units have a person',
                style: TextStyle(fontSize: 13, color: AppColors.grey600),
              ),
            ),
          const SizedBox(height: 12),
          Text(
            'Each person gets their own set of measurements. '
            'People without any measurement are not saved.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: AppColors.grey600),
          ),
        ],
      ),
    );
  }
}

/// "People — 2 of 5" with a progress bar.
class _CapacityHeader extends StatelessWidget {
  const _CapacityHeader({required this.count, required this.max});

  final int count;
  final int max;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: AppColors.purpleLightShade,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                'People',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
            ),
            Text(
              '$count of $max',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.purple,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: max == 0 ? 0 : count / max,
            minHeight: 6,
            backgroundColor: Colors.white,
            color: AppColors.purple,
          ),
        ),
      ],
    ),
  );
}

class _PersonCard extends StatelessWidget {
  const _PersonCard({
    required this.name,
    required this.measurementCount,
    required this.onTap,
    required this.onDelete,
  });

  final String name;
  final int measurementCount;
  final VoidCallback onTap;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade300),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 4, 10),
          child: Row(
            children: [
              PersonAvatar(name: name),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      measurementCount == 0
                          ? 'No measurements yet'
                          : PersonMeasurementRules.countLabel(measurementCount),
                      style: TextStyle(
                        fontSize: 12,
                        color: measurementCount == 0
                            ? AppColors.orangeVivid
                            : AppColors.grey600,
                      ),
                    ),
                  ],
                ),
              ),
              if (onDelete != null)
                IconButton(
                  tooltip: 'Remove',
                  icon: const Icon(
                    Icons.delete_outline,
                    color: AppColors.redTomato,
                  ),
                  onPressed: onDelete,
                ),
              Icon(Icons.chevron_right, color: Colors.grey.shade400),
              const SizedBox(width: 4),
            ],
          ),
        ),
      ),
    ),
  );
}

/// A person's measurements: (one of several) their name, the gender the
/// fields are shown for, the fields, and "Add Custom Measurement".
class _MeasurementsForm extends StatelessWidget {
  const _MeasurementsForm({
    required this.customization,
    required this.onDonePerson,
    required this.onBackToList,
  });

  final SaveBookingCustomizationController customization;
  final VoidCallback onDonePerson;
  final VoidCallback onBackToList;

  static const _labelStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.charcoal,
  );

  void _addCustom(BuildContext context) {
    final error = customization.addCustomMeasurement();
    if (error != null) context.showSnackBar(error, isError: true);
  }

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.all(20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _EditorTitle(icon: Icons.design_services, title: 'Customization'),
        const SizedBox(height: 20),
        if (customization.showsNameField) ...[
          _Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.person_outline,
                      color: AppColors.purpleSoft,
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text('Whose measurements?', style: _labelStyle),
                    ),
                    TextButton.icon(
                      onPressed: onBackToList,
                      icon: const Icon(Icons.arrow_back, size: 16),
                      label: const Text('Back to people'),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton.icon(
                      onPressed: onDonePerson,
                      icon: const Icon(Icons.check, size: 16),
                      label: const Text('Done'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                CustomTextField(
                  controller: customization.personName,
                  hintText: 'Person name',
                  textCapitalization: TextCapitalization.words,
                  validator: customization.validateName,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
        _Card(
          width: .infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              const Text('Category', style: _labelStyle),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final category in MeasurementCategories.all)
                    CustomFilterChip(
                      size: CustomFilterChipSize.large,
                      label: category.name,
                      isSelected: category.key == customization.category.key,
                      onTap: () => customization.setCategory(category),
                    ),
                ],
              ),
            ],
          ),
        ),
        if (customization.category.isGeneral) ...[
          const SizedBox(height: 20),
          _Card(
            child: Row(
              spacing: 16,
              children: [
                const Text('Measurement for:', style: _labelStyle),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: DropdownButton<GenderType>(
                      value: customization.gender,
                      isExpanded: true,
                      underline: const SizedBox(),
                      items: [
                        for (final gender in GenderType.values)
                          DropdownMenuItem(
                            value: gender,
                            child: Text(
                              gender.name.capitalizeFirstLetter(),
                              style: const TextStyle(fontSize: 13),
                            ),
                          ),
                      ],
                      onChanged: (gender) {
                        if (gender != null) customization.setGender(gender);
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 20),
        const Text(
          'Measurements',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.charcoal,
          ),
        ),
        const SizedBox(height: 12),
        for (final field in customization.visibleFields)
          Container(
            // A new person's fields are new controllers: rebuild the inputs.
            key: ObjectKey(field.controller),
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Row(
              spacing: 12,
              children: [
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        field.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                          color: AppColors.charcoal,
                        ),
                      ),
                      if (field.description.isNotEmpty)
                        Text(
                          field.description,
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey.shade600,
                          ),
                        ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: CustomTextField(
                    controller: field.controller,
                    hintText: 'e.g., 32 inches',
                    validator: (value) => AppInputValidators.basicText(
                      value,
                      isRequired: false,
                      fieldName: field.name,
                    ),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 24),
        _Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Add Custom Measurement', style: _labelStyle),
              const SizedBox(height: 12),
              Row(
                spacing: 12,
                children: [
                  Expanded(
                    child: CustomTextField(
                      controller: customization.customName,
                      hintText: 'e.g., Shoulder Width',
                      validator: (_) => null,
                      onFieldSubmit: (_) => _addCustom(context),
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => _addCustom(context),
                    icon: const Icon(Icons.add, size: 16),
                    label: const Text('Add'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
