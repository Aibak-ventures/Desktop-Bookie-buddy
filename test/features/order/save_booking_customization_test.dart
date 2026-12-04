import 'package:bookie_buddy_shared/core/core/constants/enums/gender_type_enums.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/main_service_type_enums.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/measurement_value_entity/measurement_categories.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/measurement_value_entity/measurement_value_entity.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/measurement_value_entity/standard_measurement_fields.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/person_measurements_entity/person_measurements_entity.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/controllers/save_booking_customization_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/booking/widgets/save_booking_customization_view.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_product_cart_controller.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_type.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_entity/product_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_variant_entity/product_variant_entity.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

ProductEntity _product(int id, MainServiceType type) => ProductEntity(
  id: id,
  name: type.name,
  description: null,
  price: 100,
  mainServiceType: type,
  variants: const [],
);

ProductVariantEntity _variant(int id) =>
    ProductVariantEntity(id: id, attribute: 'M', stock: 9);

const _person = PersonMeasurementsEntity(
  name: 'Afnan',
  measurements: [
    MeasurementValueEntity(name: 'Waist', key: 'waist', value: '32'),
  ],
);

/// A dress (10), a jewel (11, not customizable) and a car (12).
OrderProductCartController _cart() =>
    OrderProductCartController(type: OrderType.booking)
      ..add(_product(1, MainServiceType.dress), _variant(10))
      ..add(_product(2, MainServiceType.jewellery), _variant(11))
      ..add(_product(3, MainServiceType.vehicle), _variant(12));

