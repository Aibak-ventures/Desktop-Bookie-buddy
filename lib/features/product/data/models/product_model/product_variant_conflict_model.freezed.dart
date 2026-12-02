// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_variant_conflict_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductVariantConflictModel {

@JsonKey(name: 'booking_id') int get bookingId;@JsonKey(name: 'shop_booking_id') String? get shopBookingId;/// `dd-MM-yyyy HH:mm:ss`, like the other three dates.
@JsonKey(name: 'pickup_at') String? get pickupAt;@JsonKey(name: 'return_at') String? get returnAt;@JsonKey(name: 'blocked_until') String? get blockedUntil;@JsonKey(name: 'quantity') int get quantity;@JsonKey(name: 'delivery_status') String? get deliveryStatus;@JsonKey(name: 'client_name') String? get clientName;
/// Create a copy of ProductVariantConflictModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductVariantConflictModelCopyWith<ProductVariantConflictModel> get copyWith => _$ProductVariantConflictModelCopyWithImpl<ProductVariantConflictModel>(this as ProductVariantConflictModel, _$identity);

  /// Serializes this ProductVariantConflictModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductVariantConflictModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductVariantConflictModel&&(identical(other.bookingId, _this.bookingId) || other.bookingId == _this.bookingId)&&(identical(other.shopBookingId, _this.shopBookingId) || other.shopBookingId == _this.shopBookingId)&&(identical(other.pickupAt, _this.pickupAt) || other.pickupAt == _this.pickupAt)&&(identical(other.returnAt, _this.returnAt) || other.returnAt == _this.returnAt)&&(identical(other.blockedUntil, _this.blockedUntil) || other.blockedUntil == _this.blockedUntil)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.deliveryStatus, _this.deliveryStatus) || other.deliveryStatus == _this.deliveryStatus)&&(identical(other.clientName, _this.clientName) || other.clientName == _this.clientName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductVariantConflictModel;
  return Object.hash(runtimeType,_this.bookingId,_this.shopBookingId,_this.pickupAt,_this.returnAt,_this.blockedUntil,_this.quantity,_this.deliveryStatus,_this.clientName);
}

@override
String toString() {
  final _this = this as ProductVariantConflictModel;
  return 'ProductVariantConflictModel(bookingId: ${_this.bookingId}, shopBookingId: ${_this.shopBookingId}, pickupAt: ${_this.pickupAt}, returnAt: ${_this.returnAt}, blockedUntil: ${_this.blockedUntil}, quantity: ${_this.quantity}, deliveryStatus: ${_this.deliveryStatus}, clientName: ${_this.clientName})';
}


}

