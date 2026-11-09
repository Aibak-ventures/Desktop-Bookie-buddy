// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sale_details_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SaleDetailsModel {

 int get id;@JsonKey(name: 'client') ClientModel? get client;/// Always E.164 — see [_readClientPhone].
@JsonKey(name: 'client_phone_e164', readValue: SaleDetailsModel._readClientPhone) String? get clientPhone;@JsonKey(name: 'address', defaultValue: '') String get address;@JsonKey(name: 'description') String get description;@JsonKey(name: 'sale_date') String get saleDate;@JsonKey(name: 'created_at', defaultValue: '') String get createdAt;@JsonKey(name: 'total_amount_after_discount') int get totalAmount;@JsonKey(name: 'discount') int get discountAmount;@JsonKey(name: 'paid_amount') int get paidAmount;@JsonKey(name: 'items_subtotal', defaultValue: 0) int get productTotal;@JsonKey(name: 'shop_sale_id', defaultValue: '') String get invoiceId;@JsonKey(name: 'balance_due') int get balanceDueAmount;@JsonKey(name: 'items') List<ProductSaleInfoModel> get products;@JsonKey(name: 'staff_id') int? get staffId;@JsonKey(name: 'staff_name') String? get staffName;@JsonKey(name: 'payments') List<SaleDetailsPaymentHistoryModel> get paymentHistory;@JsonKey(name: 'tax', fromJson: AppliedTaxModel.listFromJson) List<AppliedTaxModel> get appliedTaxes;
/// Create a copy of SaleDetailsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaleDetailsModelCopyWith<SaleDetailsModel> get copyWith => _$SaleDetailsModelCopyWithImpl<SaleDetailsModel>(this as SaleDetailsModel, _$identity);

  /// Serializes this SaleDetailsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SaleDetailsModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaleDetailsModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.client, _this.client) || other.client == _this.client)&&(identical(other.clientPhone, _this.clientPhone) || other.clientPhone == _this.clientPhone)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.saleDate, _this.saleDate) || other.saleDate == _this.saleDate)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.totalAmount, _this.totalAmount) || other.totalAmount == _this.totalAmount)&&(identical(other.discountAmount, _this.discountAmount) || other.discountAmount == _this.discountAmount)&&(identical(other.paidAmount, _this.paidAmount) || other.paidAmount == _this.paidAmount)&&(identical(other.productTotal, _this.productTotal) || other.productTotal == _this.productTotal)&&(identical(other.invoiceId, _this.invoiceId) || other.invoiceId == _this.invoiceId)&&(identical(other.balanceDueAmount, _this.balanceDueAmount) || other.balanceDueAmount == _this.balanceDueAmount)&&const DeepCollectionEquality().equals(other.products, _this.products)&&(identical(other.staffId, _this.staffId) || other.staffId == _this.staffId)&&(identical(other.staffName, _this.staffName) || other.staffName == _this.staffName)&&const DeepCollectionEquality().equals(other.paymentHistory, _this.paymentHistory)&&const DeepCollectionEquality().equals(other.appliedTaxes, _this.appliedTaxes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SaleDetailsModel;
  return Object.hash(runtimeType,_this.id,_this.client,_this.clientPhone,_this.address,_this.description,_this.saleDate,_this.createdAt,_this.totalAmount,_this.discountAmount,_this.paidAmount,_this.productTotal,_this.invoiceId,_this.balanceDueAmount,const DeepCollectionEquality().hash(_this.products),_this.staffId,_this.staffName,const DeepCollectionEquality().hash(_this.paymentHistory),const DeepCollectionEquality().hash(_this.appliedTaxes));
}

@override
String toString() {
  final _this = this as SaleDetailsModel;
  return 'SaleDetailsModel(id: ${_this.id}, client: ${_this.client}, clientPhone: ${_this.clientPhone}, address: ${_this.address}, description: ${_this.description}, saleDate: ${_this.saleDate}, createdAt: ${_this.createdAt}, totalAmount: ${_this.totalAmount}, discountAmount: ${_this.discountAmount}, paidAmount: ${_this.paidAmount}, productTotal: ${_this.productTotal}, invoiceId: ${_this.invoiceId}, balanceDueAmount: ${_this.balanceDueAmount}, products: ${_this.products}, staffId: ${_this.staffId}, staffName: ${_this.staffName}, paymentHistory: ${_this.paymentHistory}, appliedTaxes: ${_this.appliedTaxes})';
}


}

/// @nodoc
abstract mixin class $SaleDetailsModelCopyWith<$Res>  {
  factory $SaleDetailsModelCopyWith(SaleDetailsModel value, $Res Function(SaleDetailsModel) _then) = _$SaleDetailsModelCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'client') ClientModel? client,@JsonKey(name: 'client_phone_e164', readValue: SaleDetailsModel._readClientPhone) String? clientPhone,@JsonKey(name: 'address', defaultValue: '') String address,@JsonKey(name: 'description') String description,@JsonKey(name: 'sale_date') String saleDate,@JsonKey(name: 'created_at', defaultValue: '') String createdAt,@JsonKey(name: 'total_amount_after_discount') int totalAmount,@JsonKey(name: 'discount') int discountAmount,@JsonKey(name: 'paid_amount') int paidAmount,@JsonKey(name: 'items_subtotal', defaultValue: 0) int productTotal,@JsonKey(name: 'shop_sale_id', defaultValue: '') String invoiceId,@JsonKey(name: 'balance_due') int balanceDueAmount,@JsonKey(name: 'items') List<ProductSaleInfoModel> products,@JsonKey(name: 'staff_id') int? staffId,@JsonKey(name: 'staff_name') String? staffName,@JsonKey(name: 'payments') List<SaleDetailsPaymentHistoryModel> paymentHistory,@JsonKey(name: 'tax', fromJson: AppliedTaxModel.listFromJson) List<AppliedTaxModel> appliedTaxes
});


