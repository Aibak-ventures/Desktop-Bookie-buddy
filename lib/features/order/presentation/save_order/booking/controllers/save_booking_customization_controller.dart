import 'package:bookie_buddy_shared/core/core/constants/enums/gender_type_enums.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/main_service_type_enums.dart';
import 'package:bookie_buddy_shared/core/core/constants/measurement_constants.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/measurement_value_entity/measurement_categories.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/measurement_value_entity/measurement_value_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/person_measurements_entity/person_measurement_rules.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/person_measurements_entity/person_measurements_entity.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/models/save_booking_measurement_field.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_product_cart_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/helpers/order_product_rules.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_selected_entity/product_selected_entity.dart';
import 'package:bookie_buddy_web/utils/extensions/string_extensions.dart';
import 'package:material_ui/material_ui.dart';

/// The customization view's state: which cart line is being customized and
/// its unsaved edits, written to [cart] on [save] (the old booking screen's
/// rules).
///
/// - Dresses and costumes get people's measurements: one person per unit. A
///   line of one unit (and at most one person) edits its one set straight
///   away; otherwise a people list leads to each person's form.
/// - Vehicles get their running kilometers.
class SaveBookingCustomizationController extends ChangeNotifier {
  SaveBookingCustomizationController({required this.cart}) {
    final first =
        lines.where((l) => !isCustomized(l)).firstOrNull ?? lines.firstOrNull;
    if (first != null) _open(first);
  }

  final OrderProductCartController cart;

  /// Vehicle lines: the running kilometers.
  final kilometers = TextEditingController();

  /// The open person's name (one of several people only).
  final personName = TextEditingController();

  /// A custom measurement's name, before it is added.
  final customName = TextEditingController();

  int? _selectedKey;
  List<SaveBookingMeasurementField> _fields = [];
  Map<String, TextEditingController> _controllers = {};
  List<MeasurementValueEntity> _saved = [];
  final List<SaveBookingMeasurementField> _custom = [];
  MeasurementCategory _category = MeasurementCategories.general;
  static const _defaultGender = GenderType.male;
  GenderType _gender = _defaultGender;
  List<PersonMeasurementsEntity> _people = [];
  int? _editingIndex;
  bool _singleMode = true;

  /// What the people list / the open form held when opened or last saved.
  String _peopleBaseline = '';
  String _formBaseline = '';

  /// The lines that can be customized, in cart order.
  List<ProductSelectedEntity> get lines => customizableIn(cart.products);

  /// Of [products], the dresses, costumes and vehicles.
  static List<ProductSelectedEntity> customizableIn(
    List<ProductSelectedEntity> products,
  ) => [
    for (final line in products)
      if (line.variant.mainServiceType.isCustomizableProductType) line,
  ];

  ProductSelectedEntity? get selected => _lineOf(_selectedKey);

  bool get isVehicle => selected?.variant.mainServiceType.isVehicle ?? false;

  GenderType get gender => _gender;
  MeasurementCategory get category => _category;
  List<PersonMeasurementsEntity> get people => List.unmodifiable(_people);

  /// Whether a person's form is open (else the people list shows).
  bool get isEditingPerson => _editingIndex != null;

  /// The form shows a name field only for one of several people.
  bool get showsNameField => isEditingPerson && !_singleMode;

  /// Whether the people list shows (a line of several units, no form open).
  bool get showsPeopleList =>
      selected != null && !isVehicle && !_singleMode && !isEditingPerson;

  /// The measurement inputs shown, and saved, for [category] and [gender].
  List<SaveBookingMeasurementField> get visibleFields => _category.isGeneral
      ? [
          for (final field in _fields)
            if (field.isShownFor(_gender)) field,
        ]
      : _fields;

  /// Whether [line] already has its customization (a measurement or a
  /// running km).
  static bool isCustomized(ProductSelectedEntity line) =>
      line.variant.mainServiceType.isVehicle
      ? (line.runningKilometers ?? '').isNotEmpty
      : line.peopleMeasurements.isNotEmpty;

