// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_variant_conflict_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductVariantConflictEntity {

 int get bookingId;/// The invoice id shown to the user, e.g. "#BK0045".
 String? get invoiceId; DateTime? get pickupAt; DateTime? get returnAt;/// The return plus the cooling period: when the variant is free again.
 DateTime? get blockedUntil; int get quantity; DeliveryStatus? get deliveryStatus; String? get clientName;
/// Create a copy of ProductVariantConflictEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductVariantConflictEntityCopyWith<ProductVariantConflictEntity> get copyWith => _$ProductVariantConflictEntityCopyWithImpl<ProductVariantConflictEntity>(this as ProductVariantConflictEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProductVariantConflictEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductVariantConflictEntity&&(identical(other.bookingId, _this.bookingId) || other.bookingId == _this.bookingId)&&(identical(other.invoiceId, _this.invoiceId) || other.invoiceId == _this.invoiceId)&&(identical(other.pickupAt, _this.pickupAt) || other.pickupAt == _this.pickupAt)&&(identical(other.returnAt, _this.returnAt) || other.returnAt == _this.returnAt)&&(identical(other.blockedUntil, _this.blockedUntil) || other.blockedUntil == _this.blockedUntil)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.deliveryStatus, _this.deliveryStatus) || other.deliveryStatus == _this.deliveryStatus)&&(identical(other.clientName, _this.clientName) || other.clientName == _this.clientName));
}


@override
int get hashCode {
  final _this = this as ProductVariantConflictEntity;
  return Object.hash(runtimeType,_this.bookingId,_this.invoiceId,_this.pickupAt,_this.returnAt,_this.blockedUntil,_this.quantity,_this.deliveryStatus,_this.clientName);
}

@override
String toString() {
  final _this = this as ProductVariantConflictEntity;
  return 'ProductVariantConflictEntity(bookingId: ${_this.bookingId}, invoiceId: ${_this.invoiceId}, pickupAt: ${_this.pickupAt}, returnAt: ${_this.returnAt}, blockedUntil: ${_this.blockedUntil}, quantity: ${_this.quantity}, deliveryStatus: ${_this.deliveryStatus}, clientName: ${_this.clientName})';
}


}

