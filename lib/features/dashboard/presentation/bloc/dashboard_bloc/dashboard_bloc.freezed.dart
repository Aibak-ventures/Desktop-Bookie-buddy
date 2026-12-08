// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DashboardEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DashboardEvent()';
}


}

/// @nodoc
class $DashboardEventCopyWith<$Res>  {
$DashboardEventCopyWith(DashboardEvent _, $Res Function(DashboardEvent) __);
}


/// Adds pattern-matching-related methods to [DashboardEvent].
extension DashboardEventPatterns on DashboardEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadDashboardData value)?  loadDashboardData,TResult Function( _LoadDashboardNextPageData value)?  loadDashboardNextPageData,TResult Function( _BookingChanged value)?  bookingChanged,TResult Function( _LoadIfNot value)?  loadIfNot,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadDashboardData() when loadDashboardData != null:
return loadDashboardData(_that);case _LoadDashboardNextPageData() when loadDashboardNextPageData != null:
return loadDashboardNextPageData(_that);case _BookingChanged() when bookingChanged != null:
return bookingChanged(_that);case _LoadIfNot() when loadIfNot != null:
return loadIfNot(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadDashboardData value)  loadDashboardData,required TResult Function( _LoadDashboardNextPageData value)  loadDashboardNextPageData,required TResult Function( _BookingChanged value)  bookingChanged,required TResult Function( _LoadIfNot value)  loadIfNot,}){
final _that = this;
switch (_that) {
case _LoadDashboardData():
return loadDashboardData(_that);case _LoadDashboardNextPageData():
return loadDashboardNextPageData(_that);case _BookingChanged():
return bookingChanged(_that);case _LoadIfNot():
return loadIfNot(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadDashboardData value)?  loadDashboardData,TResult? Function( _LoadDashboardNextPageData value)?  loadDashboardNextPageData,TResult? Function( _BookingChanged value)?  bookingChanged,TResult? Function( _LoadIfNot value)?  loadIfNot,}){
final _that = this;
switch (_that) {
case _LoadDashboardData() when loadDashboardData != null:
return loadDashboardData(_that);case _LoadDashboardNextPageData() when loadDashboardNextPageData != null:
return loadDashboardNextPageData(_that);case _BookingChanged() when bookingChanged != null:
return bookingChanged(_that);case _LoadIfNot() when loadIfNot != null:
return loadIfNot(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool useOldState)?  loadDashboardData,TResult Function()?  loadDashboardNextPageData,TResult Function( BookingChange change)?  bookingChanged,TResult Function()?  loadIfNot,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadDashboardData() when loadDashboardData != null:
return loadDashboardData(_that.useOldState);case _LoadDashboardNextPageData() when loadDashboardNextPageData != null:
return loadDashboardNextPageData();case _BookingChanged() when bookingChanged != null:
return bookingChanged(_that.change);case _LoadIfNot() when loadIfNot != null:
return loadIfNot();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool useOldState)  loadDashboardData,required TResult Function()  loadDashboardNextPageData,required TResult Function( BookingChange change)  bookingChanged,required TResult Function()  loadIfNot,}) {final _that = this;
switch (_that) {
case _LoadDashboardData():
return loadDashboardData(_that.useOldState);case _LoadDashboardNextPageData():
return loadDashboardNextPageData();case _BookingChanged():
return bookingChanged(_that.change);case _LoadIfNot():
return loadIfNot();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool useOldState)?  loadDashboardData,TResult? Function()?  loadDashboardNextPageData,TResult? Function( BookingChange change)?  bookingChanged,TResult? Function()?  loadIfNot,}) {final _that = this;
switch (_that) {
case _LoadDashboardData() when loadDashboardData != null:
return loadDashboardData(_that.useOldState);case _LoadDashboardNextPageData() when loadDashboardNextPageData != null:
return loadDashboardNextPageData();case _BookingChanged() when bookingChanged != null:
return bookingChanged(_that.change);case _LoadIfNot() when loadIfNot != null:
return loadIfNot();case _:
  return null;

}
}

}

/// @nodoc


class _LoadDashboardData implements DashboardEvent {
  const _LoadDashboardData({this.useOldState = false});
  

@JsonKey() final  bool useOldState;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadDashboardDataCopyWith<_LoadDashboardData> get copyWith => __$LoadDashboardDataCopyWithImpl<_LoadDashboardData>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadDashboardData&&(identical(other.useOldState, useOldState) || other.useOldState == useOldState));
}


@override
int get hashCode {
    return Object.hash(runtimeType,useOldState);
}

@override
String toString() {
    return 'DashboardEvent.loadDashboardData(useOldState: $useOldState)';
}


}

