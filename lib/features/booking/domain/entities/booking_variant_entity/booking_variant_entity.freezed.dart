// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_variant_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BookingVariantEntity {

 int get variantId; int get quantity;/// Line total (unit price × quantity × day multiplier).
 int get lineAmount; List<PersonMeasurementsEntity> get peopleMeasurements; String? get runningKilometers;
/// Create a copy of BookingVariantEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingVariantEntityCopyWith<BookingVariantEntity> get copyWith => _$BookingVariantEntityCopyWithImpl<BookingVariantEntity>(this as BookingVariantEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BookingVariantEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingVariantEntity&&(identical(other.variantId, _this.variantId) || other.variantId == _this.variantId)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.lineAmount, _this.lineAmount) || other.lineAmount == _this.lineAmount)&&const DeepCollectionEquality().equals(other.peopleMeasurements, _this.peopleMeasurements)&&(identical(other.runningKilometers, _this.runningKilometers) || other.runningKilometers == _this.runningKilometers));
}


@override
int get hashCode {
  final _this = this as BookingVariantEntity;
  return Object.hash(runtimeType,_this.variantId,_this.quantity,_this.lineAmount,const DeepCollectionEquality().hash(_this.peopleMeasurements),_this.runningKilometers);
}

@override
String toString() {
  final _this = this as BookingVariantEntity;
  return 'BookingVariantEntity(variantId: ${_this.variantId}, quantity: ${_this.quantity}, lineAmount: ${_this.lineAmount}, peopleMeasurements: ${_this.peopleMeasurements}, runningKilometers: ${_this.runningKilometers})';
}


}

