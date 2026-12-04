import 'package:bookie_buddy_web/features/product/data/models/product_selected_model/product_selected_model.dart';
import 'package:bookie_buddy_web/features/sales/data/models/sales_payment_request_model/sales_payment_request_model.dart';
import 'package:bookie_buddy_web/features/sales/domain/entities/sales_request_entity/sales_request_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'sales_request_model.freezed.dart';
part 'sales_request_model.g.dart';

List<Map<String, dynamic>>? _variantsToJson(
  List<ProductSelectedModel>? variants,
) => variants == null || variants.isEmpty
    ? null
    : variants.map((e) => e.toCustomJson(includeMeasurement: false)).toList();

List<Map<String, dynamic>>? _paymentsToJson(
  List<SalesPaymentRequestModel>? payments,
) => payments == null || payments.isEmpty
    ? null
    : payments.map((e) => e.toJson()).toList();

@freezed
abstract class SalesRequestModel with _$SalesRequestModel {
  @JsonSerializable(includeIfNull: false)
  const factory SalesRequestModel({
    @JsonKey(includeToJson: false) int? id,
    @JsonKey(name: 'staff_id') int? staffId,
    @JsonKey(name: 'client_phone_e164') String? clientPhone,
    @JsonKey(name: 'client_address') String? address,
    @JsonKey(name: 'sale_date') String? saleDate,
    @JsonKey(name: 'variants', toJson: _variantsToJson)
    List<ProductSelectedModel>? products,
    @JsonKey(name: 'decrease_stock') bool? stockCountDecrease,
    @JsonKey(name: 'description') String? description,
    @JsonKey(name: 'discount') int? discountAmount,
    @JsonKey(name: 'paid_amount') int? paidAmount,
    @JsonKey(name: 'payments', toJson: _paymentsToJson)
    List<SalesPaymentRequestModel>? payments,
    @JsonKey(name: 'send_invoice', includeToJson: true, includeFromJson: false)
    @Default(false)
    bool sendPdfToWhatsApp,
    @JsonKey(name: 'apply_tax') bool? isTaxApplied,
  }) = _SalesRequestModel;

  factory SalesRequestModel.fromJson(Map<String, dynamic> json) =>
      _$SalesRequestModelFromJson(json);

  factory SalesRequestModel.fromEntity(SalesRequestEntity entity) =>
      SalesRequestModel(
        id: entity.id,
        staffId: entity.staffId,
        clientPhone: entity.clientPhone,
        address: entity.address,
        saleDate: entity.saleDate,
        products: entity.products?.map((e) => e.toModel()).toList(),
        stockCountDecrease: entity.stockCountDecrease,
        description: entity.description,
        discountAmount: entity.discountAmount,
        paidAmount: entity.paidAmount,
        payments: entity.payments
            ?.map((e) => SalesPaymentRequestModel.fromEntity(e))
            .toList(),
        sendPdfToWhatsApp: entity.sendPdfToWhatsApp,
        isTaxApplied: entity.isTaxApplied,
      );
}
