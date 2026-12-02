// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'desktop_dashboard_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DesktopDashboardEntity {

 List<BookingEntity> get upcoming; List<BookingEntity> get ongoingBookings; DesktopDashboardCarouselEntity get carouselData;/// The pages to load next; `null` when both lists are fully loaded.
 DashboardNextPageEntity? get nextPage;
/// Create a copy of DesktopDashboardEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DesktopDashboardEntityCopyWith<DesktopDashboardEntity> get copyWith => _$DesktopDashboardEntityCopyWithImpl<DesktopDashboardEntity>(this as DesktopDashboardEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DesktopDashboardEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DesktopDashboardEntity&&const DeepCollectionEquality().equals(other.upcoming, _this.upcoming)&&const DeepCollectionEquality().equals(other.ongoingBookings, _this.ongoingBookings)&&(identical(other.carouselData, _this.carouselData) || other.carouselData == _this.carouselData)&&(identical(other.nextPage, _this.nextPage) || other.nextPage == _this.nextPage));
}


@override
int get hashCode {
  final _this = this as DesktopDashboardEntity;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.upcoming),const DeepCollectionEquality().hash(_this.ongoingBookings),_this.carouselData,_this.nextPage);
}

@override
String toString() {
  final _this = this as DesktopDashboardEntity;
  return 'DesktopDashboardEntity(upcoming: ${_this.upcoming}, ongoingBookings: ${_this.ongoingBookings}, carouselData: ${_this.carouselData}, nextPage: ${_this.nextPage})';
}


}

/// @nodoc
abstract mixin class $DesktopDashboardEntityCopyWith<$Res>  {
  factory $DesktopDashboardEntityCopyWith(DesktopDashboardEntity value, $Res Function(DesktopDashboardEntity) _then) = _$DesktopDashboardEntityCopyWithImpl;
@useResult
$Res call({
 List<BookingEntity> upcoming, List<BookingEntity> ongoingBookings, DesktopDashboardCarouselEntity carouselData, DashboardNextPageEntity? nextPage
});


$DesktopDashboardCarouselEntityCopyWith<$Res> get carouselData;$DashboardNextPageEntityCopyWith<$Res>? get nextPage;

}
/// @nodoc
class _$DesktopDashboardEntityCopyWithImpl<$Res>
    implements $DesktopDashboardEntityCopyWith<$Res> {
  _$DesktopDashboardEntityCopyWithImpl(this._self, this._then);

  final DesktopDashboardEntity _self;
  final $Res Function(DesktopDashboardEntity) _then;

/// Create a copy of DesktopDashboardEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? upcoming = null,Object? ongoingBookings = null,Object? carouselData = null,Object? nextPage = freezed,}) {
  return _then(DesktopDashboardEntity(
upcoming: null == upcoming ? _self.upcoming : upcoming // ignore: cast_nullable_to_non_nullable
as List<BookingEntity>,ongoingBookings: null == ongoingBookings ? _self.ongoingBookings : ongoingBookings // ignore: cast_nullable_to_non_nullable
as List<BookingEntity>,carouselData: null == carouselData ? _self.carouselData : carouselData // ignore: cast_nullable_to_non_nullable
as DesktopDashboardCarouselEntity,nextPage: freezed == nextPage ? _self.nextPage : nextPage // ignore: cast_nullable_to_non_nullable
as DashboardNextPageEntity?,
  ));
}
/// Create a copy of DesktopDashboardEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DesktopDashboardCarouselEntityCopyWith<$Res> get carouselData {
  
  return $DesktopDashboardCarouselEntityCopyWith<$Res>(_self.carouselData, (value) {
    return _then(_self.copyWith(carouselData: value));
  });
}/// Create a copy of DesktopDashboardEntity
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


