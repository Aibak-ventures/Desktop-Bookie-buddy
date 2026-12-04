import 'package:bookie_buddy_shared/core/core/common/models/applied_tax_model/applied_tax_model.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/main_service_type_enums.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/payment_method_enums.dart';
import 'package:bookie_buddy_shared/core/features/sales/domain/entities/sale_details_entity/sale_details_entity.dart';
import 'package:bookie_buddy_shared/core/features/sales/domain/entities/sale_payment_entity/sale_payment_entity.dart';
import 'package:bookie_buddy_web/features/client/data/models/client_model/client_model.dart';
import 'package:bookie_buddy_web/features/product/data/models/product_attributes_model/product_attributes_model.dart';
import 'package:bookie_buddy_web/utils/extensions/string_extensions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'sale_details_model.freezed.dart';
part 'sale_details_model.g.dart';

@freezed
abstract class SaleDetailsModel with _$SaleDetailsModel {
  const factory SaleDetailsModel({
    required int id,
    @JsonKey(name: 'client') ClientModel? client,
    @JsonKey(
      name: 'client_phone_e164',
      readValue: SaleDetailsModel._readClientPhone,
    )
    String? clientPhone,
    @JsonKey(name: 'address', defaultValue: '') required String address,
    @JsonKey(name: 'description') required String description,
    @JsonKey(name: 'sale_date') required String saleDate,
    @JsonKey(name: 'created_at', defaultValue: '') required String createdAt,
    // The sale-details endpoint sends both `total_amount` (pre-discount)
    // and `total_amount_after_discount` — this entity's `totalAmount` is
    // meant to be what's actually payable, so it has to read the latter
    // (mirrors mobile; the sales *list* endpoint's `SaleModel` has no such
    // split and correctly keeps reading plain `total_amount`).
    @JsonKey(name: 'total_amount_after_discount') required int totalAmount,
    @JsonKey(name: 'discount') required int discountAmount,
    @JsonKey(name: 'paid_amount') required int paidAmount,
    @JsonKey(name: 'items_subtotal', defaultValue: 0) required int productTotal,
    @JsonKey(name: 'shop_sale_id', defaultValue: '') required String invoiceId,
    @JsonKey(name: 'balance_due') required int balanceDueAmount,
    @JsonKey(name: 'items') required List<ProductSaleInfoModel> products,
    @JsonKey(name: 'staff_id') int? staffId,
    @JsonKey(name: 'staff_name') String? staffName,
    @JsonKey(name: 'payments')
    @Default([])
    List<SaleDetailsPaymentHistoryModel> paymentHistory,
    // Same `tax` shape as booking/custom work; modeled as a list so a future
    // multi-tax API response needs no changes beyond
    // AppliedTaxModel.listFromJson.
    @JsonKey(name: 'tax', fromJson: AppliedTaxModel.listFromJson)
    @Default([])
    List<AppliedTaxModel> appliedTaxes,
  }) = _SaleDetailsModel;

  /// `client_phone_e164` when the backend sent it; older sales only have
  /// `client_phone` (national digits), which is converted to E.164 here so
  /// the rest of the app only ever sees one format.
  static Object? _readClientPhone(Map<dynamic, dynamic> json, String key) {
    final e164 = (json[key] as String?)?.trim();
    if (e164 != null && e164.isNotEmpty) return e164;
    return json['client_phone']?.toString().toE164OrNull();
  }

  factory SaleDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$SaleDetailsModelFromJson(json);
}

@freezed
abstract class SaleDetailsPaymentHistoryModel
    with _$SaleDetailsPaymentHistoryModel {
  const factory SaleDetailsPaymentHistoryModel({
    @JsonKey(name: 'id') required int id,
    @JsonKey(name: 'amount', defaultValue: 0) required int amount,
    @JsonKey(name: 'account_name') String? accountName,
    @JsonKey(name: 'account_id') int? accountId,
    @JsonKey(name: 'date', defaultValue: '') required String date,
    @JsonKey(
      name: 'method',
      fromJson: PaymentMethod.tryFromJson,
      includeToJson: false,
    )
    PaymentMethod? paymentMethod,
  }) = _SaleDetailsPaymentHistoryModel;

  factory SaleDetailsPaymentHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$SaleDetailsPaymentHistoryModelFromJson(json);
}

@freezed
abstract class ProductSaleInfoModel with _$ProductSaleInfoModel {
  const factory ProductSaleInfoModel({
    @JsonKey(name: 'id') required int id,
    @JsonKey(name: 'product_id') required int productId,
    @JsonKey(name: 'variant_id') required int variantId,
    @JsonKey(name: 'product_name') required String name,
    @JsonKey(name: 'variant') String? variantAttribute,
    @JsonKey(name: 'quantity') required int quantity,
    @JsonKey(name: 'price') required int price,
    @JsonKey(name: 'subtotal') required int subtotal,
    @JsonKey(name: 'image') String? image,
    @JsonKey(name: 'thumbnail') String? thumbnailImage,
    @JsonKey(name: 'color') String? color,
    @JsonKey(name: 'category') String? category,
    @JsonKey(name: 'model') String? model,
    @JsonKey(
      name: 'main_category_name',
      fromJson: MainServiceType.fromString,
      toJson: MainServiceType.toJson,
    )
    MainServiceType? mainServiceType,
    @JsonKey(name: 'fabric_length', defaultValue: 0.0)
    @Default(0.0)
    double fabricLength,
    @JsonKey(name: 'attributes')
    @Default(ProductAttributesModel())
    ProductAttributesModel attributes,
  }) = _ProductSaleInfoModel;

  factory ProductSaleInfoModel.fromJson(Map<String, dynamic> json) =>
      _$ProductSaleInfoModelFromJson(json);
}

extension SaleDetailsModelMapper on SaleDetailsModel {
  SaleDetailsEntity toEntity() => SaleDetailsEntity(
    id: id,
    client: client?.toEntity(),
    clientPhone: clientPhone ?? '',
    address: address,
    description: description,
    saleDate: saleDate,
    createdAt: createdAt,
    totalAmount: totalAmount,
    discountAmount: discountAmount,
    paidAmount: paidAmount,
    invoiceId: invoiceId.toDisplayInvoiceId,
    balanceDueAmount: balanceDueAmount,
    products: products.map((e) => e.toEntity()).toList(),
    staffId: staffId,
    staffName: staffName,
    appliedTaxes: appliedTaxes.map((e) => e.toEntity()).toList(),
    payments: paymentHistory.map((e) => e.toEntity()).toList(),
    productTotal: productTotal,
  );
}

extension SaleDetailsPaymentHistoryModelMapper
    on SaleDetailsPaymentHistoryModel {
  SalePaymentEntity toEntity() => SalePaymentEntity(
    id: id,
    accountId: accountId,
    accountName: accountName,
    amount: amount,
    date: date,
    paymentMethod: paymentMethod ?? PaymentMethod.cash,
  );
}

extension ProductSaleInfoModelMapper on ProductSaleInfoModel {
  ProductSaleInfoEntity toEntity() => ProductSaleInfoEntity(
    id: id,
    productId: productId,
    variantId: variantId,
    name: name,
    variantAttribute: variantAttribute,
    quantity: quantity,
    price: price,
    subtotal: subtotal,
    image: image,
    thumbnailImage: thumbnailImage,
    color: color,
    category: category,
    model: model,
    mainServiceType: mainServiceType,
    fabricLength: fabricLength,
    attributes: attributes.toEntity(),
  );
}
