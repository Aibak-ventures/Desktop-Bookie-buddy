// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_variant_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductVariantModel {

 int get id;/// E.g. "S, L, XL, XXL"
 String get attribute; int get stock;@JsonKey(name: 'remaining_stock') int? get remainingStock;@JsonKey(name: 'price') int? get price;@JsonKey(name: 'sale_price') int? get salePrice;@JsonKey(name: 'external_qr_code') String? get externalQrCode;/// Bookings holding this variant on the checked dates (availability
/// check only).
@JsonKey(name: 'conflicts', includeToJson: false) List<ProductVariantConflictModel> get conflicts;
/// Create a copy of ProductVariantModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductVariantModelCopyWith<ProductVariantModel> get copyWith => _$ProductVariantModelCopyWithImpl<ProductVariantModel>(this as ProductVariantModel, _$identity);

  /// Serializes this ProductVariantModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductVariantModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductVariantModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.attribute, _this.attribute) || other.attribute == _this.attribute)&&(identical(other.stock, _this.stock) || other.stock == _this.stock)&&(identical(other.remainingStock, _this.remainingStock) || other.remainingStock == _this.remainingStock)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.salePrice, _this.salePrice) || other.salePrice == _this.salePrice)&&(identical(other.externalQrCode, _this.externalQrCode) || other.externalQrCode == _this.externalQrCode)&&const DeepCollectionEquality().equals(other.conflicts, _this.conflicts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductVariantModel;
  return Object.hash(runtimeType,_this.id,_this.attribute,_this.stock,_this.remainingStock,_this.price,_this.salePrice,_this.externalQrCode,const DeepCollectionEquality().hash(_this.conflicts));
}

@override
String toString() {
  final _this = this as ProductVariantModel;
  return 'ProductVariantModel(id: ${_this.id}, attribute: ${_this.attribute}, stock: ${_this.stock}, remainingStock: ${_this.remainingStock}, price: ${_this.price}, salePrice: ${_this.salePrice}, externalQrCode: ${_this.externalQrCode}, conflicts: ${_this.conflicts})';
}


}