$ClientModelCopyWith<$Res>? get client;

}
/// @nodoc
class _$SaleDetailsModelCopyWithImpl<$Res>
    implements $SaleDetailsModelCopyWith<$Res> {
  _$SaleDetailsModelCopyWithImpl(this._self, this._then);

  final SaleDetailsModel _self;
  final $Res Function(SaleDetailsModel) _then;

/// Create a copy of SaleDetailsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? client = freezed,Object? clientPhone = freezed,Object? address = null,Object? description = null,Object? saleDate = null,Object? createdAt = null,Object? totalAmount = null,Object? discountAmount = null,Object? paidAmount = null,Object? productTotal = null,Object? invoiceId = null,Object? balanceDueAmount = null,Object? products = null,Object? staffId = freezed,Object? staffName = freezed,Object? paymentHistory = null,Object? appliedTaxes = null,}) {
  return _then(SaleDetailsModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,client: freezed == client ? _self.client : client // ignore: cast_nullable_to_non_nullable
as ClientModel?,clientPhone: freezed == clientPhone ? _self.clientPhone : clientPhone // ignore: cast_nullable_to_non_nullable
as String?,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,saleDate: null == saleDate ? _self.saleDate : saleDate // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as int,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int,paidAmount: null == paidAmount ? _self.paidAmount : paidAmount // ignore: cast_nullable_to_non_nullable
as int,productTotal: null == productTotal ? _self.productTotal : productTotal // ignore: cast_nullable_to_non_nullable
as int,invoiceId: null == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String,balanceDueAmount: null == balanceDueAmount ? _self.balanceDueAmount : balanceDueAmount // ignore: cast_nullable_to_non_nullable
as int,products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as List<ProductSaleInfoModel>,staffId: freezed == staffId ? _self.staffId : staffId // ignore: cast_nullable_to_non_nullable
as int?,staffName: freezed == staffName ? _self.staffName : staffName // ignore: cast_nullable_to_non_nullable
as String?,paymentHistory: null == paymentHistory ? _self.paymentHistory : paymentHistory // ignore: cast_nullable_to_non_nullable
as List<SaleDetailsPaymentHistoryModel>,appliedTaxes: null == appliedTaxes ? _self.appliedTaxes : appliedTaxes // ignore: cast_nullable_to_non_nullable
as List<AppliedTaxModel>,
  ));
}
/// Create a copy of SaleDetailsModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClientModelCopyWith<$Res>? get client {
    if (_self.client == null) {
    return null;
  }

  return $ClientModelCopyWith<$Res>(_self.client!, (value) {
    return _then(_self.copyWith(client: value));
  });
}
}