/// Adds pattern-matching-related methods to [DesktopDashboardEntity].
extension DesktopDashboardEntityPatterns on DesktopDashboardEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DesktopDashboardEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DesktopDashboardEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DesktopDashboardEntity value)  $default,){
final _that = this;
switch (_that) {
case _DesktopDashboardEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DesktopDashboardEntity value)?  $default,){
final _that = this;
switch (_that) {
case _DesktopDashboardEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<BookingEntity> upcoming,  List<BookingEntity> ongoingBookings,  DesktopDashboardCarouselEntity carouselData,  DashboardNextPageEntity? nextPage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DesktopDashboardEntity() when $default != null:
return $default(_that.upcoming,_that.ongoingBookings,_that.carouselData,_that.nextPage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<BookingEntity> upcoming,  List<BookingEntity> ongoingBookings,  DesktopDashboardCarouselEntity carouselData,  DashboardNextPageEntity? nextPage)  $default,) {final _that = this;
switch (_that) {
case _DesktopDashboardEntity():
return $default(_that.upcoming,_that.ongoingBookings,_that.carouselData,_that.nextPage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<BookingEntity> upcoming,  List<BookingEntity> ongoingBookings,  DesktopDashboardCarouselEntity carouselData,  DashboardNextPageEntity? nextPage)?  $default,) {final _that = this;
switch (_that) {
case _DesktopDashboardEntity() when $default != null:
return $default(_that.upcoming,_that.ongoingBookings,_that.carouselData,_that.nextPage);case _:
  return null;

}
}

}

/// @nodoc


class _DesktopDashboardEntity implements DesktopDashboardEntity {
  const _DesktopDashboardEntity({required  List<BookingEntity> upcoming, required  List<BookingEntity> ongoingBookings, required this.carouselData, required this.nextPage}): _upcoming = upcoming,_ongoingBookings = ongoingBookings;
  

 final  List<BookingEntity> _upcoming;
@override List<BookingEntity> get upcoming {
  if (_upcoming is EqualUnmodifiableListView) return _upcoming;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_upcoming);
}

 final  List<BookingEntity> _ongoingBookings;
@override List<BookingEntity> get ongoingBookings {
  if (_ongoingBookings is EqualUnmodifiableListView) return _ongoingBookings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ongoingBookings);
}

@override final  DesktopDashboardCarouselEntity carouselData;
/// The pages to load next; `null` when both lists are fully loaded.
@override final  DashboardNextPageEntity? nextPage;

/// Create a copy of DesktopDashboardEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DesktopDashboardEntityCopyWith<_DesktopDashboardEntity> get copyWith => __$DesktopDashboardEntityCopyWithImpl<_DesktopDashboardEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DesktopDashboardEntity&&const DeepCollectionEquality().equals(other.upcoming, _upcoming)&&const DeepCollectionEquality().equals(other.ongoingBookings, _ongoingBookings)&&(identical(other.carouselData, carouselData) || other.carouselData == carouselData)&&(identical(other.nextPage, nextPage) || other.nextPage == nextPage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_upcoming),const DeepCollectionEquality().hash(_ongoingBookings),carouselData,nextPage);
}

@override
String toString() {
    return 'DesktopDashboardEntity(upcoming: $upcoming, ongoingBookings: $ongoingBookings, carouselData: $carouselData, nextPage: $nextPage)';
}


}

/// @nodoc
abstract mixin class _$DesktopDashboardEntityCopyWith<$Res> implements $DesktopDashboardEntityCopyWith<$Res> {
  factory _$DesktopDashboardEntityCopyWith(_DesktopDashboardEntity value, $Res Function(_DesktopDashboardEntity) _then) = __$DesktopDashboardEntityCopyWithImpl;
@override @useResult
$Res call({
 List<BookingEntity> upcoming, List<BookingEntity> ongoingBookings, DesktopDashboardCarouselEntity carouselData, DashboardNextPageEntity? nextPage
});


@override $DesktopDashboardCarouselEntityCopyWith<$Res> get carouselData;@override $DashboardNextPageEntityCopyWith<$Res>? get nextPage;

}
/// @nodoc
class __$DesktopDashboardEntityCopyWithImpl<$Res>
    implements _$DesktopDashboardEntityCopyWith<$Res> {
  __$DesktopDashboardEntityCopyWithImpl(this._self, this._then);

  final _DesktopDashboardEntity _self;
  final $Res Function(_DesktopDashboardEntity) _then;

/// Create a copy of DesktopDashboardEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? upcoming = null,Object? ongoingBookings = null,Object? carouselData = null,Object? nextPage = freezed,}) {
  return _then(_DesktopDashboardEntity(
upcoming: null == upcoming ? _self._upcoming : upcoming // ignore: cast_nullable_to_non_nullable
as List<BookingEntity>,ongoingBookings: null == ongoingBookings ? _self._ongoingBookings : ongoingBookings // ignore: cast_nullable_to_non_nullable
as List<BookingEntity>,carouselData: null == carouselData ? _self.carouselData : carouselData // ignore: cast_nullable_to_non_nullable
as DesktopDashboardCarouselEntity,nextPage: freezed == nextPage ? _self.nextPage : nextPage // ignore: cast_nullable_to_non_nullable
as DashboardNextPageEntity?,
  ));
}

