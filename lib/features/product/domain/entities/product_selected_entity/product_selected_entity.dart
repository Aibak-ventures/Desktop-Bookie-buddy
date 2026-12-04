import 'package:bookie_buddy_shared/core/core/constants/enums/main_service_type_enums.dart';
import 'package:bookie_buddy_shared/core/features/booking/domain/entities/person_measurements_entity/person_measurements_entity.dart';
import 'package:bookie_buddy_shared/core/features/product/domain/entities/product_info_entity/product_info_entity.dart';
import 'package:bookie_buddy_web/utils/extensions/list_extensions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_selected_entity.freezed.dart';

@freezed
abstract class ProductSelectedEntity with _$ProductSelectedEntity {
  const factory ProductSelectedEntity({
    required ProductInfoEntity variant,
    required int amount,

    /// Who the measurements were taken for: one entry per person, up to
    /// [quantity]. A single unnamed entry is the plain, one-set case.
    @Default([]) List<PersonMeasurementsEntity> peopleMeasurements,
    required int quantity,
    String? runningKilometers,
  }) = _ProductSelectedEntity;
}

extension ProductSelectedListX on List<ProductSelectedEntity> {
  /// Σ unit price × quantity (no rental-day multiplier).
  int get totalAmount => sum((p) => p.amount * p.quantity);

  /// True when any selected product's service type satisfies [test], e.g.
  /// `products.hasServiceType((t) => t.isVehicle)`. Products with no service
  /// type never match.
  bool hasServiceType(bool Function(MainServiceType type) test) => any((p) {
    final type = p.variant.mainServiceType;
    return type != null && test(type);
  });
}