/// Adds pattern-matching-related methods to [SaleDetailsModel].
extension SaleDetailsModelPatterns on SaleDetailsModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SaleDetailsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SaleDetailsModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SaleDetailsModel value)  $default,){
final _that = this;
switch (_that) {
case _SaleDetailsModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SaleDetailsModel value)?  $default,){
final _that = this;
switch (_that) {
case _SaleDetailsModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'client')  ClientModel? client, @JsonKey(name: 'client_phone_e164', readValue: SaleDetailsModel._readClientPhone)  String? clientPhone, @JsonKey(name: 'address', defaultValue: '')  String address, @JsonKey(name: 'description')  String description, @JsonKey(name: 'sale_date')  String saleDate, @JsonKey(name: 'created_at', defaultValue: '')  String createdAt, @JsonKey(name: 'total_amount_after_discount')  int totalAmount, @JsonKey(name: 'discount')  int discountAmount, @JsonKey(name: 'paid_amount')  int paidAmount, @JsonKey(name: 'items_subtotal', defaultValue: 0)  int productTotal, @JsonKey(name: 'shop_sale_id', defaultValue: '')  String invoiceId, @JsonKey(name: 'balance_due')  int balanceDueAmount, @JsonKey(name: 'items')  List<ProductSaleInfoModel> products, @JsonKey(name: 'staff_id')  int? staffId, @JsonKey(name: 'staff_name')  String? staffName, @JsonKey(name: 'payments')  List<SaleDetailsPaymentHistoryModel> paymentHistory, @JsonKey(name: 'tax', fromJson: AppliedTaxModel.listFromJson)  List<AppliedTaxModel> appliedTaxes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SaleDetailsModel() when $default != null:
return $default(_that.id,_that.client,_that.clientPhone,_that.address,_that.description,_that.saleDate,_that.createdAt,_that.totalAmount,_that.discountAmount,_that.paidAmount,_that.productTotal,_that.invoiceId,_that.balanceDueAmount,_that.products,_that.staffId,_that.staffName,_that.paymentHistory,_that.appliedTaxes);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'client')  ClientModel? client, @JsonKey(name: 'client_phone_e164', readValue: SaleDetailsModel._readClientPhone)  String? clientPhone, @JsonKey(name: 'address', defaultValue: '')  String address, @JsonKey(name: 'description')  String description, @JsonKey(name: 'sale_date')  String saleDate, @JsonKey(name: 'created_at', defaultValue: '')  String createdAt, @JsonKey(name: 'total_amount_after_discount')  int totalAmount, @JsonKey(name: 'discount')  int discountAmount, @JsonKey(name: 'paid_amount')  int paidAmount, @JsonKey(name: 'items_subtotal', defaultValue: 0)  int productTotal, @JsonKey(name: 'shop_sale_id', defaultValue: '')  String invoiceId, @JsonKey(name: 'balance_due')  int balanceDueAmount, @JsonKey(name: 'items')  List<ProductSaleInfoModel> products, @JsonKey(name: 'staff_id')  int? staffId, @JsonKey(name: 'staff_name')  String? staffName, @JsonKey(name: 'payments')  List<SaleDetailsPaymentHistoryModel> paymentHistory, @JsonKey(name: 'tax', fromJson: AppliedTaxModel.listFromJson)  List<AppliedTaxModel> appliedTaxes)  $default,) {final _that = this;
switch (_that) {
case _SaleDetailsModel():
return $default(_that.id,_that.client,_that.clientPhone,_that.address,_that.description,_that.saleDate,_that.createdAt,_that.totalAmount,_that.discountAmount,_that.paidAmount,_that.productTotal,_that.invoiceId,_that.balanceDueAmount,_that.products,_that.staffId,_that.staffName,_that.paymentHistory,_that.appliedTaxes);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'client')  ClientModel? client, @JsonKey(name: 'client_phone_e164', readValue: SaleDetailsModel._readClientPhone)  String? clientPhone, @JsonKey(name: 'address', defaultValue: '')  String address, @JsonKey(name: 'description')  String description, @JsonKey(name: 'sale_date')  String saleDate, @JsonKey(name: 'created_at', defaultValue: '')  String createdAt, @JsonKey(name: 'total_amount_after_discount')  int totalAmount, @JsonKey(name: 'discount')  int discountAmount, @JsonKey(name: 'paid_amount')  int paidAmount, @JsonKey(name: 'items_subtotal', defaultValue: 0)  int productTotal, @JsonKey(name: 'shop_sale_id', defaultValue: '')  String invoiceId, @JsonKey(name: 'balance_due')  int balanceDueAmount, @JsonKey(name: 'items')  List<ProductSaleInfoModel> products, @JsonKey(name: 'staff_id')  int? staffId, @JsonKey(name: 'staff_name')  String? staffName, @JsonKey(name: 'payments')  List<SaleDetailsPaymentHistoryModel> paymentHistory, @JsonKey(name: 'tax', fromJson: AppliedTaxModel.listFromJson)  List<AppliedTaxModel> appliedTaxes)?  $default,) {final _that = this;
switch (_that) {
case _SaleDetailsModel() when $default != null:
return $default(_that.id,_that.client,_that.clientPhone,_that.address,_that.description,_that.saleDate,_that.createdAt,_that.totalAmount,_that.discountAmount,_that.paidAmount,_that.productTotal,_that.invoiceId,_that.balanceDueAmount,_that.products,_that.staffId,_that.staffName,_that.paymentHistory,_that.appliedTaxes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SaleDetailsModel implements SaleDetailsModel {
  const _SaleDetailsModel({required this.id, @JsonKey(name: 'client') this.client, @JsonKey(name: 'client_phone_e164', readValue: SaleDetailsModel._readClientPhone) this.clientPhone, @JsonKey(name: 'address', defaultValue: '') required this.address, @JsonKey(name: 'description') required this.description, @JsonKey(name: 'sale_date') required this.saleDate, @JsonKey(name: 'created_at', defaultValue: '') required this.createdAt, @JsonKey(name: 'total_amount_after_discount') required this.totalAmount, @JsonKey(name: 'discount') required this.discountAmount, @JsonKey(name: 'paid_amount') required this.paidAmount, @JsonKey(name: 'items_subtotal', defaultValue: 0) required this.productTotal, @JsonKey(name: 'shop_sale_id', defaultValue: '') required this.invoiceId, @JsonKey(name: 'balance_due') required this.balanceDueAmount, @JsonKey(name: 'items') required  List<ProductSaleInfoModel> products, @JsonKey(name: 'staff_id') this.staffId, @JsonKey(name: 'staff_name') this.staffName, @JsonKey(name: 'payments')  List<SaleDetailsPaymentHistoryModel> paymentHistory = const [], @JsonKey(name: 'tax', fromJson: AppliedTaxModel.listFromJson)  List<AppliedTaxModel> appliedTaxes = const []}): _products = products,_paymentHistory = paymentHistory,_appliedTaxes = appliedTaxes;
  factory _SaleDetailsModel.fromJson(Map<String, dynamic> json) => _$SaleDetailsModelFromJson(json);

@override final  int id;
@override@JsonKey(name: 'client') final  ClientModel? client;
/// Always E.164 — see [_readClientPhone].
@override@JsonKey(name: 'client_phone_e164', readValue: SaleDetailsModel._readClientPhone) final  String? clientPhone;
@override@JsonKey(name: 'address', defaultValue: '') final  String address;
@override@JsonKey(name: 'description') final  String description;
@override@JsonKey(name: 'sale_date') final  String saleDate;
@override@JsonKey(name: 'created_at', defaultValue: '') final  String createdAt;
@override@JsonKey(name: 'total_amount_after_discount') final  int totalAmount;
@override@JsonKey(name: 'discount') final  int discountAmount;
@override@JsonKey(name: 'paid_amount') final  int paidAmount;
@override@JsonKey(name: 'items_subtotal', defaultValue: 0) final  int productTotal;
@override@JsonKey(name: 'shop_sale_id', defaultValue: '') final  String invoiceId;
@override@JsonKey(name: 'balance_due') final  int balanceDueAmount;
 final  List<ProductSaleInfoModel> _products;
@override@JsonKey(name: 'items') List<ProductSaleInfoModel> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}

@override@JsonKey(name: 'staff_id') final  int? staffId;
@override@JsonKey(name: 'staff_name') final  String? staffName;
 final  List<SaleDetailsPaymentHistoryModel> _paymentHistory;
@override@JsonKey(name: 'payments') List<SaleDetailsPaymentHistoryModel> get paymentHistory {
  if (_paymentHistory is EqualUnmodifiableListView) return _paymentHistory;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_paymentHistory);
}

 final  List<AppliedTaxModel> _appliedTaxes;
@override@JsonKey(name: 'tax', fromJson: AppliedTaxModel.listFromJson) List<AppliedTaxModel> get appliedTaxes {
  if (_appliedTaxes is EqualUnmodifiableListView) return _appliedTaxes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_appliedTaxes);
}


/// Create a copy of SaleDetailsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaleDetailsModelCopyWith<_SaleDetailsModel> get copyWith => __$SaleDetailsModelCopyWithImpl<_SaleDetailsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SaleDetailsModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaleDetailsModel&&(identical(other.id, id) || other.id == id)&&(identical(other.client, client) || other.client == client)&&(identical(other.clientPhone, clientPhone) || other.clientPhone == clientPhone)&&(identical(other.address, address) || other.address == address)&&(identical(other.description, description) || other.description == description)&&(identical(other.saleDate, saleDate) || other.saleDate == saleDate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.paidAmount, paidAmount) || other.paidAmount == paidAmount)&&(identical(other.productTotal, productTotal) || other.productTotal == productTotal)&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId)&&(identical(other.balanceDueAmount, balanceDueAmount) || other.balanceDueAmount == balanceDueAmount)&&const DeepCollectionEquality().equals(other.products, _products)&&(identical(other.staffId, staffId) || other.staffId == staffId)&&(identical(other.staffName, staffName) || other.staffName == staffName)&&const DeepCollectionEquality().equals(other.paymentHistory, _paymentHistory)&&const DeepCollectionEquality().equals(other.appliedTaxes, _appliedTaxes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,client,clientPhone,address,description,saleDate,createdAt,totalAmount,discountAmount,paidAmount,productTotal,invoiceId,balanceDueAmount,const DeepCollectionEquality().hash(_products),staffId,staffName,const DeepCollectionEquality().hash(_paymentHistory),const DeepCollectionEquality().hash(_appliedTaxes));
}