/// @nodoc
abstract mixin class $ProductVariantConflictModelCopyWith<$Res>  {
  factory $ProductVariantConflictModelCopyWith(ProductVariantConflictModel value, $Res Function(ProductVariantConflictModel) _then) = _$ProductVariantConflictModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'booking_id') int bookingId,@JsonKey(name: 'shop_booking_id') String? shopBookingId,@JsonKey(name: 'pickup_at') String? pickupAt,@JsonKey(name: 'return_at') String? returnAt,@JsonKey(name: 'blocked_until') String? blockedUntil,@JsonKey(name: 'quantity') int quantity,@JsonKey(name: 'delivery_status') String? deliveryStatus,@JsonKey(name: 'client_name') String? clientName
});




}
/// @nodoc
class _$ProductVariantConflictModelCopyWithImpl<$Res>
    implements $ProductVariantConflictModelCopyWith<$Res> {
  _$ProductVariantConflictModelCopyWithImpl(this._self, this._then);

  final ProductVariantConflictModel _self;
  final $Res Function(ProductVariantConflictModel) _then;

/// Create a copy of ProductVariantConflictModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bookingId = null,Object? shopBookingId = freezed,Object? pickupAt = freezed,Object? returnAt = freezed,Object? blockedUntil = freezed,Object? quantity = null,Object? deliveryStatus = freezed,Object? clientName = freezed,}) {
  return _then(ProductVariantConflictModel(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,shopBookingId: freezed == shopBookingId ? _self.shopBookingId : shopBookingId // ignore: cast_nullable_to_non_nullable
as String?,pickupAt: freezed == pickupAt ? _self.pickupAt : pickupAt // ignore: cast_nullable_to_non_nullable
as String?,returnAt: freezed == returnAt ? _self.returnAt : returnAt // ignore: cast_nullable_to_non_nullable
as String?,blockedUntil: freezed == blockedUntil ? _self.blockedUntil : blockedUntil // ignore: cast_nullable_to_non_nullable
as String?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,deliveryStatus: freezed == deliveryStatus ? _self.deliveryStatus : deliveryStatus // ignore: cast_nullable_to_non_nullable
as String?,clientName: freezed == clientName ? _self.clientName : clientName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductVariantConflictModel].
extension ProductVariantConflictModelPatterns on ProductVariantConflictModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductVariantConflictModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductVariantConflictModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductVariantConflictModel value)  $default,){
final _that = this;
switch (_that) {
case _ProductVariantConflictModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductVariantConflictModel value)?  $default,){
final _that = this;
switch (_that) {
case _ProductVariantConflictModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'booking_id')  int bookingId, @JsonKey(name: 'shop_booking_id')  String? shopBookingId, @JsonKey(name: 'pickup_at')  String? pickupAt, @JsonKey(name: 'return_at')  String? returnAt, @JsonKey(name: 'blocked_until')  String? blockedUntil, @JsonKey(name: 'quantity')  int quantity, @JsonKey(name: 'delivery_status')  String? deliveryStatus, @JsonKey(name: 'client_name')  String? clientName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductVariantConflictModel() when $default != null:
return $default(_that.bookingId,_that.shopBookingId,_that.pickupAt,_that.returnAt,_that.blockedUntil,_that.quantity,_that.deliveryStatus,_that.clientName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'booking_id')  int bookingId, @JsonKey(name: 'shop_booking_id')  String? shopBookingId, @JsonKey(name: 'pickup_at')  String? pickupAt, @JsonKey(name: 'return_at')  String? returnAt, @JsonKey(name: 'blocked_until')  String? blockedUntil, @JsonKey(name: 'quantity')  int quantity, @JsonKey(name: 'delivery_status')  String? deliveryStatus, @JsonKey(name: 'client_name')  String? clientName)  $default,) {final _that = this;
switch (_that) {
case _ProductVariantConflictModel():
return $default(_that.bookingId,_that.shopBookingId,_that.pickupAt,_that.returnAt,_that.blockedUntil,_that.quantity,_that.deliveryStatus,_that.clientName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'booking_id')  int bookingId, @JsonKey(name: 'shop_booking_id')  String? shopBookingId, @JsonKey(name: 'pickup_at')  String? pickupAt, @JsonKey(name: 'return_at')  String? returnAt, @JsonKey(name: 'blocked_until')  String? blockedUntil, @JsonKey(name: 'quantity')  int quantity, @JsonKey(name: 'delivery_status')  String? deliveryStatus, @JsonKey(name: 'client_name')  String? clientName)?  $default,) {final _that = this;
switch (_that) {
case _ProductVariantConflictModel() when $default != null:
return $default(_that.bookingId,_that.shopBookingId,_that.pickupAt,_that.returnAt,_that.blockedUntil,_that.quantity,_that.deliveryStatus,_that.clientName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductVariantConflictModel implements ProductVariantConflictModel {
  const _ProductVariantConflictModel({@JsonKey(name: 'booking_id') required this.bookingId, @JsonKey(name: 'shop_booking_id') this.shopBookingId, @JsonKey(name: 'pickup_at') this.pickupAt, @JsonKey(name: 'return_at') this.returnAt, @JsonKey(name: 'blocked_until') this.blockedUntil, @JsonKey(name: 'quantity') this.quantity = 0, @JsonKey(name: 'delivery_status') this.deliveryStatus, @JsonKey(name: 'client_name') this.clientName});
  factory _ProductVariantConflictModel.fromJson(Map<String, dynamic> json) => _$ProductVariantConflictModelFromJson(json);

@override@JsonKey(name: 'booking_id') final  int bookingId;
@override@JsonKey(name: 'shop_booking_id') final  String? shopBookingId;
/// `dd-MM-yyyy HH:mm:ss`, like the other three dates.
@override@JsonKey(name: 'pickup_at') final  String? pickupAt;
@override@JsonKey(name: 'return_at') final  String? returnAt;
@override@JsonKey(name: 'blocked_until') final  String? blockedUntil;
@override@JsonKey(name: 'quantity') final  int quantity;
@override@JsonKey(name: 'delivery_status') final  String? deliveryStatus;
@override@JsonKey(name: 'client_name') final  String? clientName;

/// Create a copy of ProductVariantConflictModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductVariantConflictModelCopyWith<_ProductVariantConflictModel> get copyWith => __$ProductVariantConflictModelCopyWithImpl<_ProductVariantConflictModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductVariantConflictModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductVariantConflictModel&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.shopBookingId, shopBookingId) || other.shopBookingId == shopBookingId)&&(identical(other.pickupAt, pickupAt) || other.pickupAt == pickupAt)&&(identical(other.returnAt, returnAt) || other.returnAt == returnAt)&&(identical(other.blockedUntil, blockedUntil) || other.blockedUntil == blockedUntil)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.deliveryStatus, deliveryStatus) || other.deliveryStatus == deliveryStatus)&&(identical(other.clientName, clientName) || other.clientName == clientName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,bookingId,shopBookingId,pickupAt,returnAt,blockedUntil,quantity,deliveryStatus,clientName);
}

@override
String toString() {
    return 'ProductVariantConflictModel(bookingId: $bookingId, shopBookingId: $shopBookingId, pickupAt: $pickupAt, returnAt: $returnAt, blockedUntil: $blockedUntil, quantity: $quantity, deliveryStatus: $deliveryStatus, clientName: $clientName)';
}


}

/// @nodoc
abstract mixin class _$ProductVariantConflictModelCopyWith<$Res> implements $ProductVariantConflictModelCopyWith<$Res> {
  factory _$ProductVariantConflictModelCopyWith(_ProductVariantConflictModel value, $Res Function(_ProductVariantConflictModel) _then) = __$ProductVariantConflictModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'booking_id') int bookingId,@JsonKey(name: 'shop_booking_id') String? shopBookingId,@JsonKey(name: 'pickup_at') String? pickupAt,@JsonKey(name: 'return_at') String? returnAt,@JsonKey(name: 'blocked_until') String? blockedUntil,@JsonKey(name: 'quantity') int quantity,@JsonKey(name: 'delivery_status') String? deliveryStatus,@JsonKey(name: 'client_name') String? clientName
});




}
/// @nodoc
class __$ProductVariantConflictModelCopyWithImpl<$Res>
    implements _$ProductVariantConflictModelCopyWith<$Res> {
  __$ProductVariantConflictModelCopyWithImpl(this._self, this._then);

  final _ProductVariantConflictModel _self;
  final $Res Function(_ProductVariantConflictModel) _then;

/// Create a copy of ProductVariantConflictModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookingId = null,Object? shopBookingId = freezed,Object? pickupAt = freezed,Object? returnAt = freezed,Object? blockedUntil = freezed,Object? quantity = null,Object? deliveryStatus = freezed,Object? clientName = freezed,}) {
  return _then(_ProductVariantConflictModel(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,shopBookingId: freezed == shopBookingId ? _self.shopBookingId : shopBookingId // ignore: cast_nullable_to_non_nullable
as String?,pickupAt: freezed == pickupAt ? _self.pickupAt : pickupAt // ignore: cast_nullable_to_non_nullable
as String?,returnAt: freezed == returnAt ? _self.returnAt : returnAt // ignore: cast_nullable_to_non_nullable
as String?,blockedUntil: freezed == blockedUntil ? _self.blockedUntil : blockedUntil // ignore: cast_nullable_to_non_nullable
as String?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,deliveryStatus: freezed == deliveryStatus ? _self.deliveryStatus : deliveryStatus // ignore: cast_nullable_to_non_nullable
as String?,clientName: freezed == clientName ? _self.clientName : clientName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