  /// Something typed and not saved yet.
  bool get isDirty {
    final line = selected;
    if (line == null) return false;
    if (isVehicle) {
      return kilometers.text.trim() != (line.runningKilometers ?? '');
    }
    if (_singleMode) return isFormDirty;
    return isFormDirty || _people.fingerprint != _peopleBaseline;
  }

  /// The open person's form differs from when it was opened.
  bool get isFormDirty =>
      isEditingPerson && [_formPerson()].fingerprint != _formBaseline;

  // ── Choosing a line ────────────────────────────────────────────────────

  /// Opens [line] (check [isDirty] first: its edits are dropped).
  void select(ProductSelectedEntity line) {
    _open(line);
    notifyListeners();
  }

  /// Opens the line after the current one; `false` when it was the last.
  bool selectNext() {
    final all = lines;
    final index = all.indexWhere((l) => _keyOf(l) == _selectedKey);
    if (index < 0 || index + 1 >= all.length) return false;
    select(all[index + 1]);
    return true;
  }

  // ── People ─────────────────────────────────────────────────────────────

  void setGender(GenderType gender) {
    _gender = gender;
    notifyListeners();
  }

  void setCategory(MeasurementCategory category) {
    _category = category;
    _rebuildFields();
    notifyListeners();
  }

  void editPerson(int index) {
    _openPerson(index, _people[index].measurements);
    notifyListeners();
  }

  /// Adds the next "Person N" (skipping names in use) and opens their form.
  void addPerson() {
    final taken = _namesExcept(-1);
    var n = _people.length;
    while (taken.contains(MeasurementConstants.personNameAt(n).toLowerCase())) {
      n++;
    }
    _people = [
      ..._people,
      PersonMeasurementsEntity(name: MeasurementConstants.personNameAt(n)),
    ];
    _openPerson(_people.length - 1, const []);
    notifyListeners();
  }

  void deletePerson(int index) {
    _people = [..._people]..removeAt(index);
    notifyListeners();
  }

  /// Back to the people list, keeping the form's values (validate first).
  void donePerson() {
    final index = _editingIndex;
    if (index == null) return;
    _people = [..._people]..[index] = _formPerson();
    _editingIndex = null;
    notifyListeners();
  }

  /// Back to the people list, dropping the form's values.
  void backToList() {
    _editingIndex = null;
    notifyListeners();
  }

  /// Why [value] can't be the open person's name, or `null`.
  String? validateName(String? value) {
    final name = value?.trim() ?? '';
    if (name.isEmpty) return 'Enter a name';
    if (_namesExcept(_editingIndex ?? -1).contains(name.toLowerCase())) {
      return 'This name is already used';
    }
    return null;
  }

  /// Adds the measurement typed in [customName]; returns why it can't be.
  String? addCustomMeasurement() {
    final name = customName.text.trim();
    if (name.isEmpty) return 'Enter a measurement name';
    final key = name.toLowerCase().replaceAll(RegExp(r'\s+'), '_');
    if (MeasurementCategories.allFieldKeys.contains(key) ||
        _fields.any((f) => f.key == key)) {
      return 'This measurement already exists';
    }
    _custom.add(
      SaveBookingMeasurementField(
        name: name.capitalizeFirstLetter(),
        key: key,
        gender: GenderType.unisex,
        controller: _controllerFor(key),
      ),
    );
    _rebuildFields();
    customName.clear();
    notifyListeners();
    return null;
  }

  // ── Saving ─────────────────────────────────────────────────────────────

  /// Writes the open line's edits to the cart (validate the form first). A
  /// person without measurements isn't kept, so a line with none stays
  /// "Add".
  void save() {
    final line = selected;
    if (line == null) return;
    if (isVehicle) {
      cart.setRunningKilometers(line, kilometers.text);
      notifyListeners();
      return;
    }
    final List<PersonMeasurementsEntity> saved;
    if (_singleMode) {
      saved = isEditingPerson
          ? [_formPerson()].withoutEmptyPeople()
          : _people.withoutEmptyPeople();
    } else {
      final all = [..._people];
      if (_editingIndex case final index?) all[index] = _formPerson();
      saved = all.withoutEmptyPeople();
    }
    cart.setMeasurements(line, saved);
    _peopleBaseline = saved.fingerprint;
    if (isEditingPerson) _formBaseline = [_formPerson()].fingerprint;
    if (!_singleMode) {
      _people = saved.isEmpty
          ? [const PersonMeasurementsEntity(name: '')]
          : saved;
      _editingIndex = null;
    }
    notifyListeners();
  }