@override
String toString() {
    return 'SaleDetailsModel(id: $id, client: $client, clientPhone: $clientPhone, address: $address, description: $description, saleDate: $saleDate, createdAt: $createdAt, totalAmount: $totalAmount, discountAmount: $discountAmount, paidAmount: $paidAmount, productTotal: $productTotal, invoiceId: $invoiceId, balanceDueAmount: $balanceDueAmount, products: $products, staffId: $staffId, staffName: $staffName, paymentHistory: $paymentHistory, appliedTaxes: $appliedTaxes)';
}


}

/// @nodoc
abstract mixin class _$SaleDetailsModelCopyWith<$Res> implements $SaleDetailsModelCopyWith<$Res> {
  factory _$SaleDetailsModelCopyWith(_SaleDetailsModel value, $Res Function(_SaleDetailsModel) _then) = __$SaleDetailsModelCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'client') ClientModel? client,@JsonKey(name: 'client_phone_e164', readValue: SaleDetailsModel._readClientPhone) String? clientPhone,@JsonKey(name: 'address', defaultValue: '') String address,@JsonKey(name: 'description') String description,@JsonKey(name: 'sale_date') String saleDate,@JsonKey(name: 'created_at', defaultValue: '') String createdAt,@JsonKey(name: 'total_amount_after_discount') int totalAmount,@JsonKey(name: 'discount') int discountAmount,@JsonKey(name: 'paid_amount') int paidAmount,@JsonKey(name: 'items_subtotal', defaultValue: 0) int productTotal,@JsonKey(name: 'shop_sale_id', defaultValue: '') String invoiceId,@JsonKey(name: 'balance_due') int balanceDueAmount,@JsonKey(name: 'items') List<ProductSaleInfoModel> products,@JsonKey(name: 'staff_id') int? staffId,@JsonKey(name: 'staff_name') String? staffName,@JsonKey(name: 'payments') List<SaleDetailsPaymentHistoryModel> paymentHistory,@JsonKey(name: 'tax', fromJson: AppliedTaxModel.listFromJson) List<AppliedTaxModel> appliedTaxes
});


@override $ClientModelCopyWith<$Res>? get client;

}
/// @nodoc
class __$SaleDetailsModelCopyWithImpl<$Res>
    implements _$SaleDetailsModelCopyWith<$Res> {
  __$SaleDetailsModelCopyWithImpl(this._self, this._then);

  final _SaleDetailsModel _self;
  final $Res Function(_SaleDetailsModel) _then;

/// Create a copy of SaleDetailsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? client = freezed,Object? clientPhone = freezed,Object? address = null,Object? description = null,Object? saleDate = null,Object? createdAt = null,Object? totalAmount = null,Object? discountAmount = null,Object? paidAmount = null,Object? productTotal = null,Object? invoiceId = null,Object? balanceDueAmount = null,Object? products = null,Object? staffId = freezed,Object? staffName = freezed,Object? paymentHistory = null,Object? appliedTaxes = null,}) {
  return _then(_SaleDetailsModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,client: freezed == client ? _self.client : client // ignore: cast_nullable_to_non_nullable
as ClientModel?,clientPhone: freezed == clientPhone ? _self.clientPhone : clientPhone // ignore: cast_nullable_to_non_nullable
as String?,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,saleDate: null == saleDate ? _self.saleDate : saleDate // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as int,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int,paidAmount: null == paidAmount ? _self.paidAmount : paidAmount // ignore: cast_nullable_to_non_nullable
as int,productTotal: null == productTotal ? _self.productTotal : productTotal // ignore: cast_nullable_to_non_nullable
as int,invoiceId: null == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String,balanceDueAmount: null == balanceDueAmount ? _self.balanceDueAmount : balanceDueAmount // ignore: cast_nullable_to_non_nullable
as int,products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<ProductSaleInfoModel>,staffId: freezed == staffId ? _self.staffId : staffId // ignore: cast_nullable_to_non_nullable
as int?,staffName: freezed == staffName ? _self.staffName : staffName // ignore: cast_nullable_to_non_nullable
as String?,paymentHistory: null == paymentHistory ? _self._paymentHistory : paymentHistory // ignore: cast_nullable_to_non_nullable
as List<SaleDetailsPaymentHistoryModel>,appliedTaxes: null == appliedTaxes ? _self._appliedTaxes : appliedTaxes // ignore: cast_nullable_to_non_nullable
as List<AppliedTaxModel>,
  ));
}

/// Create a copy of SaleDetailsModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClientModelCopyWith<$Res>? get client {
    if (_self.client == null) {
    return null;
  }

  return $ClientModelCopyWith<$Res>(_self.client!, (value) {
    return _then(_self.copyWith(client: value));
  });
}
}


/// @nodoc
mixin _$SaleDetailsPaymentHistoryModel {

@JsonKey(name: 'id') int get id;@JsonKey(name: 'amount', defaultValue: 0) int get amount;@JsonKey(name: 'account_name') String? get accountName;@JsonKey(name: 'account_id') int? get accountId;@JsonKey(name: 'date', defaultValue: '') String get date;@JsonKey(name: 'method', fromJson: PaymentMethod.tryFromJson, includeToJson: false) PaymentMethod? get paymentMethod;
/// Create a copy of SaleDetailsPaymentHistoryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaleDetailsPaymentHistoryModelCopyWith<SaleDetailsPaymentHistoryModel> get copyWith => _$SaleDetailsPaymentHistoryModelCopyWithImpl<SaleDetailsPaymentHistoryModel>(this as SaleDetailsPaymentHistoryModel, _$identity);

  /// Serializes this SaleDetailsPaymentHistoryModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SaleDetailsPaymentHistoryModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaleDetailsPaymentHistoryModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.accountName, _this.accountName) || other.accountName == _this.accountName)&&(identical(other.accountId, _this.accountId) || other.accountId == _this.accountId)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.paymentMethod, _this.paymentMethod) || other.paymentMethod == _this.paymentMethod));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SaleDetailsPaymentHistoryModel;
  return Object.hash(runtimeType,_this.id,_this.amount,_this.accountName,_this.accountId,_this.date,_this.paymentMethod);
}

@override
String toString() {
  final _this = this as SaleDetailsPaymentHistoryModel;
  return 'SaleDetailsPaymentHistoryModel(id: ${_this.id}, amount: ${_this.amount}, accountName: ${_this.accountName}, accountId: ${_this.accountId}, date: ${_this.date}, paymentMethod: ${_this.paymentMethod})';
}


}

