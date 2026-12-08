// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sales_details_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SalesDetailsEvent {

 int get saleId;
/// Create a copy of SalesDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SalesDetailsEventCopyWith<SalesDetailsEvent> get copyWith => _$SalesDetailsEventCopyWithImpl<SalesDetailsEvent>(this as SalesDetailsEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SalesDetailsEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SalesDetailsEvent&&(identical(other.saleId, _this.saleId) || other.saleId == _this.saleId));
}


@override
int get hashCode {
  final _this = this as SalesDetailsEvent;
  return Object.hash(runtimeType,_this.saleId);
}

@override
String toString() {
  final _this = this as SalesDetailsEvent;
  return 'SalesDetailsEvent(saleId: ${_this.saleId})';
}


}

/// @nodoc
abstract mixin class $SalesDetailsEventCopyWith<$Res>  {
  factory $SalesDetailsEventCopyWith(SalesDetailsEvent value, $Res Function(SalesDetailsEvent) _then) = _$SalesDetailsEventCopyWithImpl;
@useResult
$Res call({
 int saleId
});




}
/// @nodoc
class _$SalesDetailsEventCopyWithImpl<$Res>
    implements $SalesDetailsEventCopyWith<$Res> {
  _$SalesDetailsEventCopyWithImpl(this._self, this._then);

  final SalesDetailsEvent _self;
  final $Res Function(SalesDetailsEvent) _then;

/// Create a copy of SalesDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? saleId = null,}) {
  return _then(_self.copyWith(
saleId: null == saleId ? _self.saleId : saleId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SalesDetailsEvent].
extension SalesDetailsEventPatterns on SalesDetailsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _FetchSaleDetails value)?  fetchSaleDetails,TResult Function( _DeleteSale value)?  deleteSale,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FetchSaleDetails() when fetchSaleDetails != null:
return fetchSaleDetails(_that);case _DeleteSale() when deleteSale != null:
return deleteSale(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _FetchSaleDetails value)  fetchSaleDetails,required TResult Function( _DeleteSale value)  deleteSale,}){
final _that = this;
switch (_that) {
case _FetchSaleDetails():
return fetchSaleDetails(_that);case _DeleteSale():
return deleteSale(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _FetchSaleDetails value)?  fetchSaleDetails,TResult? Function( _DeleteSale value)?  deleteSale,}){
final _that = this;
switch (_that) {
case _FetchSaleDetails() when fetchSaleDetails != null:
return fetchSaleDetails(_that);case _DeleteSale() when deleteSale != null:
return deleteSale(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int saleId)?  fetchSaleDetails,TResult Function( int saleId)?  deleteSale,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FetchSaleDetails() when fetchSaleDetails != null:
return fetchSaleDetails(_that.saleId);case _DeleteSale() when deleteSale != null:
return deleteSale(_that.saleId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int saleId)  fetchSaleDetails,required TResult Function( int saleId)  deleteSale,}) {final _that = this;
switch (_that) {
case _FetchSaleDetails():
return fetchSaleDetails(_that.saleId);case _DeleteSale():
return deleteSale(_that.saleId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int saleId)?  fetchSaleDetails,TResult? Function( int saleId)?  deleteSale,}) {final _that = this;
switch (_that) {
case _FetchSaleDetails() when fetchSaleDetails != null:
return fetchSaleDetails(_that.saleId);case _DeleteSale() when deleteSale != null:
return deleteSale(_that.saleId);case _:
  return null;

}
}

}

/// @nodoc


class _FetchSaleDetails implements SalesDetailsEvent {
  const _FetchSaleDetails(this.saleId);
  

@override final  int saleId;

/// Create a copy of SalesDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FetchSaleDetailsCopyWith<_FetchSaleDetails> get copyWith => __$FetchSaleDetailsCopyWithImpl<_FetchSaleDetails>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchSaleDetails&&(identical(other.saleId, saleId) || other.saleId == saleId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,saleId);
}

@override
String toString() {
    return 'SalesDetailsEvent.fetchSaleDetails(saleId: $saleId)';
}


}

