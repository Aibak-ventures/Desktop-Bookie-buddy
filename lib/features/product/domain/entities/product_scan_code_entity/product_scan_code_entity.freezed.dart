// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_scan_code_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductScanCodeEntity {

/// The code as scanned, trimmed.
 String get raw;/// The variant one of our labels names; `null` for external barcodes.
 int? get variantId;
/// Create a copy of ProductScanCodeEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductScanCodeEntityCopyWith<ProductScanCodeEntity> get copyWith => _$ProductScanCodeEntityCopyWithImpl<ProductScanCodeEntity>(this as ProductScanCodeEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProductScanCodeEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductScanCodeEntity&&(identical(other.raw, _this.raw) || other.raw == _this.raw)&&(identical(other.variantId, _this.variantId) || other.variantId == _this.variantId));
}


@override
int get hashCode {
  final _this = this as ProductScanCodeEntity;
  return Object.hash(runtimeType,_this.raw,_this.variantId);
}

@override
String toString() {
  final _this = this as ProductScanCodeEntity;
  return 'ProductScanCodeEntity(raw: ${_this.raw}, variantId: ${_this.variantId})';
}


}

/// @nodoc
abstract mixin class $ProductScanCodeEntityCopyWith<$Res>  {
  factory $ProductScanCodeEntityCopyWith(ProductScanCodeEntity value, $Res Function(ProductScanCodeEntity) _then) = _$ProductScanCodeEntityCopyWithImpl;
@useResult
$Res call({
 String raw, int? variantId
});




}
/// @nodoc
class _$ProductScanCodeEntityCopyWithImpl<$Res>
    implements $ProductScanCodeEntityCopyWith<$Res> {
  _$ProductScanCodeEntityCopyWithImpl(this._self, this._then);

  final ProductScanCodeEntity _self;
  final $Res Function(ProductScanCodeEntity) _then;

/// Create a copy of ProductScanCodeEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? raw = null,Object? variantId = freezed,}) {
  return _then(ProductScanCodeEntity(
raw: null == raw ? _self.raw : raw // ignore: cast_nullable_to_non_nullable
as String,variantId: freezed == variantId ? _self.variantId : variantId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductScanCodeEntity].
extension ProductScanCodeEntityPatterns on ProductScanCodeEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductScanCodeEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductScanCodeEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductScanCodeEntity value)  $default,){
final _that = this;
switch (_that) {
case _ProductScanCodeEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductScanCodeEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ProductScanCodeEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String raw,  int? variantId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductScanCodeEntity() when $default != null:
return $default(_that.raw,_that.variantId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String raw,  int? variantId)  $default,) {final _that = this;
switch (_that) {
case _ProductScanCodeEntity():
return $default(_that.raw,_that.variantId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String raw,  int? variantId)?  $default,) {final _that = this;
switch (_that) {
case _ProductScanCodeEntity() when $default != null:
return $default(_that.raw,_that.variantId);case _:
  return null;

}
}

}

/// @nodoc


class _ProductScanCodeEntity extends ProductScanCodeEntity {
  const _ProductScanCodeEntity({required this.raw, this.variantId}): super._();
  

/// The code as scanned, trimmed.
@override final  String raw;
/// The variant one of our labels names; `null` for external barcodes.
@override final  int? variantId;

/// Create a copy of ProductScanCodeEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductScanCodeEntityCopyWith<_ProductScanCodeEntity> get copyWith => __$ProductScanCodeEntityCopyWithImpl<_ProductScanCodeEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductScanCodeEntity&&(identical(other.raw, raw) || other.raw == raw)&&(identical(other.variantId, variantId) || other.variantId == variantId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,raw,variantId);
}

@override
String toString() {
    return 'ProductScanCodeEntity(raw: $raw, variantId: $variantId)';
}


}

/// @nodoc
abstract mixin class _$ProductScanCodeEntityCopyWith<$Res> implements $ProductScanCodeEntityCopyWith<$Res> {
  factory _$ProductScanCodeEntityCopyWith(_ProductScanCodeEntity value, $Res Function(_ProductScanCodeEntity) _then) = __$ProductScanCodeEntityCopyWithImpl;
@override @useResult
$Res call({
 String raw, int? variantId
});




}
/// @nodoc
class __$ProductScanCodeEntityCopyWithImpl<$Res>
    implements _$ProductScanCodeEntityCopyWith<$Res> {
  __$ProductScanCodeEntityCopyWithImpl(this._self, this._then);

  final _ProductScanCodeEntity _self;
  final $Res Function(_ProductScanCodeEntity) _then;

/// Create a copy of ProductScanCodeEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? raw = null,Object? variantId = freezed,}) {
  return _then(_ProductScanCodeEntity(
raw: null == raw ? _self.raw : raw // ignore: cast_nullable_to_non_nullable
as String,variantId: freezed == variantId ? _self.variantId : variantId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