/// @nodoc
abstract mixin class $ProductVariantModelCopyWith<$Res>  {
  factory $ProductVariantModelCopyWith(ProductVariantModel value, $Res Function(ProductVariantModel) _then) = _$ProductVariantModelCopyWithImpl;
@useResult
$Res call({
 int id, String attribute, int stock,@JsonKey(name: 'remaining_stock') int? remainingStock,@JsonKey(name: 'price') int? price,@JsonKey(name: 'sale_price') int? salePrice,@JsonKey(name: 'external_qr_code') String? externalQrCode,@JsonKey(name: 'conflicts', includeToJson: false) List<ProductVariantConflictModel> conflicts
});




}
/// @nodoc
class _$ProductVariantModelCopyWithImpl<$Res>
    implements $ProductVariantModelCopyWith<$Res> {
  _$ProductVariantModelCopyWithImpl(this._self, this._then);

  final ProductVariantModel _self;
  final $Res Function(ProductVariantModel) _then;

/// Create a copy of ProductVariantModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? attribute = null,Object? stock = null,Object? remainingStock = freezed,Object? price = freezed,Object? salePrice = freezed,Object? externalQrCode = freezed,Object? conflicts = null,}) {
  return _then(ProductVariantModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,attribute: null == attribute ? _self.attribute : attribute // ignore: cast_nullable_to_non_nullable
as String,stock: null == stock ? _self.stock : stock // ignore: cast_nullable_to_non_nullable
as int,remainingStock: freezed == remainingStock ? _self.remainingStock : remainingStock // ignore: cast_nullable_to_non_nullable
as int?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int?,salePrice: freezed == salePrice ? _self.salePrice : salePrice // ignore: cast_nullable_to_non_nullable
as int?,externalQrCode: freezed == externalQrCode ? _self.externalQrCode : externalQrCode // ignore: cast_nullable_to_non_nullable
as String?,conflicts: null == conflicts ? _self.conflicts : conflicts // ignore: cast_nullable_to_non_nullable
as List<ProductVariantConflictModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductVariantModel].
extension ProductVariantModelPatterns on ProductVariantModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductVariantModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductVariantModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductVariantModel value)  $default,){
final _that = this;
switch (_that) {
case _ProductVariantModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductVariantModel value)?  $default,){
final _that = this;
switch (_that) {
case _ProductVariantModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String attribute,  int stock, @JsonKey(name: 'remaining_stock')  int? remainingStock, @JsonKey(name: 'price')  int? price, @JsonKey(name: 'sale_price')  int? salePrice, @JsonKey(name: 'external_qr_code')  String? externalQrCode, @JsonKey(name: 'conflicts', includeToJson: false)  List<ProductVariantConflictModel> conflicts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductVariantModel() when $default != null:
return $default(_that.id,_that.attribute,_that.stock,_that.remainingStock,_that.price,_that.salePrice,_that.externalQrCode,_that.conflicts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String attribute,  int stock, @JsonKey(name: 'remaining_stock')  int? remainingStock, @JsonKey(name: 'price')  int? price, @JsonKey(name: 'sale_price')  int? salePrice, @JsonKey(name: 'external_qr_code')  String? externalQrCode, @JsonKey(name: 'conflicts', includeToJson: false)  List<ProductVariantConflictModel> conflicts)  $default,) {final _that = this;
switch (_that) {
case _ProductVariantModel():
return $default(_that.id,_that.attribute,_that.stock,_that.remainingStock,_that.price,_that.salePrice,_that.externalQrCode,_that.conflicts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String attribute,  int stock, @JsonKey(name: 'remaining_stock')  int? remainingStock, @JsonKey(name: 'price')  int? price, @JsonKey(name: 'sale_price')  int? salePrice, @JsonKey(name: 'external_qr_code')  String? externalQrCode, @JsonKey(name: 'conflicts', includeToJson: false)  List<ProductVariantConflictModel> conflicts)?  $default,) {final _that = this;
switch (_that) {
case _ProductVariantModel() when $default != null:
return $default(_that.id,_that.attribute,_that.stock,_that.remainingStock,_that.price,_that.salePrice,_that.externalQrCode,_that.conflicts);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductVariantModel implements ProductVariantModel {
  const _ProductVariantModel({required this.id, required this.attribute, required this.stock, @JsonKey(name: 'remaining_stock') this.remainingStock, @JsonKey(name: 'price') this.price, @JsonKey(name: 'sale_price') this.salePrice, @JsonKey(name: 'external_qr_code') this.externalQrCode, @JsonKey(name: 'conflicts', includeToJson: false)  List<ProductVariantConflictModel> conflicts = const []}): _conflicts = conflicts;
  factory _ProductVariantModel.fromJson(Map<String, dynamic> json) => _$ProductVariantModelFromJson(json);

@override final  int id;
/// E.g. "S, L, XL, XXL"
@override final  String attribute;
@override final  int stock;
@override@JsonKey(name: 'remaining_stock') final  int? remainingStock;
@override@JsonKey(name: 'price') final  int? price;
@override@JsonKey(name: 'sale_price') final  int? salePrice;
@override@JsonKey(name: 'external_qr_code') final  String? externalQrCode;
/// Bookings holding this variant on the checked dates (availability
/// check only).
 final  List<ProductVariantConflictModel> _conflicts;
/// Bookings holding this variant on the checked dates (availability
/// check only).
@override@JsonKey(name: 'conflicts', includeToJson: false) List<ProductVariantConflictModel> get conflicts {
  if (_conflicts is EqualUnmodifiableListView) return _conflicts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_conflicts);
}


/// Create a copy of ProductVariantModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductVariantModelCopyWith<_ProductVariantModel> get copyWith => __$ProductVariantModelCopyWithImpl<_ProductVariantModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductVariantModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductVariantModel&&(identical(other.id, id) || other.id == id)&&(identical(other.attribute, attribute) || other.attribute == attribute)&&(identical(other.stock, stock) || other.stock == stock)&&(identical(other.remainingStock, remainingStock) || other.remainingStock == remainingStock)&&(identical(other.price, price) || other.price == price)&&(identical(other.salePrice, salePrice) || other.salePrice == salePrice)&&(identical(other.externalQrCode, externalQrCode) || other.externalQrCode == externalQrCode)&&const DeepCollectionEquality().equals(other.conflicts, _conflicts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,attribute,stock,remainingStock,price,salePrice,externalQrCode,const DeepCollectionEquality().hash(_conflicts));
}

@override
String toString() {
    return 'ProductVariantModel(id: $id, attribute: $attribute, stock: $stock, remainingStock: $remainingStock, price: $price, salePrice: $salePrice, externalQrCode: $externalQrCode, conflicts: $conflicts)';
}


}

/// @nodoc
abstract mixin class _$ProductVariantModelCopyWith<$Res> implements $ProductVariantModelCopyWith<$Res> {
  factory _$ProductVariantModelCopyWith(_ProductVariantModel value, $Res Function(_ProductVariantModel) _then) = __$ProductVariantModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String attribute, int stock,@JsonKey(name: 'remaining_stock') int? remainingStock,@JsonKey(name: 'price') int? price,@JsonKey(name: 'sale_price') int? salePrice,@JsonKey(name: 'external_qr_code') String? externalQrCode,@JsonKey(name: 'conflicts', includeToJson: false) List<ProductVariantConflictModel> conflicts
});




}
/// @nodoc
class __$ProductVariantModelCopyWithImpl<$Res>
    implements _$ProductVariantModelCopyWith<$Res> {
  __$ProductVariantModelCopyWithImpl(this._self, this._then);

  final _ProductVariantModel _self;
  final $Res Function(_ProductVariantModel) _then;

/// Create a copy of ProductVariantModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? attribute = null,Object? stock = null,Object? remainingStock = freezed,Object? price = freezed,Object? salePrice = freezed,Object? externalQrCode = freezed,Object? conflicts = null,}) {
  return _then(_ProductVariantModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,attribute: null == attribute ? _self.attribute : attribute // ignore: cast_nullable_to_non_nullable
as String,stock: null == stock ? _self.stock : stock // ignore: cast_nullable_to_non_nullable
as int,remainingStock: freezed == remainingStock ? _self.remainingStock : remainingStock // ignore: cast_nullable_to_non_nullable
as int?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int?,salePrice: freezed == salePrice ? _self.salePrice : salePrice // ignore: cast_nullable_to_non_nullable
as int?,externalQrCode: freezed == externalQrCode ? _self.externalQrCode : externalQrCode // ignore: cast_nullable_to_non_nullable
as String?,conflicts: null == conflicts ? _self._conflicts : conflicts // ignore: cast_nullable_to_non_nullable
as List<ProductVariantConflictModel>,
  ));
}


}

// dart format on
