import 'package:bookie_buddy_shared/core/features/booking/domain/entities/person_measurements_entity/person_measurements_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking_variant_entity.freezed.dart';

/// One product line of a booking request (create or update).
@freezed
abstract class BookingVariantEntity with _$BookingVariantEntity {
  const factory BookingVariantEntity({
    required int variantId,
    required int quantity,

    /// Line total (unit price × quantity × day multiplier).
    required int lineAmount,
    @Default([]) List<PersonMeasurementsEntity> peopleMeasurements,
    String? runningKilometers,
  }) = _BookingVariantEntity;
}