/// @nodoc
abstract mixin class _$LoadDashboardDataCopyWith<$Res> implements $DashboardEventCopyWith<$Res> {
  factory _$LoadDashboardDataCopyWith(_LoadDashboardData value, $Res Function(_LoadDashboardData) _then) = __$LoadDashboardDataCopyWithImpl;
@useResult
$Res call({
 bool useOldState
});




}
/// @nodoc
class __$LoadDashboardDataCopyWithImpl<$Res>
    implements _$LoadDashboardDataCopyWith<$Res> {
  __$LoadDashboardDataCopyWithImpl(this._self, this._then);

  final _LoadDashboardData _self;
  final $Res Function(_LoadDashboardData) _then;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? useOldState = null,}) {
  return _then(_LoadDashboardData(
useOldState: null == useOldState ? _self.useOldState : useOldState // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _LoadDashboardNextPageData implements DashboardEvent {
  const _LoadDashboardNextPageData();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadDashboardNextPageData);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DashboardEvent.loadDashboardNextPageData()';
}


}




/// @nodoc


class _BookingChanged implements DashboardEvent {
  const _BookingChanged(this.change);
  

 final  BookingChange change;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingChangedCopyWith<_BookingChanged> get copyWith => __$BookingChangedCopyWithImpl<_BookingChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingChanged&&(identical(other.change, change) || other.change == change));
}


@override
int get hashCode {
    return Object.hash(runtimeType,change);
}

@override
String toString() {
    return 'DashboardEvent.bookingChanged(change: $change)';
}


}

/// @nodoc
abstract mixin class _$BookingChangedCopyWith<$Res> implements $DashboardEventCopyWith<$Res> {
  factory _$BookingChangedCopyWith(_BookingChanged value, $Res Function(_BookingChanged) _then) = __$BookingChangedCopyWithImpl;
@useResult
$Res call({
 BookingChange change
});




}
/// @nodoc
class __$BookingChangedCopyWithImpl<$Res>
    implements _$BookingChangedCopyWith<$Res> {
  __$BookingChangedCopyWithImpl(this._self, this._then);

  final _BookingChanged _self;
  final $Res Function(_BookingChanged) _then;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? change = null,}) {
  return _then(_BookingChanged(
null == change ? _self.change : change // ignore: cast_nullable_to_non_nullable
as BookingChange,
  ));
}


}

/// @nodoc


class _LoadIfNot implements DashboardEvent {
  const _LoadIfNot();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadIfNot);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DashboardEvent.loadIfNot()';
}


}




/// @nodoc
mixin _$DashboardState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DashboardState()';
}


}

/// @nodoc
class $DashboardStateCopyWith<$Res>  {
$DashboardStateCopyWith(DashboardState _, $Res Function(DashboardState) __);
}


/// Adds pattern-matching-related methods to [DashboardState].
extension DashboardStatePatterns on DashboardState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Loading value)?  loading,TResult Function( _Loaded value)?  loaded,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading(_that);case _Loaded() when loaded != null:
return loaded(_that);case _Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Loading value)  loading,required TResult Function( _Loaded value)  loaded,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Loading():
return loading(_that);case _Loaded():
return loaded(_that);case _Error():
return error(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Loading value)?  loading,TResult? Function( _Loaded value)?  loaded,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading(_that);case _Loaded() when loaded != null:
return loaded(_that);case _Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( Map<String, List<BookingEntity>> upcomingGrouped,  Map<String, List<BookingEntity>> returnsGrouped,  DesktopDashboardCarouselEntity carouselData,  DashboardNextPageEntity? nextPage,  bool isPaginating)?  loaded,TResult Function( String error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading();case _Loaded() when loaded != null:
return loaded(_that.upcomingGrouped,_that.returnsGrouped,_that.carouselData,_that.nextPage,_that.isPaginating);case _Error() when error != null:
return error(_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( Map<String, List<BookingEntity>> upcomingGrouped,  Map<String, List<BookingEntity>> returnsGrouped,  DesktopDashboardCarouselEntity carouselData,  DashboardNextPageEntity? nextPage,  bool isPaginating)  loaded,required TResult Function( String error)  error,}) {final _that = this;
switch (_that) {
case _Loading():
return loading();case _Loaded():
return loaded(_that.upcomingGrouped,_that.returnsGrouped,_that.carouselData,_that.nextPage,_that.isPaginating);case _Error():
return error(_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( Map<String, List<BookingEntity>> upcomingGrouped,  Map<String, List<BookingEntity>> returnsGrouped,  DesktopDashboardCarouselEntity carouselData,  DashboardNextPageEntity? nextPage,  bool isPaginating)?  loaded,TResult? Function( String error)?  error,}) {final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading();case _Loaded() when loaded != null:
return loaded(_that.upcomingGrouped,_that.returnsGrouped,_that.carouselData,_that.nextPage,_that.isPaginating);case _Error() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _Loading implements DashboardState {
  const _Loading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DashboardState.loading()';
}


}




/// @nodoc


class _Loaded implements DashboardState {
  const _Loaded({required  Map<String, List<BookingEntity>> upcomingGrouped, required  Map<String, List<BookingEntity>> returnsGrouped, required this.carouselData, required this.nextPage, this.isPaginating = false}): _upcomingGrouped = upcomingGrouped,_returnsGrouped = returnsGrouped;
  

 final  Map<String, List<BookingEntity>> _upcomingGrouped;
 Map<String, List<BookingEntity>> get upcomingGrouped {
  if (_upcomingGrouped is EqualUnmodifiableMapView) return _upcomingGrouped;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_upcomingGrouped);
}

 final  Map<String, List<BookingEntity>> _returnsGrouped;
 Map<String, List<BookingEntity>> get returnsGrouped {
  if (_returnsGrouped is EqualUnmodifiableMapView) return _returnsGrouped;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_returnsGrouped);
}

 final  DesktopDashboardCarouselEntity carouselData;
 final  DashboardNextPageEntity? nextPage;
