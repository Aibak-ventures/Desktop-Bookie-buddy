// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_product_scan_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrderProductScanState {

/// Scanner mode: what a barcode scanner types is read as product codes.
 bool get isScannerOn;/// Codes still waiting for their product.
 int get pendingCodes;/// Why codes weren't added, newest first, until dismissed: whoever
/// scans isn't looking at the screen.
 List<String> get errors;/// How many codes weren't added so far. Goes up even when [errors] stays
/// the same, so a repeated failure is noticed too.
 int get failureCount;
/// Create a copy of OrderProductScanState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderProductScanStateCopyWith<OrderProductScanState> get copyWith => _$OrderProductScanStateCopyWithImpl<OrderProductScanState>(this as OrderProductScanState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OrderProductScanState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderProductScanState&&(identical(other.isScannerOn, _this.isScannerOn) || other.isScannerOn == _this.isScannerOn)&&(identical(other.pendingCodes, _this.pendingCodes) || other.pendingCodes == _this.pendingCodes)&&const DeepCollectionEquality().equals(other.errors, _this.errors)&&(identical(other.failureCount, _this.failureCount) || other.failureCount == _this.failureCount));
}


@override
int get hashCode {
  final _this = this as OrderProductScanState;
  return Object.hash(runtimeType,_this.isScannerOn,_this.pendingCodes,const DeepCollectionEquality().hash(_this.errors),_this.failureCount);
}

@override
String toString() {
  final _this = this as OrderProductScanState;
  return 'OrderProductScanState(isScannerOn: ${_this.isScannerOn}, pendingCodes: ${_this.pendingCodes}, errors: ${_this.errors}, failureCount: ${_this.failureCount})';
}


}

/// @nodoc
abstract mixin class $OrderProductScanStateCopyWith<$Res>  {
  factory $OrderProductScanStateCopyWith(OrderProductScanState value, $Res Function(OrderProductScanState) _then) = _$OrderProductScanStateCopyWithImpl;
@useResult
$Res call({
 bool isScannerOn, int pendingCodes, List<String> errors, int failureCount
});




}
/// @nodoc
class _$OrderProductScanStateCopyWithImpl<$Res>
    implements $OrderProductScanStateCopyWith<$Res> {
  _$OrderProductScanStateCopyWithImpl(this._self, this._then);

  final OrderProductScanState _self;
  final $Res Function(OrderProductScanState) _then;

/// Create a copy of OrderProductScanState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isScannerOn = null,Object? pendingCodes = null,Object? errors = null,Object? failureCount = null,}) {
  return _then(OrderProductScanState(
isScannerOn: null == isScannerOn ? _self.isScannerOn : isScannerOn // ignore: cast_nullable_to_non_nullable
as bool,pendingCodes: null == pendingCodes ? _self.pendingCodes : pendingCodes // ignore: cast_nullable_to_non_nullable
as int,errors: null == errors ? _self.errors : errors // ignore: cast_nullable_to_non_nullable
as List<String>,failureCount: null == failureCount ? _self.failureCount : failureCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderProductScanState].
extension OrderProductScanStatePatterns on OrderProductScanState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderProductScanState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderProductScanState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderProductScanState value)  $default,){
final _that = this;
switch (_that) {
case _OrderProductScanState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderProductScanState value)?  $default,){
final _that = this;
switch (_that) {
case _OrderProductScanState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isScannerOn,  int pendingCodes,  List<String> errors,  int failureCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderProductScanState() when $default != null:
return $default(_that.isScannerOn,_that.pendingCodes,_that.errors,_that.failureCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isScannerOn,  int pendingCodes,  List<String> errors,  int failureCount)  $default,) {final _that = this;
switch (_that) {
case _OrderProductScanState():
return $default(_that.isScannerOn,_that.pendingCodes,_that.errors,_that.failureCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isScannerOn,  int pendingCodes,  List<String> errors,  int failureCount)?  $default,) {final _that = this;
switch (_that) {
case _OrderProductScanState() when $default != null:
return $default(_that.isScannerOn,_that.pendingCodes,_that.errors,_that.failureCount);case _:
  return null;

}
}

}

/// @nodoc


class _OrderProductScanState extends OrderProductScanState {
  const _OrderProductScanState({this.isScannerOn = false, this.pendingCodes = 0,  List<String> errors = const [], this.failureCount = 0}): _errors = errors,super._();
  

/// Scanner mode: what a barcode scanner types is read as product codes.
@override@JsonKey() final  bool isScannerOn;
/// Codes still waiting for their product.
@override@JsonKey() final  int pendingCodes;
/// Why codes weren't added, newest first, until dismissed: whoever
/// scans isn't looking at the screen.
 final  List<String> _errors;
/// Why codes weren't added, newest first, until dismissed: whoever
/// scans isn't looking at the screen.
@override@JsonKey() List<String> get errors {
  if (_errors is EqualUnmodifiableListView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_errors);
}

/// How many codes weren't added so far. Goes up even when [errors] stays
/// the same, so a repeated failure is noticed too.
@override@JsonKey() final  int failureCount;

/// Create a copy of OrderProductScanState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderProductScanStateCopyWith<_OrderProductScanState> get copyWith => __$OrderProductScanStateCopyWithImpl<_OrderProductScanState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderProductScanState&&(identical(other.isScannerOn, isScannerOn) || other.isScannerOn == isScannerOn)&&(identical(other.pendingCodes, pendingCodes) || other.pendingCodes == pendingCodes)&&const DeepCollectionEquality().equals(other.errors, _errors)&&(identical(other.failureCount, failureCount) || other.failureCount == failureCount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,isScannerOn,pendingCodes,const DeepCollectionEquality().hash(_errors),failureCount);
}

@override
String toString() {
    return 'OrderProductScanState(isScannerOn: $isScannerOn, pendingCodes: $pendingCodes, errors: $errors, failureCount: $failureCount)';
}


}

/// @nodoc
abstract mixin class _$OrderProductScanStateCopyWith<$Res> implements $OrderProductScanStateCopyWith<$Res> {
  factory _$OrderProductScanStateCopyWith(_OrderProductScanState value, $Res Function(_OrderProductScanState) _then) = __$OrderProductScanStateCopyWithImpl;
@override @useResult
$Res call({
 bool isScannerOn, int pendingCodes, List<String> errors, int failureCount
});




}
/// @nodoc
class __$OrderProductScanStateCopyWithImpl<$Res>
    implements _$OrderProductScanStateCopyWith<$Res> {
  __$OrderProductScanStateCopyWithImpl(this._self, this._then);

  final _OrderProductScanState _self;
  final $Res Function(_OrderProductScanState) _then;

/// Create a copy of OrderProductScanState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isScannerOn = null,Object? pendingCodes = null,Object? errors = null,Object? failureCount = null,}) {
  return _then(_OrderProductScanState(
isScannerOn: null == isScannerOn ? _self.isScannerOn : isScannerOn // ignore: cast_nullable_to_non_nullable
as bool,pendingCodes: null == pendingCodes ? _self.pendingCodes : pendingCodes // ignore: cast_nullable_to_non_nullable
as int,errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as List<String>,failureCount: null == failureCount ? _self.failureCount : failureCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