void main() {
  group('SaveBookingCustomizationController', () {
    late OrderProductCartController cart;
    late SaveBookingCustomizationController customization;

    setUp(() {
      cart = _cart();
      customization = SaveBookingCustomizationController(cart: cart);
    });
    tearDown(() {
      customization.dispose();
      cart.dispose();
    });

    test('lists dresses, costumes and vehicles; opens the first', () {
      expect(customization.lines.map((l) => l.variant.variantId), [10, 12]);
      expect(customization.selected?.variant.variantId, 10);
      expect(customization.isEditingPerson, isTrue, reason: 'one unit');
      expect(customization.showsNameField, isFalse);
    });

    test('a one-unit line saves its form as one person', () {
      final waist = customization.visibleFields
          .where((f) => f.key == StandardMeasurementFields.all.last.key)
          .first;
      waist.controller.text = '30';
      expect(customization.isDirty, isTrue);

      customization.save();
      expect(customization.isDirty, isFalse);
      final saved = cart.products.first.peopleMeasurements;
      expect(saved.single.measurements.single.value, '30');
    });

    test('nothing typed saves no person', () {
      customization.save();
      expect(cart.products.first.peopleMeasurements, isEmpty);
    });

    test('a vehicle saves its running km on the line', () {
      customization.select(cart.products.last);
      expect(customization.isVehicle, isTrue);
      customization.kilometers.text = '1200';
      expect(customization.isDirty, isTrue);
      customization.save();
      expect(cart.products.last.runningKilometers, '1200');
      expect(
        SaveBookingCustomizationController.isCustomized(cart.products.last),
        isTrue,
      );
      expect(customization.selectNext(), isFalse, reason: 'last line');
    });

    test('several units: people list, add, name check, save', () {
      cart.setQuantity(cart.products.first, 2);
      customization.select(cart.products.first);
      expect(customization.showsPeopleList, isTrue);

      customization.addPerson();
      expect(customization.showsNameField, isTrue);
      expect(customization.personName.text, 'Person 2');
      customization.personName.text = 'Ravi';
      customization.visibleFields.first.controller.text = '40';
      customization.donePerson();
      expect(customization.showsPeopleList, isTrue);

      customization.editPerson(1);
      expect(customization.validateName('ravi '), isNull, reason: 'own name');
      customization.backToList();
      customization.save();
      final saved = cart.products.first.peopleMeasurements;
      expect(saved.map((p) => p.name), ['Ravi'], reason: 'empty one dropped');
    });

    test('a category shows its fields and keeps shared values', () {
      expect(customization.category, MeasurementCategories.general);

      customization.setCategory(MeasurementCategories.shirt);
      expect(
        customization.visibleFields.map((f) => f.key),
        MeasurementCategories.shirt.fields.map((f) => f.key),
      );
      customization.visibleFields
              .firstWhere((f) => f.key == StandardMeasurementFields.seat.key)
              .controller
              .text =
          '42';

      customization.setCategory(MeasurementCategories.pant);
      final seat = customization.visibleFields.firstWhere(
        (f) => f.key == StandardMeasurementFields.seat.key,
      );
      expect(seat.controller.text, '42');
      customization.visibleFields
              .firstWhere((f) => f.key == StandardMeasurementFields.kage.key)
              .controller
              .text =
          '19';

      customization.save();
      final saved = cart.products.first.peopleMeasurements.single;
      expect(saved.measurements.map((m) => m.key), ['seat', 'kage']);

      customization.select(cart.products.last);
      customization.select(cart.products.first);
      expect(customization.category, MeasurementCategories.pant);
    });

    test('saved values outside the category stay and are saved', () {
      cart.setMeasurements(cart.products.first, const [_person]);
      customization.select(cart.products.first);
      customization.setCategory(MeasurementCategories.shirt);
      expect(customization.visibleFields.map((f) => f.key), contains('waist'));
      customization.save();
      expect(
        cart.products.first.peopleMeasurements.single.measurements.single.key,
        'waist',
      );
    });

    test('custom names cannot reuse any category field', () {
      customization.customName.text = 'Suit  length';
      expect(customization.addCustomMeasurement(), isNotNull);
      customization.customName.text = 'Hip  round';
      expect(customization.addCustomMeasurement(), isNull);
      expect(customization.visibleFields.last.key, 'hip_round');
    });

    test('the gender follows the saved measurements', () {
      cart.setMeasurements(cart.products.first, const [
        PersonMeasurementsEntity(
          name: '',
          measurements: [
            MeasurementValueEntity(
              name: 'Top Round',
              key: 'top_round',
              value: '34',
              gender: GenderType.female,
            ),
          ],
        ),
      ]);
      customization.select(cart.products.first);
      expect(customization.gender, GenderType.female);

      cart.setQuantity(cart.products.first, 2);
      customization.select(cart.products.first);
      customization.addPerson();
      expect(customization.gender, GenderType.male, reason: 'empty person');
    });

    test('custom measurements: added once', () {
      customization.customName.text = 'Hip width';
      expect(customization.addCustomMeasurement(), isNull);
      expect(customization.visibleFields.last.key, 'hip_width');
      customization.customName.text = 'hip width';
      expect(
        customization.addCustomMeasurement(),
        'This measurement already exists',
      );
    });
  });

  test('cart: measurements are fitted to a lowered quantity', () {
    final cart = _cart();
    addTearDown(cart.dispose);
    final dress = cart.products.first;
    cart
      ..setQuantity(dress, 2)
      ..setMeasurements(cart.products.first, [
        _person,
        _person.copyWith(name: 'Ravi'),
      ]);
    expect(cart.fitMeasurementsToQuantity(), isNull, reason: 'they fit');

    cart.setQuantity(cart.products.first, 1);
    final message = cart.fitMeasurementsToQuantity();
    expect(message, contains('dress (M): Ravi'));
    expect(cart.products.first.peopleMeasurements.single.name, 'Afnan');
  });

  testWidgets('the view lists the lines and saves a vehicle km', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final cart = _cart();
    addTearDown(cart.dispose);
    var closed = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SaveBookingCustomizationView(
            cart: cart,
            onBack: () => closed = true,
          ),
        ),
      ),
    );
    expect(find.text('Add Customization'), findsOneWidget);
    expect(find.text('vehicle'), findsOneWidget);
    expect(find.text('jewellery'), findsNothing);

    await tester.tap(find.text('vehicle'));
    await tester.pump();
    await tester.enterText(find.byType(TextFormField).first, '900');
    await tester.tap(find.text('Save & Next'));
    await tester.pump();
    expect(cart.products.last.runningKilometers, '900');
    expect(closed, isTrue, reason: 'last line: back to the products');
  });
}