  @override
  void dispose() {
    kilometers.dispose();
    personName.dispose();
    customName.dispose();
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  // ── Helpers ────────────────────────────────────────────────────────────

  static int _keyOf(ProductSelectedEntity line) =>
      OrderProductRules.keyOf(line);

  ProductSelectedEntity? _lineOf(int? key) =>
      key == null ? null : lines.where((l) => _keyOf(l) == key).firstOrNull;

  void _open(ProductSelectedEntity line) {
    _selectedKey = _keyOf(line);
    if (line.variant.mainServiceType.isVehicle) {
      kilometers.text = line.runningKilometers ?? '';
      _editingIndex = null;
      _replaceFields(const []);
      return;
    }
    final saved = line.peopleMeasurements;
    _singleMode = PersonMeasurementRules.usesSinglePersonForm(
      saved.length,
      line.quantity,
    );
    if (_singleMode) {
      _people = saved;
      _openPerson(0, saved.isEmpty ? const [] : saved.first.measurements);
    } else {
      _people = saved.isEmpty
          ? [const PersonMeasurementsEntity(name: '')]
          : saved;
      _editingIndex = null;
      personName.clear();
      _replaceFields(const []);
      _formBaseline = '';
    }
    _peopleBaseline = _people.fingerprint;
  }

  /// Fills the form with person [index]'s [measurements] and opens it.
  void _openPerson(int index, List<MeasurementValueEntity> measurements) {
    _editingIndex = index;
    personName.text = !_singleMode && index < _people.length
        ? PersonMeasurementRules.displayName(_people[index].name, index)
        : '';
    _replaceFields(measurements);
    _formBaseline = [_formPerson()].fingerprint;
  }

  /// New inputs for [measurements]; the gender follows theirs when they
  /// agree on one.
  void _replaceFields(List<MeasurementValueEntity> measurements) {
    // A focused field still listens to its controller until it is rebuilt,
    // so the old ones go after the frame.
    final old = _controllers.values.toList();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      for (final controller in old) {
        controller.dispose();
      }
    });
    _controllers = {
      for (final m in measurements) m.key: TextEditingController(text: m.value),
    };
    _saved = measurements;
    _custom.clear();
    _category = MeasurementCategories.infer(measurements.map((m) => m.key));
    _rebuildFields();
    final genders = {
      for (final m in measurements)
        if (m.gender != GenderType.unisex) m.gender,
    };
    _gender = measurements.isEmpty
        ? _defaultGender
        : genders.length == 1
        ? genders.first ?? GenderType.unisex
        : GenderType.unisex;
  }

  /// The form's values as a person. Only one of several people takes the
  /// typed name; a lone person keeps theirs.
  PersonMeasurementsEntity _formPerson() {
    final index = _editingIndex ?? 0;
    final existingName = index < _people.length ? _people[index].name : '';
    return PersonMeasurementsEntity(
      name: showsNameField ? personName.text.trim() : existingName,
      measurements: [
        for (final field in visibleFields)
          if (field.value case final value?) value,
      ],
    );
  }

  TextEditingController _controllerFor(String key) =>
      _controllers.putIfAbsent(key, TextEditingController.new);

  void _rebuildFields() {
    _fields = SaveBookingMeasurementField.forCategory(
      _category,
      saved: _saved,
      custom: _custom,
      controllerFor: _controllerFor,
    );
  }

  Set<String> _namesExcept(int index) => {
    for (final (i, p) in _people.indexed)
      if (i != index)
        PersonMeasurementRules.displayName(p.name, i).toLowerCase(),
  };
}
