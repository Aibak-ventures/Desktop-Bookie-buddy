import 'package:bookie_buddy_shared/core/core/constants/enums/booking_status_enums.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_variant_conflict_entity.freezed.dart';

/// A booking holding a variant on the dates an availability check asked for.
@freezed
abstract class ProductVariantConflictEntity
    with _$ProductVariantConflictEntity {
  const factory ProductVariantConflictEntity({
    required int bookingId,

    /// The invoice id shown to the user, e.g. "#BK0045".
    String? invoiceId,
    DateTime? pickupAt,
    DateTime? returnAt,

    /// The return plus the cooling period: when the variant is free again.
    DateTime? blockedUntil,
    @Default(0) int quantity,
    DeliveryStatus? deliveryStatus,
    String? clientName,
  }) = _ProductVariantConflictEntity;
}