/// Create a copy of DesktopDashboardEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DesktopDashboardCarouselEntityCopyWith<$Res> get carouselData {
  
  return $DesktopDashboardCarouselEntityCopyWith<$Res>(_self.carouselData, (value) {
    return _then(_self.copyWith(carouselData: value));
  });
}/// Create a copy of DesktopDashboardEntity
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
mixin _$DashboardNextPageEntity {

 int get upcomingPage; int get ongoingPage; bool get hasMoreUpcoming; bool get hasMoreOngoing;
/// Create a copy of DashboardNextPageEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardNextPageEntityCopyWith<DashboardNextPageEntity> get copyWith => _$DashboardNextPageEntityCopyWithImpl<DashboardNextPageEntity>(this as DashboardNextPageEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DashboardNextPageEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardNextPageEntity&&(identical(other.upcomingPage, _this.upcomingPage) || other.upcomingPage == _this.upcomingPage)&&(identical(other.ongoingPage, _this.ongoingPage) || other.ongoingPage == _this.ongoingPage)&&(identical(other.hasMoreUpcoming, _this.hasMoreUpcoming) || other.hasMoreUpcoming == _this.hasMoreUpcoming)&&(identical(other.hasMoreOngoing, _this.hasMoreOngoing) || other.hasMoreOngoing == _this.hasMoreOngoing));
}


@override
int get hashCode {
  final _this = this as DashboardNextPageEntity;
  return Object.hash(runtimeType,_this.upcomingPage,_this.ongoingPage,_this.hasMoreUpcoming,_this.hasMoreOngoing);
}

@override
String toString() {
  final _this = this as DashboardNextPageEntity;
  return 'DashboardNextPageEntity(upcomingPage: ${_this.upcomingPage}, ongoingPage: ${_this.ongoingPage}, hasMoreUpcoming: ${_this.hasMoreUpcoming}, hasMoreOngoing: ${_this.hasMoreOngoing})';
}


}

/// @nodoc
abstract mixin class $DashboardNextPageEntityCopyWith<$Res>  {
  factory $DashboardNextPageEntityCopyWith(DashboardNextPageEntity value, $Res Function(DashboardNextPageEntity) _then) = _$DashboardNextPageEntityCopyWithImpl;
@useResult
$Res call({
 int upcomingPage, int ongoingPage, bool hasMoreUpcoming, bool hasMoreOngoing
});




}
/// @nodoc
class _$DashboardNextPageEntityCopyWithImpl<$Res>
    implements $DashboardNextPageEntityCopyWith<$Res> {
  _$DashboardNextPageEntityCopyWithImpl(this._self, this._then);

  final DashboardNextPageEntity _self;
  final $Res Function(DashboardNextPageEntity) _then;

/// Create a copy of DashboardNextPageEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? upcomingPage = null,Object? ongoingPage = null,Object? hasMoreUpcoming = null,Object? hasMoreOngoing = null,}) {
  return _then(DashboardNextPageEntity(
upcomingPage: null == upcomingPage ? _self.upcomingPage : upcomingPage // ignore: cast_nullable_to_non_nullable
as int,ongoingPage: null == ongoingPage ? _self.ongoingPage : ongoingPage // ignore: cast_nullable_to_non_nullable
as int,hasMoreUpcoming: null == hasMoreUpcoming ? _self.hasMoreUpcoming : hasMoreUpcoming // ignore: cast_nullable_to_non_nullable
as bool,hasMoreOngoing: null == hasMoreOngoing ? _self.hasMoreOngoing : hasMoreOngoing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DashboardNextPageEntity].
extension DashboardNextPageEntityPatterns on DashboardNextPageEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardNextPageEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardNextPageEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardNextPageEntity value)  $default,){
final _that = this;
switch (_that) {
case _DashboardNextPageEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardNextPageEntity value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardNextPageEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int upcomingPage,  int ongoingPage,  bool hasMoreUpcoming,  bool hasMoreOngoing)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardNextPageEntity() when $default != null:
return $default(_that.upcomingPage,_that.ongoingPage,_that.hasMoreUpcoming,_that.hasMoreOngoing);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int upcomingPage,  int ongoingPage,  bool hasMoreUpcoming,  bool hasMoreOngoing)  $default,) {final _that = this;
switch (_that) {
case _DashboardNextPageEntity():
return $default(_that.upcomingPage,_that.ongoingPage,_that.hasMoreUpcoming,_that.hasMoreOngoing);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int upcomingPage,  int ongoingPage,  bool hasMoreUpcoming,  bool hasMoreOngoing)?  $default,) {final _that = this;
switch (_that) {
case _DashboardNextPageEntity() when $default != null:
return $default(_that.upcomingPage,_that.ongoingPage,_that.hasMoreUpcoming,_that.hasMoreOngoing);case _:
  return null;

}
}

}

