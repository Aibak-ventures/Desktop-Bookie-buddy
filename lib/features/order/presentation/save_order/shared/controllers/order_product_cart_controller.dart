import 'package:bookie_buddy_shared/core/features/booking/domain/entities/person_measurements_entity/person_measurement_rules.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/person_measurements_entity/person_measurements_entity.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/controllers/order_form_section.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/helpers/order_product_rules.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_field_error.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/models/order_type.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_entity/product_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_selected_entity/product_selected_entity.dart';
import 'package:bookie_buddy_web/features/product/domain/entities/product_variant_entity/product_variant_entity.dart';
import 'package:material_ui/material_ui.dart';

/// The selected products of an order.
///
/// Mutations that can be refused (stock, invalid quantity/price) return an
/// error message instead of showing it — the widget decides how to display
/// it. `null` means the change was applied. Returned lines
/// ([OrderProductRules.isReturned], booking edit) can't be removed and their
/// quantity can only go down from what was returned; their price can change. Per-row UI state
/// (quantity text fields, inline price editing) belongs to the row widgets,
/// not here.
class OrderProductCartController extends ChangeNotifier
    implements OrderFormSection<List<ProductSelectedEntity>> {
  OrderProductCartController({required this.type});

  final OrderType type;

  /// Why a change to a returned line was refused.
  static const returnedError =
      'Returned items can only be decreased, not increased or removed';

  List<ProductSelectedEntity> _products = const [];
  List<ProductSelectedEntity> get products => _products;

  bool get isEmpty => _products.isEmpty;

  /// Returned quantity of each returned line, by [OrderProductRules.keyOf]:
  /// the most it can have.
  Map<int, int> _returnedQuantities = const {};

  /// Whether [product] can't go one higher: past its returned quantity, or
  /// past the stock where [type] checks it.
  bool isAtMaxQuantity(ProductSelectedEntity product) {
    final returned = _returnedQuantities[OrderProductRules.keyOf(product)];
    if (OrderProductRules.isReturned(product) && returned != null) {
      return product.quantity >= returned;
    }
    return !OrderProductRules.canHaveQuantity(
      type,
      product.quantity + 1,
      OrderProductRules.availableStockOf(product),
    );
  }

  /// Whether [quantity] is over what [product] was returned with.
  bool _exceedsReturned(ProductSelectedEntity product, int quantity) {
    if (!OrderProductRules.isReturned(product)) return false;
    final max = _returnedQuantities[OrderProductRules.keyOf(product)];
    return max != null && quantity > max;
  }

  /// Σ unit price × quantity (no day multiplier — booking applies that).
  int get productTotal => _products.totalAmount;

  @override
  List<ProductSelectedEntity> get values => _products;

  void prefill(List<ProductSelectedEntity> products) {
    _returnedQuantities = {
      for (final p in products)
        if (OrderProductRules.isReturned(p))
          OrderProductRules.keyOf(p): p.quantity,
    };
    _set(List.unmodifiable(products));
  }

  void clear() {
    _returnedQuantities = const {};
    _set(const []);
  }

  /// Adds [variant] as a new line, or one more of it if already in the cart.
  String? add(ProductEntity product, ProductVariantEntity variant) {
    final stock = variant.remainingStock ?? variant.stock;
    final index = _indexOfKey(variant.id);
    if (index != -1 && OrderProductRules.isReturned(_products[index])) {
      return returnedError;
    }
    if (index == -1) {
      if (!OrderProductRules.canHaveQuantity(type, 1, stock)) {
        return 'This item is out of stock';
      }
      _set([
        ..._products,
        OrderProductRules.newLine(
          product: product,
          variant: variant,
          type: type,
        ),
      ]);
      return null;
    }
    // Stock from the fresh result, not the line's older copy.
    return _addOneAt(index, stock: stock, fresh: variant);
  }

  String? increment(ProductSelectedEntity product) {
    final index = _indexOf(product);
    if (index == -1) return null;
    if (_exceedsReturned(product, _products[index].quantity + 1)) {
      return returnedError;
    }
    return _addOneAt(index, stock: OrderProductRules.availableStockOf(product));
  }

  /// One more of the line at [index], if [stock] allows it. The line then
  /// takes over the stock of [fresh], so its quantity can go as high.
  ///
  /// Not a line without known stock (a saved sale's): the shop's stock
  /// doesn't count the units that sale already has, so it would be too low.
  String? _addOneAt(
    int index, {
    required int stock,
    ProductVariantEntity? fresh,
  }) {
    final line = _products[index];
    final next = line.quantity + 1;
    if (!OrderProductRules.canHaveQuantity(type, next, stock)) {
      return 'Cannot add more. Available stock: $stock';
    }
    final updated = fresh != null && OrderProductRules.hasKnownStock(line)
        ? _withStockOf(fresh, line)
        : line;
    _replaceAt(index, updated.copyWith(quantity: next));
    return null;
  }

  /// One less; removes the line when it reaches zero.
  /// A returned line stops at 1 instead (it can't be removed).
  void decrement(ProductSelectedEntity product) {
    final index = _indexOf(product);
    if (index == -1) return;
    final current = _products[index];
    if (current.quantity > 1) {
      _replaceAt(index, current.copyWith(quantity: current.quantity - 1));
    } else {
      remove(product);
    }
  }

  String? setQuantity(ProductSelectedEntity product, int quantity) {
    if (quantity <= 0) return 'Quantity must be greater than 0';
    if (_exceedsReturned(product, quantity)) return returnedError;
    final stock = OrderProductRules.availableStockOf(product);
    if (!OrderProductRules.canHaveQuantity(type, quantity, stock)) {
      return 'Quantity cannot be greater than available stock ($stock)';
    }
    final index = _indexOf(product);
    if (index != -1) {
      _replaceAt(index, _products[index].copyWith(quantity: quantity));
    }
    return null;
  }

  String? setPrice(ProductSelectedEntity product, int price) {
    if (price < 0) return 'Please enter a valid product price';
    final index = _indexOf(product);
    if (index != -1)
      _replaceAt(index, _products[index].copyWith(amount: price));
    return null;
  }

  void remove(ProductSelectedEntity product) {
    if (OrderProductRules.isReturned(product)) return;
    final key = OrderProductRules.keyOf(product);
    _set([
      for (final p in _products)
        if (OrderProductRules.keyOf(p) != key) p,
    ]);
  }

  void setMeasurements(
    ProductSelectedEntity product,
    List<PersonMeasurementsEntity> peopleMeasurements,
  ) {
    final index = _indexOf(product);
    if (index == -1) return;
    _replaceAt(
      index,
      _products[index].copyWith(peopleMeasurements: peopleMeasurements),
    );
  }

  /// One person per unit: a line whose quantity is now lower than its
  /// people loses the trailing ones. Returns what was removed, to tell the
  /// user ("Dress (M): John, Mary; Gown: Person 3"), or `null`.
  ///
  /// Run when leaving the product list (to customize, or to save), not on
  /// every quantity change, so lowering and raising a quantity again keeps
  /// everyone (the old screens' `SelectedMeasurementsFit`).
  String? fitMeasurementsToQuantity() {
    final removed = <String>[];
    final fitted = <ProductSelectedEntity>[];
    for (final line in _products) {
      final people = line.peopleMeasurements;
      if (people.length <= line.quantity) {
        fitted.add(line);
        continue;
      }
      final names = [
        for (var i = line.quantity; i < people.length; i++)
          PersonMeasurementRules.displayName(people[i].name, i),
      ];
      removed.add('${OrderProductRules.labelOf(line)}: ${names.join(', ')}');
      fitted.add(
        line.copyWith(peopleMeasurements: people.limitedTo(line.quantity)),
      );
    }
    if (removed.isEmpty) return null;
    _set(fitted);
    return 'The quantity is lower than the number of people, so these '
        'measurements were removed. ${removed.join('; ')}';
  }

  /// A vehicle line's running kilometers (per line, like measurements).
  /// Cleared is stored as `''`, not `null`: when sent, `''` removes a saved
  /// value while `null` would keep it.
  void setRunningKilometers(ProductSelectedEntity product, String km) {
    final index = _indexOf(product);
    if (index == -1) return;
    _replaceAt(index, _products[index].copyWith(runningKilometers: km.trim()));
  }

  /// Refreshes stock on lines whose variant appears in [fresh] (e.g. after
  /// an availability check for new dates).
  void syncStock(List<ProductEntity> fresh) {
    final byId = {
      for (final product in fresh)
        for (final v in product.variants) v.id: v,
    };
    _set([
      for (final p in _products)
        if (byId[p.variant.variantId] case final v?) _withStockOf(v, p) else p,
    ]);
  }

  static ProductSelectedEntity _withStockOf(
    ProductVariantEntity fresh,
    ProductSelectedEntity line,
  ) => line.copyWith(
    variant: line.variant.copyWith(
      stock: fresh.stock,
      remainingStock: fresh.remainingStock,
    ),
  );

  /// Applies an availability check ([fresh], see [syncStock]) and returns
  /// the lines it found unavailable: less stock left than their quantity
  /// (see [OrderProductRules.exceedsStock]), or not returned at all. Lines
  /// without a variant id can't be checked, so they never are.
  List<ProductSelectedEntity> applyAvailability(List<ProductEntity> fresh) {
    final checked = {
      for (final product in fresh)
        for (final v in product.variants) v.id,
    };
    syncStock(fresh);
    return [
      for (final line in _products)
        if (line.variant.variantId case final id?)
          if (!checked.contains(id) ||
              OrderProductRules.exceedsStock(type, line))
            line,
    ];
  }

  /// The variant ids an availability check asks for (see
  /// [applyAvailability]).
  List<int> get variantIds => [
    for (final line in _products)
      if (line.variant.variantId case final id?) id,
  ];

  @override
  List<OrderFieldError> validate() => [
    if (_products.isEmpty)
      const OrderFieldError(
        field: OrderField.products,
        message: 'Select at least one product',
      ),
  ];

  int _indexOf(ProductSelectedEntity product) =>
      _indexOfKey(OrderProductRules.keyOf(product));

  int _indexOfKey(int key) =>
      _products.indexWhere((p) => OrderProductRules.keyOf(p) == key);

  void _replaceAt(int index, ProductSelectedEntity product) =>
      _set([..._products]..[index] = product);

  void _set(List<ProductSelectedEntity> products) {
    _products = List.unmodifiable(products);
    notifyListeners();
  }
}
