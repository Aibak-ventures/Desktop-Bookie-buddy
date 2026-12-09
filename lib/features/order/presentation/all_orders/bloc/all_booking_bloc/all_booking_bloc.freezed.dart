// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'all_booking_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AllBookingEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AllBookingEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AllBookingEvent()';
}


}

/// @nodoc
class $AllBookingEventCopyWith<$Res>  {
$AllBookingEventCopyWith(AllBookingEvent _, $Res Function(AllBookingEvent) __);
}


/// Adds pattern-matching-related methods to [AllBookingEvent].
extension AllBookingEventPatterns on AllBookingEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadBookings value)?  loadBookings,TResult Function( _LoadNextPageBookings value)?  loadNextPageBookings,TResult Function( _BookingChanged value)?  bookingChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadBookings() when loadBookings != null:
return loadBookings(_that);case _LoadNextPageBookings() when loadNextPageBookings != null:
return loadNextPageBookings(_that);case _BookingChanged() when bookingChanged != null:
return bookingChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadBookings value)  loadBookings,required TResult Function( _LoadNextPageBookings value)  loadNextPageBookings,required TResult Function( _BookingChanged value)  bookingChanged,}){
final _that = this;
switch (_that) {
case _LoadBookings():
return loadBookings(_that);case _LoadNextPageBookings():
return loadNextPageBookings(_that);case _BookingChanged():
return bookingChanged(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadBookings value)?  loadBookings,TResult? Function( _LoadNextPageBookings value)?  loadNextPageBookings,TResult? Function( _BookingChanged value)?  bookingChanged,}){
final _that = this;
switch (_that) {
case _LoadBookings() when loadBookings != null:
return loadBookings(_that);case _LoadNextPageBookings() when loadNextPageBookings != null:
return loadNextPageBookings(_that);case _BookingChanged() when bookingChanged != null:
return bookingChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( BookingListFilter? status,  String? startDate,  String? endDate,  String? searchQuery,  PurchaseMode? purchaseMode)?  loadBookings,TResult Function()?  loadNextPageBookings,TResult Function( BookingChange change)?  bookingChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadBookings() when loadBookings != null:
return loadBookings(_that.status,_that.startDate,_that.endDate,_that.searchQuery,_that.purchaseMode);case _LoadNextPageBookings() when loadNextPageBookings != null:
return loadNextPageBookings();case _BookingChanged() when bookingChanged != null:
return bookingChanged(_that.change);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( BookingListFilter? status,  String? startDate,  String? endDate,  String? searchQuery,  PurchaseMode? purchaseMode)  loadBookings,required TResult Function()  loadNextPageBookings,required TResult Function( BookingChange change)  bookingChanged,}) {final _that = this;
switch (_that) {
case _LoadBookings():
return loadBookings(_that.status,_that.startDate,_that.endDate,_that.searchQuery,_that.purchaseMode);case _LoadNextPageBookings():
return loadNextPageBookings();case _BookingChanged():
return bookingChanged(_that.change);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( BookingListFilter? status,  String? startDate,  String? endDate,  String? searchQuery,  PurchaseMode? purchaseMode)?  loadBookings,TResult? Function()?  loadNextPageBookings,TResult? Function( BookingChange change)?  bookingChanged,}) {final _that = this;
switch (_that) {
case _LoadBookings() when loadBookings != null:
return loadBookings(_that.status,_that.startDate,_that.endDate,_that.searchQuery,_that.purchaseMode);case _LoadNextPageBookings() when loadNextPageBookings != null:
return loadNextPageBookings();case _BookingChanged() when bookingChanged != null:
return bookingChanged(_that.change);case _:
  return null;

}
}

}

/// @nodoc


class _LoadBookings implements AllBookingEvent {
  const _LoadBookings({this.status, this.startDate, this.endDate, this.searchQuery, this.purchaseMode});
  

 final  BookingListFilter? status;
 final  String? startDate;
 final  String? endDate;
 final  String? searchQuery;
 final  PurchaseMode? purchaseMode;

/// Create a copy of AllBookingEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadBookingsCopyWith<_LoadBookings> get copyWith => __$LoadBookingsCopyWithImpl<_LoadBookings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadBookings&&(identical(other.status, status) || other.status == status)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.purchaseMode, purchaseMode) || other.purchaseMode == purchaseMode));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,startDate,endDate,searchQuery,purchaseMode);
}

@override
String toString() {
    return 'AllBookingEvent.loadBookings(status: $status, startDate: $startDate, endDate: $endDate, searchQuery: $searchQuery, purchaseMode: $purchaseMode)';
}


}