/// @nodoc
abstract mixin class $ProductVariantConflictEntityCopyWith<$Res>  {
  factory $ProductVariantConflictEntityCopyWith(ProductVariantConflictEntity value, $Res Function(ProductVariantConflictEntity) _then) = _$ProductVariantConflictEntityCopyWithImpl;
@useResult
$Res call({
 int bookingId, String? invoiceId, DateTime? pickupAt, DateTime? returnAt, DateTime? blockedUntil, int quantity, DeliveryStatus? deliveryStatus, String? clientName
});




}
/// @nodoc
class _$ProductVariantConflictEntityCopyWithImpl<$Res>
    implements $ProductVariantConflictEntityCopyWith<$Res> {
  _$ProductVariantConflictEntityCopyWithImpl(this._self, this._then);

  final ProductVariantConflictEntity _self;
  final $Res Function(ProductVariantConflictEntity) _then;

/// Create a copy of ProductVariantConflictEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bookingId = null,Object? invoiceId = freezed,Object? pickupAt = freezed,Object? returnAt = freezed,Object? blockedUntil = freezed,Object? quantity = null,Object? deliveryStatus = freezed,Object? clientName = freezed,}) {
  return _then(ProductVariantConflictEntity(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,invoiceId: freezed == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String?,pickupAt: freezed == pickupAt ? _self.pickupAt : pickupAt // ignore: cast_nullable_to_non_nullable
as DateTime?,returnAt: freezed == returnAt ? _self.returnAt : returnAt // ignore: cast_nullable_to_non_nullable
as DateTime?,blockedUntil: freezed == blockedUntil ? _self.blockedUntil : blockedUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,deliveryStatus: freezed == deliveryStatus ? _self.deliveryStatus : deliveryStatus // ignore: cast_nullable_to_non_nullable
as DeliveryStatus?,clientName: freezed == clientName ? _self.clientName : clientName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductVariantConflictEntity].
extension ProductVariantConflictEntityPatterns on ProductVariantConflictEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductVariantConflictEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductVariantConflictEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductVariantConflictEntity value)  $default,){
final _that = this;
switch (_that) {
case _ProductVariantConflictEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductVariantConflictEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ProductVariantConflictEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int bookingId,  String? invoiceId,  DateTime? pickupAt,  DateTime? returnAt,  DateTime? blockedUntil,  int quantity,  DeliveryStatus? deliveryStatus,  String? clientName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductVariantConflictEntity() when $default != null:
return $default(_that.bookingId,_that.invoiceId,_that.pickupAt,_that.returnAt,_that.blockedUntil,_that.quantity,_that.deliveryStatus,_that.clientName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int bookingId,  String? invoiceId,  DateTime? pickupAt,  DateTime? returnAt,  DateTime? blockedUntil,  int quantity,  DeliveryStatus? deliveryStatus,  String? clientName)  $default,) {final _that = this;
switch (_that) {
case _ProductVariantConflictEntity():
return $default(_that.bookingId,_that.invoiceId,_that.pickupAt,_that.returnAt,_that.blockedUntil,_that.quantity,_that.deliveryStatus,_that.clientName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int bookingId,  String? invoiceId,  DateTime? pickupAt,  DateTime? returnAt,  DateTime? blockedUntil,  int quantity,  DeliveryStatus? deliveryStatus,  String? clientName)?  $default,) {final _that = this;
switch (_that) {
case _ProductVariantConflictEntity() when $default != null:
return $default(_that.bookingId,_that.invoiceId,_that.pickupAt,_that.returnAt,_that.blockedUntil,_that.quantity,_that.deliveryStatus,_that.clientName);case _:
  return null;

}
}

}

/// @nodoc


class _ProductVariantConflictEntity implements ProductVariantConflictEntity {
  const _ProductVariantConflictEntity({required this.bookingId, this.invoiceId, this.pickupAt, this.returnAt, this.blockedUntil, this.quantity = 0, this.deliveryStatus, this.clientName});
  

@override final  int bookingId;
/// The invoice id shown to the user, e.g. "#BK0045".
@override final  String? invoiceId;
@override final  DateTime? pickupAt;
@override final  DateTime? returnAt;
/// The return plus the cooling period: when the variant is free again.
@override final  DateTime? blockedUntil;
@override@JsonKey() final  int quantity;
@override final  DeliveryStatus? deliveryStatus;
@override final  String? clientName;

/// Create a copy of ProductVariantConflictEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductVariantConflictEntityCopyWith<_ProductVariantConflictEntity> get copyWith => __$ProductVariantConflictEntityCopyWithImpl<_ProductVariantConflictEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductVariantConflictEntity&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.invoiceId, invoiceId) || other.invoiceId == invoiceId)&&(identical(other.pickupAt, pickupAt) || other.pickupAt == pickupAt)&&(identical(other.returnAt, returnAt) || other.returnAt == returnAt)&&(identical(other.blockedUntil, blockedUntil) || other.blockedUntil == blockedUntil)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.deliveryStatus, deliveryStatus) || other.deliveryStatus == deliveryStatus)&&(identical(other.clientName, clientName) || other.clientName == clientName));
}


@override
int get hashCode {
    return Object.hash(runtimeType,bookingId,invoiceId,pickupAt,returnAt,blockedUntil,quantity,deliveryStatus,clientName);
}

@override
String toString() {
    return 'ProductVariantConflictEntity(bookingId: $bookingId, invoiceId: $invoiceId, pickupAt: $pickupAt, returnAt: $returnAt, blockedUntil: $blockedUntil, quantity: $quantity, deliveryStatus: $deliveryStatus, clientName: $clientName)';
}


}

/// @nodoc
abstract mixin class _$ProductVariantConflictEntityCopyWith<$Res> implements $ProductVariantConflictEntityCopyWith<$Res> {
  factory _$ProductVariantConflictEntityCopyWith(_ProductVariantConflictEntity value, $Res Function(_ProductVariantConflictEntity) _then) = __$ProductVariantConflictEntityCopyWithImpl;
@override @useResult
$Res call({
 int bookingId, String? invoiceId, DateTime? pickupAt, DateTime? returnAt, DateTime? blockedUntil, int quantity, DeliveryStatus? deliveryStatus, String? clientName
});




}
/// @nodoc
class __$ProductVariantConflictEntityCopyWithImpl<$Res>
    implements _$ProductVariantConflictEntityCopyWith<$Res> {
  __$ProductVariantConflictEntityCopyWithImpl(this._self, this._then);

  final _ProductVariantConflictEntity _self;
  final $Res Function(_ProductVariantConflictEntity) _then;

/// Create a copy of ProductVariantConflictEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookingId = null,Object? invoiceId = freezed,Object? pickupAt = freezed,Object? returnAt = freezed,Object? blockedUntil = freezed,Object? quantity = null,Object? deliveryStatus = freezed,Object? clientName = freezed,}) {
  return _then(_ProductVariantConflictEntity(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,invoiceId: freezed == invoiceId ? _self.invoiceId : invoiceId // ignore: cast_nullable_to_non_nullable
as String?,pickupAt: freezed == pickupAt ? _self.pickupAt : pickupAt // ignore: cast_nullable_to_non_nullable
as DateTime?,returnAt: freezed == returnAt ? _self.returnAt : returnAt // ignore: cast_nullable_to_non_nullable
as DateTime?,blockedUntil: freezed == blockedUntil ? _self.blockedUntil : blockedUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,deliveryStatus: freezed == deliveryStatus ? _self.deliveryStatus : deliveryStatus // ignore: cast_nullable_to_non_nullable
as DeliveryStatus?,clientName: freezed == clientName ? _self.clientName : clientName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
