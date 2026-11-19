import 'package:bookie_buddy_shared/core/core/constants/enums/main_service_type_enums.dart';
import 'package:bookie_buddy_shared/core/features/service/domain/entities/service_entity/service_entity.dart';
import 'package:bookie_buddy_web/utils/extensions/number_extensions.dart';
import 'package:material_ui/material_ui.dart';

/// The product search filter of the order forms: a service, what the query
/// matches ("search by"), and an optional price range.
class OrderProductFilter {
  const OrderProductFilter({
    this.service,
    this.searchTypeIndex = 0,
    this.priceRange,
    this.maxPrice = defaultMaxPrice,
  });

  /// The price slider's upper bound until products show higher prices.
  static const defaultMaxPrice = 50000.0;

  /// Only this service's products; null for all.
  final ServiceEntity? service;

  /// Index into [searchTypes].
  final int searchTypeIndex;

  /// Only products priced in this range; null when the price filter is off.
  final RangeValues? priceRange;

  /// The price slider's upper bound.
  final double maxPrice;

  MainServiceType? get _serviceType => service?.mainServiceType;

  /// The "search by" labels; the last two depend on the service.
  List<String> get searchTypes => searchTypesFor(_serviceType);

  static List<String> searchTypesFor(MainServiceType? type) => [
    'Name',
    type.categoryFieldLabel,
    if (type == null) 'Model' else type.secondaryAttributeLabel ?? 'Color',
    if (type.isMultiVariantProductType) type.variantAttributeLabel else 'Color',
  ];

  /// The API search type for [searchTypeIndex].
  String get apiSearchType => switch (searchTypeIndex) {
    1 => 'category',
    2 => 'model',
    // Dresses and costumes have sizes in that slot instead of colours.
    3 when _serviceType.isDressType => 'size',
    3 => 'color',
    _ => 'name',
  };

  /// What the search field shows at its end: every applied part — the
  /// service, the search type (when not by name) and the price range —
  /// e.g. "Bridal | Color | ₹500 – ₹2,000"; null when nothing is applied.
  String? get label {
    final range = priceRange;
    final parts = [
      ?service?.name,
      if (searchTypeIndex > 0 && searchTypeIndex < searchTypes.length)
        searchTypes[searchTypeIndex],
      if (range != null)
        '${range.start.toCurrency()} - ${range.end.toCurrency()}',
    ];
    return parts.isEmpty ? null : parts.join(' | ');
  }
}