/// @nodoc
abstract mixin class _$FetchSaleDetailsCopyWith<$Res> implements $SalesDetailsEventCopyWith<$Res> {
  factory _$FetchSaleDetailsCopyWith(_FetchSaleDetails value, $Res Function(_FetchSaleDetails) _then) = __$FetchSaleDetailsCopyWithImpl;
@override @useResult
$Res call({
 int saleId
});




}
/// @nodoc
class __$FetchSaleDetailsCopyWithImpl<$Res>
    implements _$FetchSaleDetailsCopyWith<$Res> {
  __$FetchSaleDetailsCopyWithImpl(this._self, this._then);

  final _FetchSaleDetails _self;
  final $Res Function(_FetchSaleDetails) _then;

/// Create a copy of SalesDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? saleId = null,}) {
  return _then(_FetchSaleDetails(
null == saleId ? _self.saleId : saleId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _DeleteSale implements SalesDetailsEvent {
  const _DeleteSale(this.saleId);
  

@override final  int saleId;

/// Create a copy of SalesDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteSaleCopyWith<_DeleteSale> get copyWith => __$DeleteSaleCopyWithImpl<_DeleteSale>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteSale&&(identical(other.saleId, saleId) || other.saleId == saleId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,saleId);
}

@override
String toString() {
    return 'SalesDetailsEvent.deleteSale(saleId: $saleId)';
}


}

/// @nodoc
abstract mixin class _$DeleteSaleCopyWith<$Res> implements $SalesDetailsEventCopyWith<$Res> {
  factory _$DeleteSaleCopyWith(_DeleteSale value, $Res Function(_DeleteSale) _then) = __$DeleteSaleCopyWithImpl;
@override @useResult
$Res call({
 int saleId
});




}
/// @nodoc
class __$DeleteSaleCopyWithImpl<$Res>
    implements _$DeleteSaleCopyWith<$Res> {
  __$DeleteSaleCopyWithImpl(this._self, this._then);

  final _DeleteSale _self;
  final $Res Function(_DeleteSale) _then;

/// Create a copy of SalesDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? saleId = null,}) {
  return _then(_DeleteSale(
null == saleId ? _self.saleId : saleId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$SalesDetailsState {

/// The sale being shown, set as soon as its load starts.
 int? get saleId;/// Its details; `null` until loaded.
 SaleDetailsEntity? get sale;/// Why the details couldn't be loaded.
 String? get loadError; bool get isDeleting;/// How the last delete ended. It may belong to a sale that is no longer
/// the one shown, so check its `saleId`.
 SaleDeleteOutcome? get deleteOutcome;
/// Create a copy of SalesDetailsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SalesDetailsStateCopyWith<SalesDetailsState> get copyWith => _$SalesDetailsStateCopyWithImpl<SalesDetailsState>(this as SalesDetailsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SalesDetailsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SalesDetailsState&&(identical(other.saleId, _this.saleId) || other.saleId == _this.saleId)&&(identical(other.sale, _this.sale) || other.sale == _this.sale)&&(identical(other.loadError, _this.loadError) || other.loadError == _this.loadError)&&(identical(other.isDeleting, _this.isDeleting) || other.isDeleting == _this.isDeleting)&&(identical(other.deleteOutcome, _this.deleteOutcome) || other.deleteOutcome == _this.deleteOutcome));
}


@override
int get hashCode {
  final _this = this as SalesDetailsState;
  return Object.hash(runtimeType,_this.saleId,_this.sale,_this.loadError,_this.isDeleting,_this.deleteOutcome);
}

@override
String toString() {
  final _this = this as SalesDetailsState;
  return 'SalesDetailsState(saleId: ${_this.saleId}, sale: ${_this.sale}, loadError: ${_this.loadError}, isDeleting: ${_this.isDeleting}, deleteOutcome: ${_this.deleteOutcome})';
}


}

/// @nodoc
abstract mixin class $SalesDetailsStateCopyWith<$Res>  {
  factory $SalesDetailsStateCopyWith(SalesDetailsState value, $Res Function(SalesDetailsState) _then) = _$SalesDetailsStateCopyWithImpl;
@useResult
$Res call({
 int? saleId, SaleDetailsEntity? sale, String? loadError, bool isDeleting, SaleDeleteOutcome? deleteOutcome
});


$SaleDetailsEntityCopyWith<$Res>? get sale;

}
/// @nodoc
class _$SalesDetailsStateCopyWithImpl<$Res>
    implements $SalesDetailsStateCopyWith<$Res> {
  _$SalesDetailsStateCopyWithImpl(this._self, this._then);

  final SalesDetailsState _self;
  final $Res Function(SalesDetailsState) _then;

/// Create a copy of SalesDetailsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? saleId = freezed,Object? sale = freezed,Object? loadError = freezed,Object? isDeleting = null,Object? deleteOutcome = freezed,}) {
  return _then(SalesDetailsState(
saleId: freezed == saleId ? _self.saleId : saleId // ignore: cast_nullable_to_non_nullable
as int?,sale: freezed == sale ? _self.sale : sale // ignore: cast_nullable_to_non_nullable
as SaleDetailsEntity?,loadError: freezed == loadError ? _self.loadError : loadError // ignore: cast_nullable_to_non_nullable
as String?,isDeleting: null == isDeleting ? _self.isDeleting : isDeleting // ignore: cast_nullable_to_non_nullable
as bool,deleteOutcome: freezed == deleteOutcome ? _self.deleteOutcome : deleteOutcome // ignore: cast_nullable_to_non_nullable
as SaleDeleteOutcome?,
  ));
}
/// Create a copy of SalesDetailsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SaleDetailsEntityCopyWith<$Res>? get sale {
    if (_self.sale == null) {
    return null;
  }

  return $SaleDetailsEntityCopyWith<$Res>(_self.sale!, (value) {
    return _then(_self.copyWith(sale: value));
  });
}
}


/// Adds pattern-matching-related methods to [SalesDetailsState].
extension SalesDetailsStatePatterns on SalesDetailsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SalesDetailsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SalesDetailsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SalesDetailsState value)  $default,){
final _that = this;
switch (_that) {
case _SalesDetailsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SalesDetailsState value)?  $default,){
final _that = this;
switch (_that) {
case _SalesDetailsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? saleId,  SaleDetailsEntity? sale,  String? loadError,  bool isDeleting,  SaleDeleteOutcome? deleteOutcome)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SalesDetailsState() when $default != null:
return $default(_that.saleId,_that.sale,_that.loadError,_that.isDeleting,_that.deleteOutcome);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? saleId,  SaleDetailsEntity? sale,  String? loadError,  bool isDeleting,  SaleDeleteOutcome? deleteOutcome)  $default,) {final _that = this;
switch (_that) {
case _SalesDetailsState():
return $default(_that.saleId,_that.sale,_that.loadError,_that.isDeleting,_that.deleteOutcome);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? saleId,  SaleDetailsEntity? sale,  String? loadError,  bool isDeleting,  SaleDeleteOutcome? deleteOutcome)?  $default,) {final _that = this;
switch (_that) {
case _SalesDetailsState() when $default != null:
return $default(_that.saleId,_that.sale,_that.loadError,_that.isDeleting,_that.deleteOutcome);case _:
  return null;

}
}

}