/// @nodoc
abstract mixin class $SaleDetailsPaymentHistoryModelCopyWith<$Res>  {
  factory $SaleDetailsPaymentHistoryModelCopyWith(SaleDetailsPaymentHistoryModel value, $Res Function(SaleDetailsPaymentHistoryModel) _then) = _$SaleDetailsPaymentHistoryModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id') int id,@JsonKey(name: 'amount', defaultValue: 0) int amount,@JsonKey(name: 'account_name') String? accountName,@JsonKey(name: 'account_id') int? accountId,@JsonKey(name: 'date', defaultValue: '') String date,@JsonKey(name: 'method', fromJson: PaymentMethod.tryFromJson, includeToJson: false) PaymentMethod? paymentMethod
});




}
/// @nodoc
class _$SaleDetailsPaymentHistoryModelCopyWithImpl<$Res>
    implements $SaleDetailsPaymentHistoryModelCopyWith<$Res> {
  _$SaleDetailsPaymentHistoryModelCopyWithImpl(this._self, this._then);

  final SaleDetailsPaymentHistoryModel _self;
  final $Res Function(SaleDetailsPaymentHistoryModel) _then;

/// Create a copy of SaleDetailsPaymentHistoryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? amount = null,Object? accountName = freezed,Object? accountId = freezed,Object? date = null,Object? paymentMethod = freezed,}) {
  return _then(SaleDetailsPaymentHistoryModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,accountName: freezed == accountName ? _self.accountName : accountName // ignore: cast_nullable_to_non_nullable
as String?,accountId: freezed == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as int?,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,paymentMethod: freezed == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod?,
  ));
}

}


/// Adds pattern-matching-related methods to [SaleDetailsPaymentHistoryModel].
extension SaleDetailsPaymentHistoryModelPatterns on SaleDetailsPaymentHistoryModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SaleDetailsPaymentHistoryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SaleDetailsPaymentHistoryModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SaleDetailsPaymentHistoryModel value)  $default,){
final _that = this;
switch (_that) {
case _SaleDetailsPaymentHistoryModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SaleDetailsPaymentHistoryModel value)?  $default,){
final _that = this;
switch (_that) {
case _SaleDetailsPaymentHistoryModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  int id, @JsonKey(name: 'amount', defaultValue: 0)  int amount, @JsonKey(name: 'account_name')  String? accountName, @JsonKey(name: 'account_id')  int? accountId, @JsonKey(name: 'date', defaultValue: '')  String date, @JsonKey(name: 'method', fromJson: PaymentMethod.tryFromJson, includeToJson: false)  PaymentMethod? paymentMethod)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SaleDetailsPaymentHistoryModel() when $default != null:
return $default(_that.id,_that.amount,_that.accountName,_that.accountId,_that.date,_that.paymentMethod);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  int id, @JsonKey(name: 'amount', defaultValue: 0)  int amount, @JsonKey(name: 'account_name')  String? accountName, @JsonKey(name: 'account_id')  int? accountId, @JsonKey(name: 'date', defaultValue: '')  String date, @JsonKey(name: 'method', fromJson: PaymentMethod.tryFromJson, includeToJson: false)  PaymentMethod? paymentMethod)  $default,) {final _that = this;
switch (_that) {
case _SaleDetailsPaymentHistoryModel():
return $default(_that.id,_that.amount,_that.accountName,_that.accountId,_that.date,_that.paymentMethod);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id')  int id, @JsonKey(name: 'amount', defaultValue: 0)  int amount, @JsonKey(name: 'account_name')  String? accountName, @JsonKey(name: 'account_id')  int? accountId, @JsonKey(name: 'date', defaultValue: '')  String date, @JsonKey(name: 'method', fromJson: PaymentMethod.tryFromJson, includeToJson: false)  PaymentMethod? paymentMethod)?  $default,) {final _that = this;
switch (_that) {
case _SaleDetailsPaymentHistoryModel() when $default != null:
return $default(_that.id,_that.amount,_that.accountName,_that.accountId,_that.date,_that.paymentMethod);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SaleDetailsPaymentHistoryModel implements SaleDetailsPaymentHistoryModel {
  const _SaleDetailsPaymentHistoryModel({@JsonKey(name: 'id') required this.id, @JsonKey(name: 'amount', defaultValue: 0) required this.amount, @JsonKey(name: 'account_name') this.accountName, @JsonKey(name: 'account_id') this.accountId, @JsonKey(name: 'date', defaultValue: '') required this.date, @JsonKey(name: 'method', fromJson: PaymentMethod.tryFromJson, includeToJson: false) this.paymentMethod});
  factory _SaleDetailsPaymentHistoryModel.fromJson(Map<String, dynamic> json) => _$SaleDetailsPaymentHistoryModelFromJson(json);

@override@JsonKey(name: 'id') final  int id;
@override@JsonKey(name: 'amount', defaultValue: 0) final  int amount;
@override@JsonKey(name: 'account_name') final  String? accountName;
@override@JsonKey(name: 'account_id') final  int? accountId;
@override@JsonKey(name: 'date', defaultValue: '') final  String date;
@override@JsonKey(name: 'method', fromJson: PaymentMethod.tryFromJson, includeToJson: false) final  PaymentMethod? paymentMethod;

/// Create a copy of SaleDetailsPaymentHistoryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaleDetailsPaymentHistoryModelCopyWith<_SaleDetailsPaymentHistoryModel> get copyWith => __$SaleDetailsPaymentHistoryModelCopyWithImpl<_SaleDetailsPaymentHistoryModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SaleDetailsPaymentHistoryModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaleDetailsPaymentHistoryModel&&(identical(other.id, id) || other.id == id)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.accountName, accountName) || other.accountName == accountName)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.date, date) || other.date == date)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,amount,accountName,accountId,date,paymentMethod);
}

@override
String toString() {
    return 'SaleDetailsPaymentHistoryModel(id: $id, amount: $amount, accountName: $accountName, accountId: $accountId, date: $date, paymentMethod: $paymentMethod)';
}


}

/// @nodoc
abstract mixin class _$SaleDetailsPaymentHistoryModelCopyWith<$Res> implements $SaleDetailsPaymentHistoryModelCopyWith<$Res> {
  factory _$SaleDetailsPaymentHistoryModelCopyWith(_SaleDetailsPaymentHistoryModel value, $Res Function(_SaleDetailsPaymentHistoryModel) _then) = __$SaleDetailsPaymentHistoryModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id') int id,@JsonKey(name: 'amount', defaultValue: 0) int amount,@JsonKey(name: 'account_name') String? accountName,@JsonKey(name: 'account_id') int? accountId,@JsonKey(name: 'date', defaultValue: '') String date,@JsonKey(name: 'method', fromJson: PaymentMethod.tryFromJson, includeToJson: false) PaymentMethod? paymentMethod
});




}
/// @nodoc
class __$SaleDetailsPaymentHistoryModelCopyWithImpl<$Res>
    implements _$SaleDetailsPaymentHistoryModelCopyWith<$Res> {
  __$SaleDetailsPaymentHistoryModelCopyWithImpl(this._self, this._then);

  final _SaleDetailsPaymentHistoryModel _self;
  final $Res Function(_SaleDetailsPaymentHistoryModel) _then;

/// Create a copy of SaleDetailsPaymentHistoryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? amount = null,Object? accountName = freezed,Object? accountId = freezed,Object? date = null,Object? paymentMethod = freezed,}) {
  return _then(_SaleDetailsPaymentHistoryModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,accountName: freezed == accountName ? _self.accountName : accountName // ignore: cast_nullable_to_non_nullable
as String?,accountId: freezed == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as int?,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,paymentMethod: freezed == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod?,
  ));
}


}