/// @nodoc
abstract mixin class _$LoadBookingsCopyWith<$Res> implements $AllBookingEventCopyWith<$Res> {
  factory _$LoadBookingsCopyWith(_LoadBookings value, $Res Function(_LoadBookings) _then) = __$LoadBookingsCopyWithImpl;
@useResult
$Res call({
 BookingListFilter? status, String? startDate, String? endDate, String? searchQuery, PurchaseMode? purchaseMode
});




}
/// @nodoc
class __$LoadBookingsCopyWithImpl<$Res>
    implements _$LoadBookingsCopyWith<$Res> {
  __$LoadBookingsCopyWithImpl(this._self, this._then);

  final _LoadBookings _self;
  final $Res Function(_LoadBookings) _then;

/// Create a copy of AllBookingEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? status = freezed,Object? startDate = freezed,Object? endDate = freezed,Object? searchQuery = freezed,Object? purchaseMode = freezed,}) {
  return _then(_LoadBookings(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BookingListFilter?,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String?,searchQuery: freezed == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String?,purchaseMode: freezed == purchaseMode ? _self.purchaseMode : purchaseMode // ignore: cast_nullable_to_non_nullable
as PurchaseMode?,
  ));
}


}

/// @nodoc


class _LoadNextPageBookings implements AllBookingEvent {
  const _LoadNextPageBookings();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadNextPageBookings);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AllBookingEvent.loadNextPageBookings()';
}


}




/// @nodoc


class _BookingChanged implements AllBookingEvent {
  const _BookingChanged(this.change);
  

 final  BookingChange change;

/// Create a copy of AllBookingEvent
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
    return 'AllBookingEvent.bookingChanged(change: $change)';
}


}

/// @nodoc
abstract mixin class _$BookingChangedCopyWith<$Res> implements $AllBookingEventCopyWith<$Res> {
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

/// Create a copy of AllBookingEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? change = null,}) {
  return _then(_BookingChanged(
null == change ? _self.change : change // ignore: cast_nullable_to_non_nullable
as BookingChange,
  ));
}


}

/// @nodoc
mixin _$AllBookingState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AllBookingState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AllBookingState()';
}


}

/// @nodoc
class $AllBookingStateCopyWith<$Res>  {
$AllBookingStateCopyWith(AllBookingState _, $Res Function(AllBookingState) __);
}


/// Adds pattern-matching-related methods to [AllBookingState].
extension AllBookingStatePatterns on AllBookingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Loaded value)?  loaded,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Loaded value)  loaded,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Loaded value)?  loaded,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<DesktopBookingItemEntity> bookings,  String? nextPageUrl,  bool isPaginating,  String? startDate,  String? endDate,  String? searchQuery,  BookingListFilter? status,  PurchaseMode? purchaseMode,  StatusCountsEntity? statusCounts)?  loaded,TResult Function( String error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Loaded() when loaded != null:
return loaded(_that.bookings,_that.nextPageUrl,_that.isPaginating,_that.startDate,_that.endDate,_that.searchQuery,_that.status,_that.purchaseMode,_that.statusCounts);case _Error() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<DesktopBookingItemEntity> bookings,  String? nextPageUrl,  bool isPaginating,  String? startDate,  String? endDate,  String? searchQuery,  BookingListFilter? status,  PurchaseMode? purchaseMode,  StatusCountsEntity? statusCounts)  loaded,required TResult Function( String error)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _Loaded():
return loaded(_that.bookings,_that.nextPageUrl,_that.isPaginating,_that.startDate,_that.endDate,_that.searchQuery,_that.status,_that.purchaseMode,_that.statusCounts);case _Error():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<DesktopBookingItemEntity> bookings,  String? nextPageUrl,  bool isPaginating,  String? startDate,  String? endDate,  String? searchQuery,  BookingListFilter? status,  PurchaseMode? purchaseMode,  StatusCountsEntity? statusCounts)?  loaded,TResult? Function( String error)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Loaded() when loaded != null:
return loaded(_that.bookings,_that.nextPageUrl,_that.isPaginating,_that.startDate,_that.endDate,_that.searchQuery,_that.status,_that.purchaseMode,_that.statusCounts);case _Error() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements AllBookingState {
  const _Initial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AllBookingState.initial()';
}


}




/// @nodoc


class _Loading implements AllBookingState {
  const _Loading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AllBookingState.loading()';
}


}




/// @nodoc


