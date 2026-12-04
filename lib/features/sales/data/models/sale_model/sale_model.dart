import 'package:bookie_buddy_web/features/sales/domain/entities/sale_entity/sale_entity.dart';
import 'package:bookie_buddy_web/utils/extensions/string_extensions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'sale_model.freezed.dart';
part 'sale_model.g.dart';

@freezed
abstract class SaleModel with _$SaleModel {
  @JsonSerializable(explicitToJson: true)
  const factory SaleModel({
    @JsonKey(name: 'id') required int id,
    @JsonKey(name: 'shop_sale_id') String? shopSaleId,
    @JsonKey(name: 'client_name') String? clientName,
    @JsonKey(name: 'client_phone_e164', readValue: SaleModel._readClientPhone)
    String? clientPhone,
    @JsonKey(name: 'total_amount') required int totalAmount,
    @JsonKey(name: 'paid_amount') required int paidAmount,
    @JsonKey(name: 'discount') required int discountAmount,
    @JsonKey(name: 'sale_date') required String saleDate,
    @JsonKey(name: 'created_at') required String createdAt,
    @JsonKey(name: 'products')
    required String products, // Changed from List<String> to String
    @JsonKey(name: 'staff_color', unknownEnumValue: null) String? staffColor, // Note: API sometimes returns "staff_col lor" with space - handled by fromJson
    @JsonKey(name: 'staff_name') String? staffName, // Added staff name field
  }) = _SaleModel;

  /// `client_phone_e164` when the backend sent it; older sales only have
  /// `client_phone` (national digits), which is converted to E.164 here so
  /// the rest of the app only ever sees one format.
  static Object? _readClientPhone(Map<dynamic, dynamic> json, String key) {
    final e164 = (json[key] as String?)?.trim();
    if (e164 != null && e164.isNotEmpty) return e164;
    return json['client_phone']?.toString().toE164OrNull();
  }

  factory SaleModel.fromJson(Map<String, dynamic> json) =>
      _$SaleModelFromJson(json);
}

extension SaleModelMapper on SaleModel {
  SaleEntity toEntity() => SaleEntity(
    id: id,
    shopSaleId: shopSaleId?.toDisplayInvoiceId,
    clientName: clientName,
    clientPhone: clientPhone,
    totalAmount: totalAmount,
    paidAmount: paidAmount,
    discountAmount: discountAmount,
    saleDate: saleDate,
    createdAt: createdAt,
    products: products,
    staffColor: staffColor,
    staffName: staffName,
  );
}