/// @nodoc
abstract mixin class $BookingVariantEntityCopyWith<$Res>  {
  factory $BookingVariantEntityCopyWith(BookingVariantEntity value, $Res Function(BookingVariantEntity) _then) = _$BookingVariantEntityCopyWithImpl;
@useResult
$Res call({
 int variantId, int quantity, int lineAmount, List<PersonMeasurementsEntity> peopleMeasurements, String? runningKilometers
});




}
/// @nodoc
class _$BookingVariantEntityCopyWithImpl<$Res>
    implements $BookingVariantEntityCopyWith<$Res> {
  _$BookingVariantEntityCopyWithImpl(this._self, this._then);

  final BookingVariantEntity _self;
  final $Res Function(BookingVariantEntity) _then;

/// Create a copy of BookingVariantEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? variantId = null,Object? quantity = null,Object? lineAmount = null,Object? peopleMeasurements = null,Object? runningKilometers = freezed,}) {
  return _then(BookingVariantEntity(
variantId: null == variantId ? _self.variantId : variantId // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,lineAmount: null == lineAmount ? _self.lineAmount : lineAmount // ignore: cast_nullable_to_non_nullable
as int,peopleMeasurements: null == peopleMeasurements ? _self.peopleMeasurements : peopleMeasurements // ignore: cast_nullable_to_non_nullable
as List<PersonMeasurementsEntity>,runningKilometers: freezed == runningKilometers ? _self.runningKilometers : runningKilometers // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingVariantEntity].
extension BookingVariantEntityPatterns on BookingVariantEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingVariantEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingVariantEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingVariantEntity value)  $default,){
final _that = this;
switch (_that) {
case _BookingVariantEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingVariantEntity value)?  $default,){
final _that = this;
switch (_that) {
case _BookingVariantEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int variantId,  int quantity,  int lineAmount,  List<PersonMeasurementsEntity> peopleMeasurements,  String? runningKilometers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingVariantEntity() when $default != null:
return $default(_that.variantId,_that.quantity,_that.lineAmount,_that.peopleMeasurements,_that.runningKilometers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int variantId,  int quantity,  int lineAmount,  List<PersonMeasurementsEntity> peopleMeasurements,  String? runningKilometers)  $default,) {final _that = this;
switch (_that) {
case _BookingVariantEntity():
return $default(_that.variantId,_that.quantity,_that.lineAmount,_that.peopleMeasurements,_that.runningKilometers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int variantId,  int quantity,  int lineAmount,  List<PersonMeasurementsEntity> peopleMeasurements,  String? runningKilometers)?  $default,) {final _that = this;
switch (_that) {
case _BookingVariantEntity() when $default != null:
return $default(_that.variantId,_that.quantity,_that.lineAmount,_that.peopleMeasurements,_that.runningKilometers);case _:
  return null;

}
}

}

/// @nodoc


class _BookingVariantEntity implements BookingVariantEntity {
  const _BookingVariantEntity({required this.variantId, required this.quantity, required this.lineAmount,  List<PersonMeasurementsEntity> peopleMeasurements = const [], this.runningKilometers}): _peopleMeasurements = peopleMeasurements;
  

@override final  int variantId;
@override final  int quantity;
/// Line total (unit price × quantity × day multiplier).
@override final  int lineAmount;
 final  List<PersonMeasurementsEntity> _peopleMeasurements;
@override@JsonKey() List<PersonMeasurementsEntity> get peopleMeasurements {
  if (_peopleMeasurements is EqualUnmodifiableListView) return _peopleMeasurements;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_peopleMeasurements);
}

@override final  String? runningKilometers;

/// Create a copy of BookingVariantEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingVariantEntityCopyWith<_BookingVariantEntity> get copyWith => __$BookingVariantEntityCopyWithImpl<_BookingVariantEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingVariantEntity&&(identical(other.variantId, variantId) || other.variantId == variantId)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.lineAmount, lineAmount) || other.lineAmount == lineAmount)&&const DeepCollectionEquality().equals(other.peopleMeasurements, _peopleMeasurements)&&(identical(other.runningKilometers, runningKilometers) || other.runningKilometers == runningKilometers));
}


@override
int get hashCode {
    return Object.hash(runtimeType,variantId,quantity,lineAmount,const DeepCollectionEquality().hash(_peopleMeasurements),runningKilometers);
}

@override
String toString() {
    return 'BookingVariantEntity(variantId: $variantId, quantity: $quantity, lineAmount: $lineAmount, peopleMeasurements: $peopleMeasurements, runningKilometers: $runningKilometers)';
}


}

/// @nodoc
abstract mixin class _$BookingVariantEntityCopyWith<$Res> implements $BookingVariantEntityCopyWith<$Res> {
  factory _$BookingVariantEntityCopyWith(_BookingVariantEntity value, $Res Function(_BookingVariantEntity) _then) = __$BookingVariantEntityCopyWithImpl;
@override @useResult
$Res call({
 int variantId, int quantity, int lineAmount, List<PersonMeasurementsEntity> peopleMeasurements, String? runningKilometers
});




}
/// @nodoc
class __$BookingVariantEntityCopyWithImpl<$Res>
    implements _$BookingVariantEntityCopyWith<$Res> {
  __$BookingVariantEntityCopyWithImpl(this._self, this._then);

  final _BookingVariantEntity _self;
  final $Res Function(_BookingVariantEntity) _then;

/// Create a copy of BookingVariantEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? variantId = null,Object? quantity = null,Object? lineAmount = null,Object? peopleMeasurements = null,Object? runningKilometers = freezed,}) {
  return _then(_BookingVariantEntity(
variantId: null == variantId ? _self.variantId : variantId // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,lineAmount: null == lineAmount ? _self.lineAmount : lineAmount // ignore: cast_nullable_to_non_nullable
as int,peopleMeasurements: null == peopleMeasurements ? _self._peopleMeasurements : peopleMeasurements // ignore: cast_nullable_to_non_nullable
as List<PersonMeasurementsEntity>,runningKilometers: freezed == runningKilometers ? _self.runningKilometers : runningKilometers // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
