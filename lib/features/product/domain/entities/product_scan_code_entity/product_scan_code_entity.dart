import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_scan_code_entity.freezed.dart';

/// A scanned (or typed) product QR/barcode.
///
/// Either one of our printed labels, `S{service}-P{product}-V{variant}`
/// (e.g. `S3-P125-V480`), which names its [variantId]; or an external
/// barcode the shop saved on a variant, which has to be looked up.
@freezed
abstract class ProductScanCodeEntity with _$ProductScanCodeEntity {
  const ProductScanCodeEntity._();

  const factory ProductScanCodeEntity({
    /// The code as scanned, trimmed.
    required String raw,

    /// The variant one of our labels names; `null` for external barcodes.
    int? variantId,
  }) = _ProductScanCodeEntity;

  factory ProductScanCodeEntity.parse(String value) {
    final raw = value.trim();
    final variantId = _label.firstMatch(raw)?.group(1);
    return ProductScanCodeEntity(
      raw: raw,
      variantId: variantId == null ? null : int.tryParse(variantId),
    );
  }

  /// Any case: a scanner types lowercase letters while Caps Lock is on.
  static final _label = RegExp(r'^S\d+-P\d+-V(\d+)$', caseSensitive: false);

  /// Whether the backend can look this code up: its URL takes no external
  /// code with a `.` or `/`.
  bool get isSupported => variantId != null || !raw.contains(RegExp('[./]'));
}