@JsonKey() final  bool isPaginating;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadedCopyWith<_Loaded> get copyWith => __$LoadedCopyWithImpl<_Loaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loaded&&const DeepCollectionEquality().equals(other.upcomingGrouped, _upcomingGrouped)&&const DeepCollectionEquality().equals(other.returnsGrouped, _returnsGrouped)&&(identical(other.carouselData, carouselData) || other.carouselData == carouselData)&&(identical(other.nextPage, nextPage) || other.nextPage == nextPage)&&(identical(other.isPaginating, isPaginating) || other.isPaginating == isPaginating));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_upcomingGrouped),const DeepCollectionEquality().hash(_returnsGrouped),carouselData,nextPage,isPaginating);
}

@override
String toString() {
    return 'DashboardState.loaded(upcomingGrouped: $upcomingGrouped, returnsGrouped: $returnsGrouped, carouselData: $carouselData, nextPage: $nextPage, isPaginating: $isPaginating)';
}


}

/// @nodoc
abstract mixin class _$LoadedCopyWith<$Res> implements $DashboardStateCopyWith<$Res> {
  factory _$LoadedCopyWith(_Loaded value, $Res Function(_Loaded) _then) = __$LoadedCopyWithImpl;
@useResult
$Res call({
 Map<String, List<BookingEntity>> upcomingGrouped, Map<String, List<BookingEntity>> returnsGrouped, DesktopDashboardCarouselEntity carouselData, DashboardNextPageEntity? nextPage, bool isPaginating
});


$DesktopDashboardCarouselEntityCopyWith<$Res> get carouselData;$DashboardNextPageEntityCopyWith<$Res>? get nextPage;

}
/// @nodoc
class __$LoadedCopyWithImpl<$Res>
    implements _$LoadedCopyWith<$Res> {
  __$LoadedCopyWithImpl(this._self, this._then);

  final _Loaded _self;
  final $Res Function(_Loaded) _then;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? upcomingGrouped = null,Object? returnsGrouped = null,Object? carouselData = null,Object? nextPage = freezed,Object? isPaginating = null,}) {
  return _then(_Loaded(
upcomingGrouped: null == upcomingGrouped ? _self._upcomingGrouped : upcomingGrouped // ignore: cast_nullable_to_non_nullable
as Map<String, List<BookingEntity>>,returnsGrouped: null == returnsGrouped ? _self._returnsGrouped : returnsGrouped // ignore: cast_nullable_to_non_nullable
as Map<String, List<BookingEntity>>,carouselData: null == carouselData ? _self.carouselData : carouselData // ignore: cast_nullable_to_non_nullable
as DesktopDashboardCarouselEntity,nextPage: freezed == nextPage ? _self.nextPage : nextPage // ignore: cast_nullable_to_non_nullable
as DashboardNextPageEntity?,isPaginating: null == isPaginating ? _self.isPaginating : isPaginating // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DesktopDashboardCarouselEntityCopyWith<$Res> get carouselData {
  
  return $DesktopDashboardCarouselEntityCopyWith<$Res>(_self.carouselData, (value) {
    return _then(_self.copyWith(carouselData: value));
  });
}/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DashboardNextPageEntityCopyWith<$Res>? get nextPage {
    if (_self.nextPage == null) {
    return null;
  }

  return $DashboardNextPageEntityCopyWith<$Res>(_self.nextPage!, (value) {
    return _then(_self.copyWith(nextPage: value));
  });
}
}

/// @nodoc


class _Error implements DashboardState {
  const _Error(this.error);
  

 final  String error;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,error);
}

@override
String toString() {
    return 'DashboardState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $DashboardStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@useResult
$Res call({
 String error
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(_Error(
null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