/// @nodoc


class _DashboardNextPageEntity implements DashboardNextPageEntity {
  const _DashboardNextPageEntity({required this.upcomingPage, required this.ongoingPage, required this.hasMoreUpcoming, required this.hasMoreOngoing});
  

@override final  int upcomingPage;
@override final  int ongoingPage;
@override final  bool hasMoreUpcoming;
@override final  bool hasMoreOngoing;

/// Create a copy of DashboardNextPageEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardNextPageEntityCopyWith<_DashboardNextPageEntity> get copyWith => __$DashboardNextPageEntityCopyWithImpl<_DashboardNextPageEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardNextPageEntity&&(identical(other.upcomingPage, upcomingPage) || other.upcomingPage == upcomingPage)&&(identical(other.ongoingPage, ongoingPage) || other.ongoingPage == ongoingPage)&&(identical(other.hasMoreUpcoming, hasMoreUpcoming) || other.hasMoreUpcoming == hasMoreUpcoming)&&(identical(other.hasMoreOngoing, hasMoreOngoing) || other.hasMoreOngoing == hasMoreOngoing));
}


@override
int get hashCode {
    return Object.hash(runtimeType,upcomingPage,ongoingPage,hasMoreUpcoming,hasMoreOngoing);
}

@override
String toString() {
    return 'DashboardNextPageEntity(upcomingPage: $upcomingPage, ongoingPage: $ongoingPage, hasMoreUpcoming: $hasMoreUpcoming, hasMoreOngoing: $hasMoreOngoing)';
}


}

/// @nodoc
abstract mixin class _$DashboardNextPageEntityCopyWith<$Res> implements $DashboardNextPageEntityCopyWith<$Res> {
  factory _$DashboardNextPageEntityCopyWith(_DashboardNextPageEntity value, $Res Function(_DashboardNextPageEntity) _then) = __$DashboardNextPageEntityCopyWithImpl;
@override @useResult
$Res call({
 int upcomingPage, int ongoingPage, bool hasMoreUpcoming, bool hasMoreOngoing
});




}
/// @nodoc
class __$DashboardNextPageEntityCopyWithImpl<$Res>
    implements _$DashboardNextPageEntityCopyWith<$Res> {
  __$DashboardNextPageEntityCopyWithImpl(this._self, this._then);

  final _DashboardNextPageEntity _self;
  final $Res Function(_DashboardNextPageEntity) _then;

/// Create a copy of DashboardNextPageEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? upcomingPage = null,Object? ongoingPage = null,Object? hasMoreUpcoming = null,Object? hasMoreOngoing = null,}) {
  return _then(_DashboardNextPageEntity(
upcomingPage: null == upcomingPage ? _self.upcomingPage : upcomingPage // ignore: cast_nullable_to_non_nullable
as int,ongoingPage: null == ongoingPage ? _self.ongoingPage : ongoingPage // ignore: cast_nullable_to_non_nullable
as int,hasMoreUpcoming: null == hasMoreUpcoming ? _self.hasMoreUpcoming : hasMoreUpcoming // ignore: cast_nullable_to_non_nullable
as bool,hasMoreOngoing: null == hasMoreOngoing ? _self.hasMoreOngoing : hasMoreOngoing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