/// @nodoc
mixin _$ProductSaleInfoModel {

@JsonKey(name: 'id') int get id;@JsonKey(name: 'product_id') int get productId;@JsonKey(name: 'variant_id') int get variantId;@JsonKey(name: 'product_name') String get name;@JsonKey(name: 'variant') String? get variantAttribute;@JsonKey(name: 'quantity') int get quantity;@JsonKey(name: 'price') int get price;@JsonKey(name: 'subtotal') int get subtotal;@JsonKey(name: 'image') String? get image;@JsonKey(name: 'thumbnail') String? get thumbnailImage;@JsonKey(name: 'color') String? get color;@JsonKey(name: 'category') String? get category;@JsonKey(name: 'model') String? get model;@JsonKey(name: 'main_category_name', fromJson: MainServiceType.fromString, toJson: MainServiceType.toJson) MainServiceType? get mainServiceType;@JsonKey(name: 'fabric_length', defaultValue: 0.0) double get fabricLength;@JsonKey(name: 'attributes') ProductAttributesModel get attributes;
/// Create a copy of ProductSaleInfoModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductSaleInfoModelCopyWith<ProductSaleInfoModel> get copyWith => _$ProductSaleInfoModelCopyWithImpl<ProductSaleInfoModel>(this as ProductSaleInfoModel, _$identity);

  /// Serializes this ProductSaleInfoModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductSaleInfoModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductSaleInfoModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.variantId, _this.variantId) || other.variantId == _this.variantId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.variantAttribute, _this.variantAttribute) || other.variantAttribute == _this.variantAttribute)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.subtotal, _this.subtotal) || other.subtotal == _this.subtotal)&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.thumbnailImage, _this.thumbnailImage) || other.thumbnailImage == _this.thumbnailImage)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.model, _this.model) || other.model == _this.model)&&(identical(other.mainServiceType, _this.mainServiceType) || other.mainServiceType == _this.mainServiceType)&&(identical(other.fabricLength, _this.fabricLength) || other.fabricLength == _this.fabricLength)&&(identical(other.attributes, _this.attributes) || other.attributes == _this.attributes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductSaleInfoModel;
  return Object.hash(runtimeType,_this.id,_this.productId,_this.variantId,_this.name,_this.variantAttribute,_this.quantity,_this.price,_this.subtotal,_this.image,_this.thumbnailImage,_this.color,_this.category,_this.model,_this.mainServiceType,_this.fabricLength,_this.attributes);
}

@override
String toString() {
  final _this = this as ProductSaleInfoModel;
  return 'ProductSaleInfoModel(id: ${_this.id}, productId: ${_this.productId}, variantId: ${_this.variantId}, name: ${_this.name}, variantAttribute: ${_this.variantAttribute}, quantity: ${_this.quantity}, price: ${_this.price}, subtotal: ${_this.subtotal}, image: ${_this.image}, thumbnailImage: ${_this.thumbnailImage}, color: ${_this.color}, category: ${_this.category}, model: ${_this.model}, mainServiceType: ${_this.mainServiceType}, fabricLength: ${_this.fabricLength}, attributes: ${_this.attributes})';
}


}

/// @nodoc
abstract mixin class $ProductSaleInfoModelCopyWith<$Res>  {
  factory $ProductSaleInfoModelCopyWith(ProductSaleInfoModel value, $Res Function(ProductSaleInfoModel) _then) = _$ProductSaleInfoModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id') int id,@JsonKey(name: 'product_id') int productId,@JsonKey(name: 'variant_id') int variantId,@JsonKey(name: 'product_name') String name,@JsonKey(name: 'variant') String? variantAttribute,@JsonKey(name: 'quantity') int quantity,@JsonKey(name: 'price') int price,@JsonKey(name: 'subtotal') int subtotal,@JsonKey(name: 'image') String? image,@JsonKey(name: 'thumbnail') String? thumbnailImage,@JsonKey(name: 'color') String? color,@JsonKey(name: 'category') String? category,@JsonKey(name: 'model') String? model,@JsonKey(name: 'main_category_name', fromJson: MainServiceType.fromString, toJson: MainServiceType.toJson) MainServiceType? mainServiceType,@JsonKey(name: 'fabric_length', defaultValue: 0.0) double fabricLength,@JsonKey(name: 'attributes') ProductAttributesModel attributes
});