class _Loaded implements AllBookingState {
  const _Loaded({required  List<DesktopBookingItemEntity> bookings, this.nextPageUrl, this.isPaginating = false, this.startDate, this.endDate, this.searchQuery, this.status, this.purchaseMode, this.statusCounts}): _bookings = bookings;
  

 final  List<DesktopBookingItemEntity> _bookings;
 List<DesktopBookingItemEntity> get bookings {
  if (_bookings is EqualUnmodifiableListView) return _bookings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bookings);
}

 final  String? nextPageUrl;
@JsonKey() final  bool isPaginating;
 final  String? startDate;
 final  String? endDate;
 final  String? searchQuery;
 final  BookingListFilter? status;
 final  PurchaseMode? purchaseMode;
 final  StatusCountsEntity? statusCounts;

/// Create a copy of AllBookingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadedCopyWith<_Loaded> get copyWith => __$LoadedCopyWithImpl<_Loaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loaded&&const DeepCollectionEquality().equals(other.bookings, _bookings)&&(identical(other.nextPageUrl, nextPageUrl) || other.nextPageUrl == nextPageUrl)&&(identical(other.isPaginating, isPaginating) || other.isPaginating == isPaginating)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.status, status) || other.status == status)&&(identical(other.purchaseMode, purchaseMode) || other.purchaseMode == purchaseMode)&&(identical(other.statusCounts, statusCounts) || other.statusCounts == statusCounts));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_bookings),nextPageUrl,isPaginating,startDate,endDate,searchQuery,status,purchaseMode,statusCounts);
}

@override
String toString() {
    return 'AllBookingState.loaded(bookings: $bookings, nextPageUrl: $nextPageUrl, isPaginating: $isPaginating, startDate: $startDate, endDate: $endDate, searchQuery: $searchQuery, status: $status, purchaseMode: $purchaseMode, statusCounts: $statusCounts)';
}


}

/// @nodoc
abstract mixin class _$LoadedCopyWith<$Res> implements $AllBookingStateCopyWith<$Res> {
  factory _$LoadedCopyWith(_Loaded value, $Res Function(_Loaded) _then) = __$LoadedCopyWithImpl;
@useResult
$Res call({
 List<DesktopBookingItemEntity> bookings, String? nextPageUrl, bool isPaginating, String? startDate, String? endDate, String? searchQuery, BookingListFilter? status, PurchaseMode? purchaseMode, StatusCountsEntity? statusCounts
});


$StatusCountsEntityCopyWith<$Res>? get statusCounts;

}
/// @nodoc
class __$LoadedCopyWithImpl<$Res>
    implements _$LoadedCopyWith<$Res> {
  __$LoadedCopyWithImpl(this._self, this._then);

  final _Loaded _self;
  final $Res Function(_Loaded) _then;

/// Create a copy of AllBookingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? bookings = null,Object? nextPageUrl = freezed,Object? isPaginating = null,Object? startDate = freezed,Object? endDate = freezed,Object? searchQuery = freezed,Object? status = freezed,Object? purchaseMode = freezed,Object? statusCounts = freezed,}) {
  return _then(_Loaded(
bookings: null == bookings ? _self._bookings : bookings // ignore: cast_nullable_to_non_nullable
as List<DesktopBookingItemEntity>,nextPageUrl: freezed == nextPageUrl ? _self.nextPageUrl : nextPageUrl // ignore: cast_nullable_to_non_nullable
as String?,isPaginating: null == isPaginating ? _self.isPaginating : isPaginating // ignore: cast_nullable_to_non_nullable
as bool,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String?,searchQuery: freezed == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BookingListFilter?,purchaseMode: freezed == purchaseMode ? _self.purchaseMode : purchaseMode // ignore: cast_nullable_to_non_nullable
as PurchaseMode?,statusCounts: freezed == statusCounts ? _self.statusCounts : statusCounts // ignore: cast_nullable_to_non_nullable
as StatusCountsEntity?,
  ));
}

/// Create a copy of AllBookingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatusCountsEntityCopyWith<$Res>? get statusCounts {
    if (_self.statusCounts == null) {
    return null;
  }

  return $StatusCountsEntityCopyWith<$Res>(_self.statusCounts!, (value) {
    return _then(_self.copyWith(statusCounts: value));
  });
}
}

/// @nodoc


class _Error implements AllBookingState {
  const _Error(this.error);
  

 final  String error;

/// Create a copy of AllBookingState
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
    return 'AllBookingState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $AllBookingStateCopyWith<$Res> {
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

/// Create a copy of AllBookingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(_Error(
null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
