// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_cart_values.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductCartValues {

 List<ProductSelectedEntity> get products;
/// Create a copy of ProductCartValues
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductCartValuesCopyWith<ProductCartValues> get copyWith => _$ProductCartValuesCopyWithImpl<ProductCartValues>(this as ProductCartValues, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProductCartValues;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductCartValues&&const DeepCollectionEquality().equals(other.products, _this.products));
}


@override
int get hashCode {
  final _this = this as ProductCartValues;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.products));
}

@override
String toString() {
  final _this = this as ProductCartValues;
  return 'ProductCartValues(products: ${_this.products})';
}


}

/// @nodoc
abstract mixin class $ProductCartValuesCopyWith<$Res>  {
  factory $ProductCartValuesCopyWith(ProductCartValues value, $Res Function(ProductCartValues) _then) = _$ProductCartValuesCopyWithImpl;
@useResult
$Res call({
 List<ProductSelectedEntity> products
});




}
/// @nodoc
class _$ProductCartValuesCopyWithImpl<$Res>
    implements $ProductCartValuesCopyWith<$Res> {
  _$ProductCartValuesCopyWithImpl(this._self, this._then);

  final ProductCartValues _self;
  final $Res Function(ProductCartValues) _then;

/// Create a copy of ProductCartValues
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? products = null,}) {
  return _then(ProductCartValues(
products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as List<ProductSelectedEntity>,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductCartValues].
extension ProductCartValuesPatterns on ProductCartValues {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductCartValues value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductCartValues() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductCartValues value)  $default,){
final _that = this;
switch (_that) {
case _ProductCartValues():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductCartValues value)?  $default,){
final _that = this;
switch (_that) {
case _ProductCartValues() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ProductSelectedEntity> products)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductCartValues() when $default != null:
return $default(_that.products);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ProductSelectedEntity> products)  $default,) {final _that = this;
switch (_that) {
case _ProductCartValues():
return $default(_that.products);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ProductSelectedEntity> products)?  $default,) {final _that = this;
switch (_that) {
case _ProductCartValues() when $default != null:
return $default(_that.products);case _:
  return null;

}
}

}

/// @nodoc


class _ProductCartValues implements ProductCartValues {
  const _ProductCartValues({ List<ProductSelectedEntity> products = const []}): _products = products;
  

 final  List<ProductSelectedEntity> _products;
@override@JsonKey() List<ProductSelectedEntity> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}


/// Create a copy of ProductCartValues
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductCartValuesCopyWith<_ProductCartValues> get copyWith => __$ProductCartValuesCopyWithImpl<_ProductCartValues>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductCartValues&&const DeepCollectionEquality().equals(other.products, _products));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_products));
}

@override
String toString() {
    return 'ProductCartValues(products: $products)';
}


}

/// @nodoc
abstract mixin class _$ProductCartValuesCopyWith<$Res> implements $ProductCartValuesCopyWith<$Res> {
  factory _$ProductCartValuesCopyWith(_ProductCartValues value, $Res Function(_ProductCartValues) _then) = __$ProductCartValuesCopyWithImpl;
@override @useResult
$Res call({
 List<ProductSelectedEntity> products
});




}
/// @nodoc
class __$ProductCartValuesCopyWithImpl<$Res>
    implements _$ProductCartValuesCopyWith<$Res> {
  __$ProductCartValuesCopyWithImpl(this._self, this._then);

  final _ProductCartValues _self;
  final $Res Function(_ProductCartValues) _then;

/// Create a copy of ProductCartValues
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? products = null,}) {
  return _then(_ProductCartValues(
products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<ProductSelectedEntity>,
  ));
}


}

// dart format on