$ProductAttributesModelCopyWith<$Res> get attributes;

}
/// @nodoc
class _$ProductSaleInfoModelCopyWithImpl<$Res>
    implements $ProductSaleInfoModelCopyWith<$Res> {
  _$ProductSaleInfoModelCopyWithImpl(this._self, this._then);

  final ProductSaleInfoModel _self;
  final $Res Function(ProductSaleInfoModel) _then;

/// Create a copy of ProductSaleInfoModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? productId = null,Object? variantId = null,Object? name = null,Object? variantAttribute = freezed,Object? quantity = null,Object? price = null,Object? subtotal = null,Object? image = freezed,Object? thumbnailImage = freezed,Object? color = freezed,Object? category = freezed,Object? model = freezed,Object? mainServiceType = freezed,Object? fabricLength = null,Object? attributes = null,}) {
  return _then(ProductSaleInfoModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,variantId: null == variantId ? _self.variantId : variantId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,variantAttribute: freezed == variantAttribute ? _self.variantAttribute : variantAttribute // ignore: cast_nullable_to_non_nullable
as String?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as int,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,thumbnailImage: freezed == thumbnailImage ? _self.thumbnailImage : thumbnailImage // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,mainServiceType: freezed == mainServiceType ? _self.mainServiceType : mainServiceType // ignore: cast_nullable_to_non_nullable
as MainServiceType?,fabricLength: null == fabricLength ? _self.fabricLength : fabricLength // ignore: cast_nullable_to_non_nullable
as double,attributes: null == attributes ? _self.attributes : attributes // ignore: cast_nullable_to_non_nullable
as ProductAttributesModel,
  ));
}
/// Create a copy of ProductSaleInfoModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductAttributesModelCopyWith<$Res> get attributes {
  
  return $ProductAttributesModelCopyWith<$Res>(_self.attributes, (value) {
    return _then(_self.copyWith(attributes: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProductSaleInfoModel].
extension ProductSaleInfoModelPatterns on ProductSaleInfoModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductSaleInfoModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductSaleInfoModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductSaleInfoModel value)  $default,){
final _that = this;
switch (_that) {
case _ProductSaleInfoModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductSaleInfoModel value)?  $default,){
final _that = this;
switch (_that) {
case _ProductSaleInfoModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  int id, @JsonKey(name: 'product_id')  int productId, @JsonKey(name: 'variant_id')  int variantId, @JsonKey(name: 'product_name')  String name, @JsonKey(name: 'variant')  String? variantAttribute, @JsonKey(name: 'quantity')  int quantity, @JsonKey(name: 'price')  int price, @JsonKey(name: 'subtotal')  int subtotal, @JsonKey(name: 'image')  String? image, @JsonKey(name: 'thumbnail')  String? thumbnailImage, @JsonKey(name: 'color')  String? color, @JsonKey(name: 'category')  String? category, @JsonKey(name: 'model')  String? model, @JsonKey(name: 'main_category_name', fromJson: MainServiceType.fromString, toJson: MainServiceType.toJson)  MainServiceType? mainServiceType, @JsonKey(name: 'fabric_length', defaultValue: 0.0)  double fabricLength, @JsonKey(name: 'attributes')  ProductAttributesModel attributes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductSaleInfoModel() when $default != null:
return $default(_that.id,_that.productId,_that.variantId,_that.name,_that.variantAttribute,_that.quantity,_that.price,_that.subtotal,_that.image,_that.thumbnailImage,_that.color,_that.category,_that.model,_that.mainServiceType,_that.fabricLength,_that.attributes);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  int id, @JsonKey(name: 'product_id')  int productId, @JsonKey(name: 'variant_id')  int variantId, @JsonKey(name: 'product_name')  String name, @JsonKey(name: 'variant')  String? variantAttribute, @JsonKey(name: 'quantity')  int quantity, @JsonKey(name: 'price')  int price, @JsonKey(name: 'subtotal')  int subtotal, @JsonKey(name: 'image')  String? image, @JsonKey(name: 'thumbnail')  String? thumbnailImage, @JsonKey(name: 'color')  String? color, @JsonKey(name: 'category')  String? category, @JsonKey(name: 'model')  String? model, @JsonKey(name: 'main_category_name', fromJson: MainServiceType.fromString, toJson: MainServiceType.toJson)  MainServiceType? mainServiceType, @JsonKey(name: 'fabric_length', defaultValue: 0.0)  double fabricLength, @JsonKey(name: 'attributes')  ProductAttributesModel attributes)  $default,) {final _that = this;
switch (_that) {
case _ProductSaleInfoModel():
return $default(_that.id,_that.productId,_that.variantId,_that.name,_that.variantAttribute,_that.quantity,_that.price,_that.subtotal,_that.image,_that.thumbnailImage,_that.color,_that.category,_that.model,_that.mainServiceType,_that.fabricLength,_that.attributes);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id')  int id, @JsonKey(name: 'product_id')  int productId, @JsonKey(name: 'variant_id')  int variantId, @JsonKey(name: 'product_name')  String name, @JsonKey(name: 'variant')  String? variantAttribute, @JsonKey(name: 'quantity')  int quantity, @JsonKey(name: 'price')  int price, @JsonKey(name: 'subtotal')  int subtotal, @JsonKey(name: 'image')  String? image, @JsonKey(name: 'thumbnail')  String? thumbnailImage, @JsonKey(name: 'color')  String? color, @JsonKey(name: 'category')  String? category, @JsonKey(name: 'model')  String? model, @JsonKey(name: 'main_category_name', fromJson: MainServiceType.fromString, toJson: MainServiceType.toJson)  MainServiceType? mainServiceType, @JsonKey(name: 'fabric_length', defaultValue: 0.0)  double fabricLength, @JsonKey(name: 'attributes')  ProductAttributesModel attributes)?  $default,) {final _that = this;
switch (_that) {
case _ProductSaleInfoModel() when $default != null:
return $default(_that.id,_that.productId,_that.variantId,_that.name,_that.variantAttribute,_that.quantity,_that.price,_that.subtotal,_that.image,_that.thumbnailImage,_that.color,_that.category,_that.model,_that.mainServiceType,_that.fabricLength,_that.attributes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductSaleInfoModel implements ProductSaleInfoModel {
  const _ProductSaleInfoModel({@JsonKey(name: 'id') required this.id, @JsonKey(name: 'product_id') required this.productId, @JsonKey(name: 'variant_id') required this.variantId, @JsonKey(name: 'product_name') required this.name, @JsonKey(name: 'variant') this.variantAttribute, @JsonKey(name: 'quantity') required this.quantity, @JsonKey(name: 'price') required this.price, @JsonKey(name: 'subtotal') required this.subtotal, @JsonKey(name: 'image') this.image, @JsonKey(name: 'thumbnail') this.thumbnailImage, @JsonKey(name: 'color') this.color, @JsonKey(name: 'category') this.category, @JsonKey(name: 'model') this.model, @JsonKey(name: 'main_category_name', fromJson: MainServiceType.fromString, toJson: MainServiceType.toJson) this.mainServiceType, @JsonKey(name: 'fabric_length', defaultValue: 0.0) this.fabricLength = 0.0, @JsonKey(name: 'attributes') this.attributes = const ProductAttributesModel()});
  factory _ProductSaleInfoModel.fromJson(Map<String, dynamic> json) => _$ProductSaleInfoModelFromJson(json);

@override@JsonKey(name: 'id') final  int id;
@override@JsonKey(name: 'product_id') final  int productId;
@override@JsonKey(name: 'variant_id') final  int variantId;
@override@JsonKey(name: 'product_name') final  String name;
@override@JsonKey(name: 'variant') final  String? variantAttribute;
@override@JsonKey(name: 'quantity') final  int quantity;
@override@JsonKey(name: 'price') final  int price;
@override@JsonKey(name: 'subtotal') final  int subtotal;
@override@JsonKey(name: 'image') final  String? image;
@override@JsonKey(name: 'thumbnail') final  String? thumbnailImage;
@override@JsonKey(name: 'color') final  String? color;
@override@JsonKey(name: 'category') final  String? category;
@override@JsonKey(name: 'model') final  String? model;
@override@JsonKey(name: 'main_category_name', fromJson: MainServiceType.fromString, toJson: MainServiceType.toJson) final  MainServiceType? mainServiceType;
@override@JsonKey(name: 'fabric_length', defaultValue: 0.0) final  double fabricLength;
@override@JsonKey(name: 'attributes') final  ProductAttributesModel attributes;

/// Create a copy of ProductSaleInfoModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductSaleInfoModelCopyWith<_ProductSaleInfoModel> get copyWith => __$ProductSaleInfoModelCopyWithImpl<_ProductSaleInfoModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductSaleInfoModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductSaleInfoModel&&(identical(other.id, id) || other.id == id)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.variantId, variantId) || other.variantId == variantId)&&(identical(other.name, name) || other.name == name)&&(identical(other.variantAttribute, variantAttribute) || other.variantAttribute == variantAttribute)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.price, price) || other.price == price)&&(identical(other.subtotal, subtotal) || other.subtotal == subtotal)&&(identical(other.image, image) || other.image == image)&&(identical(other.thumbnailImage, thumbnailImage) || other.thumbnailImage == thumbnailImage)&&(identical(other.color, color) || other.color == color)&&(identical(other.category, category) || other.category == category)&&(identical(other.model, model) || other.model == model)&&(identical(other.mainServiceType, mainServiceType) || other.mainServiceType == mainServiceType)&&(identical(other.fabricLength, fabricLength) || other.fabricLength == fabricLength)&&(identical(other.attributes, attributes) || other.attributes == attributes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,productId,variantId,name,variantAttribute,quantity,price,subtotal,image,thumbnailImage,color,category,model,mainServiceType,fabricLength,attributes);
}

@override
String toString() {
    return 'ProductSaleInfoModel(id: $id, productId: $productId, variantId: $variantId, name: $name, variantAttribute: $variantAttribute, quantity: $quantity, price: $price, subtotal: $subtotal, image: $image, thumbnailImage: $thumbnailImage, color: $color, category: $category, model: $model, mainServiceType: $mainServiceType, fabricLength: $fabricLength, attributes: $attributes)';
}


}

/// @nodoc
abstract mixin class _$ProductSaleInfoModelCopyWith<$Res> implements $ProductSaleInfoModelCopyWith<$Res> {
  factory _$ProductSaleInfoModelCopyWith(_ProductSaleInfoModel value, $Res Function(_ProductSaleInfoModel) _then) = __$ProductSaleInfoModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id') int id,@JsonKey(name: 'product_id') int productId,@JsonKey(name: 'variant_id') int variantId,@JsonKey(name: 'product_name') String name,@JsonKey(name: 'variant') String? variantAttribute,@JsonKey(name: 'quantity') int quantity,@JsonKey(name: 'price') int price,@JsonKey(name: 'subtotal') int subtotal,@JsonKey(name: 'image') String? image,@JsonKey(name: 'thumbnail') String? thumbnailImage,@JsonKey(name: 'color') String? color,@JsonKey(name: 'category') String? category,@JsonKey(name: 'model') String? model,@JsonKey(name: 'main_category_name', fromJson: MainServiceType.fromString, toJson: MainServiceType.toJson) MainServiceType? mainServiceType,@JsonKey(name: 'fabric_length', defaultValue: 0.0) double fabricLength,@JsonKey(name: 'attributes') ProductAttributesModel attributes
});


@override $ProductAttributesModelCopyWith<$Res> get attributes;

}
/// @nodoc
class __$ProductSaleInfoModelCopyWithImpl<$Res>
    implements _$ProductSaleInfoModelCopyWith<$Res> {
  __$ProductSaleInfoModelCopyWithImpl(this._self, this._then);

  final _ProductSaleInfoModel _self;
  final $Res Function(_ProductSaleInfoModel) _then;

/// Create a copy of ProductSaleInfoModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? productId = null,Object? variantId = null,Object? name = null,Object? variantAttribute = freezed,Object? quantity = null,Object? price = null,Object? subtotal = null,Object? image = freezed,Object? thumbnailImage = freezed,Object? color = freezed,Object? category = freezed,Object? model = freezed,Object? mainServiceType = freezed,Object? fabricLength = null,Object? attributes = null,}) {
  return _then(_ProductSaleInfoModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,variantId: null == variantId ? _self.variantId : variantId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,variantAttribute: freezed == variantAttribute ? _self.variantAttribute : variantAttribute // ignore: cast_nullable_to_non_nullable
as String?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as int,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,thumbnailImage: freezed == thumbnailImage ? _self.thumbnailImage : thumbnailImage // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,mainServiceType: freezed == mainServiceType ? _self.mainServiceType : mainServiceType // ignore: cast_nullable_to_non_nullable
as MainServiceType?,fabricLength: null == fabricLength ? _self.fabricLength : fabricLength // ignore: cast_nullable_to_non_nullable
as double,attributes: null == attributes ? _self.attributes : attributes // ignore: cast_nullable_to_non_nullable
as ProductAttributesModel,
  ));
}

/// Create a copy of ProductSaleInfoModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductAttributesModelCopyWith<$Res> get attributes {
  
  return $ProductAttributesModelCopyWith<$Res>(_self.attributes, (value) {
    return _then(_self.copyWith(attributes: value));
  });
}
}

// dart format on