/// @nodoc


class _SalesDetailsState implements SalesDetailsState {
  const _SalesDetailsState({this.saleId, this.sale, this.loadError, this.isDeleting = false, this.deleteOutcome});
  

/// The sale being shown, set as soon as its load starts.
@override final  int? saleId;
/// Its details; `null` until loaded.
@override final  SaleDetailsEntity? sale;
/// Why the details couldn't be loaded.
@override final  String? loadError;
@override@JsonKey() final  bool isDeleting;
/// How the last delete ended. It may belong to a sale that is no longer
/// the one shown, so check its `saleId`.
@override final  SaleDeleteOutcome? deleteOutcome;

/// Create a copy of SalesDetailsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SalesDetailsStateCopyWith<_SalesDetailsState> get copyWith => __$SalesDetailsStateCopyWithImpl<_SalesDetailsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SalesDetailsState&&(identical(other.saleId, saleId) || other.saleId == saleId)&&(identical(other.sale, sale) || other.sale == sale)&&(identical(other.loadError, loadError) || other.loadError == loadError)&&(identical(other.isDeleting, isDeleting) || other.isDeleting == isDeleting)&&(identical(other.deleteOutcome, deleteOutcome) || other.deleteOutcome == deleteOutcome));
}


@override
int get hashCode {
    return Object.hash(runtimeType,saleId,sale,loadError,isDeleting,deleteOutcome);
}

@override
String toString() {
    return 'SalesDetailsState(saleId: $saleId, sale: $sale, loadError: $loadError, isDeleting: $isDeleting, deleteOutcome: $deleteOutcome)';
}


}

/// @nodoc
abstract mixin class _$SalesDetailsStateCopyWith<$Res> implements $SalesDetailsStateCopyWith<$Res> {
  factory _$SalesDetailsStateCopyWith(_SalesDetailsState value, $Res Function(_SalesDetailsState) _then) = __$SalesDetailsStateCopyWithImpl;
@override @useResult
$Res call({
 int? saleId, SaleDetailsEntity? sale, String? loadError, bool isDeleting, SaleDeleteOutcome? deleteOutcome
});


@override $SaleDetailsEntityCopyWith<$Res>? get sale;

}
/// @nodoc
class __$SalesDetailsStateCopyWithImpl<$Res>
    implements _$SalesDetailsStateCopyWith<$Res> {
  __$SalesDetailsStateCopyWithImpl(this._self, this._then);

  final _SalesDetailsState _self;
  final $Res Function(_SalesDetailsState) _then;

/// Create a copy of SalesDetailsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? saleId = freezed,Object? sale = freezed,Object? loadError = freezed,Object? isDeleting = null,Object? deleteOutcome = freezed,}) {
  return _then(_SalesDetailsState(
saleId: freezed == saleId ? _self.saleId : saleId // ignore: cast_nullable_to_non_nullable
as int?,sale: freezed == sale ? _self.sale : sale // ignore: cast_nullable_to_non_nullable
as SaleDetailsEntity?,loadError: freezed == loadError ? _self.loadError : loadError // ignore: cast_nullable_to_non_nullable
as String?,isDeleting: null == isDeleting ? _self.isDeleting : isDeleting // ignore: cast_nullable_to_non_nullable
as bool,deleteOutcome: freezed == deleteOutcome ? _self.deleteOutcome : deleteOutcome // ignore: cast_nullable_to_non_nullable
as SaleDeleteOutcome?,
  ));
}

/// Create a copy of SalesDetailsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SaleDetailsEntityCopyWith<$Res>? get sale {
    if (_self.sale == null) {
    return null;
  }

  return $SaleDetailsEntityCopyWith<$Res>(_self.sale!, (value) {
    return _then(_self.copyWith(sale: value));
  });
}
}

// dart format on
