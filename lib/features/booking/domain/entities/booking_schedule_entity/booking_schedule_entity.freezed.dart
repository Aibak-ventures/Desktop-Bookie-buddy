// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_schedule_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BookingScheduleEntity {

 DateTime get pickupDate; DateTime get returnDate; ClockTimeEntity? get pickupTime; ClockTimeEntity? get returnTime; int get coolingPeriodDays; CoolingPeriodMode get coolingPeriodMode;
/// Create a copy of BookingScheduleEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingScheduleEntityCopyWith<BookingScheduleEntity> get copyWith => _$BookingScheduleEntityCopyWithImpl<BookingScheduleEntity>(this as BookingScheduleEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BookingScheduleEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingScheduleEntity&&(identical(other.pickupDate, _this.pickupDate) || other.pickupDate == _this.pickupDate)&&(identical(other.returnDate, _this.returnDate) || other.returnDate == _this.returnDate)&&(identical(other.pickupTime, _this.pickupTime) || other.pickupTime == _this.pickupTime)&&(identical(other.returnTime, _this.returnTime) || other.returnTime == _this.returnTime)&&(identical(other.coolingPeriodDays, _this.coolingPeriodDays) || other.coolingPeriodDays == _this.coolingPeriodDays)&&(identical(other.coolingPeriodMode, _this.coolingPeriodMode) || other.coolingPeriodMode == _this.coolingPeriodMode));
}


@override
int get hashCode {
  final _this = this as BookingScheduleEntity;
  return Object.hash(runtimeType,_this.pickupDate,_this.returnDate,_this.pickupTime,_this.returnTime,_this.coolingPeriodDays,_this.coolingPeriodMode);
}

@override
String toString() {
  final _this = this as BookingScheduleEntity;
  return 'BookingScheduleEntity(pickupDate: ${_this.pickupDate}, returnDate: ${_this.returnDate}, pickupTime: ${_this.pickupTime}, returnTime: ${_this.returnTime}, coolingPeriodDays: ${_this.coolingPeriodDays}, coolingPeriodMode: ${_this.coolingPeriodMode})';
}


}

/// @nodoc
abstract mixin class $BookingScheduleEntityCopyWith<$Res>  {
  factory $BookingScheduleEntityCopyWith(BookingScheduleEntity value, $Res Function(BookingScheduleEntity) _then) = _$BookingScheduleEntityCopyWithImpl;
@useResult
$Res call({
 DateTime pickupDate, DateTime returnDate, ClockTimeEntity? pickupTime, ClockTimeEntity? returnTime, int coolingPeriodDays, CoolingPeriodMode coolingPeriodMode
});


$ClockTimeEntityCopyWith<$Res>? get pickupTime;$ClockTimeEntityCopyWith<$Res>? get returnTime;

}
/// @nodoc
class _$BookingScheduleEntityCopyWithImpl<$Res>
    implements $BookingScheduleEntityCopyWith<$Res> {
  _$BookingScheduleEntityCopyWithImpl(this._self, this._then);

  final BookingScheduleEntity _self;
  final $Res Function(BookingScheduleEntity) _then;

/// Create a copy of BookingScheduleEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pickupDate = null,Object? returnDate = null,Object? pickupTime = freezed,Object? returnTime = freezed,Object? coolingPeriodDays = null,Object? coolingPeriodMode = null,}) {
  return _then(BookingScheduleEntity(
pickupDate: null == pickupDate ? _self.pickupDate : pickupDate // ignore: cast_nullable_to_non_nullable
as DateTime,returnDate: null == returnDate ? _self.returnDate : returnDate // ignore: cast_nullable_to_non_nullable
as DateTime,pickupTime: freezed == pickupTime ? _self.pickupTime : pickupTime // ignore: cast_nullable_to_non_nullable
as ClockTimeEntity?,returnTime: freezed == returnTime ? _self.returnTime : returnTime // ignore: cast_nullable_to_non_nullable
as ClockTimeEntity?,coolingPeriodDays: null == coolingPeriodDays ? _self.coolingPeriodDays : coolingPeriodDays // ignore: cast_nullable_to_non_nullable
as int,coolingPeriodMode: null == coolingPeriodMode ? _self.coolingPeriodMode : coolingPeriodMode // ignore: cast_nullable_to_non_nullable
as CoolingPeriodMode,
  ));
}
/// Create a copy of BookingScheduleEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClockTimeEntityCopyWith<$Res>? get pickupTime {
    if (_self.pickupTime == null) {
    return null;
  }

  return $ClockTimeEntityCopyWith<$Res>(_self.pickupTime!, (value) {
    return _then(_self.copyWith(pickupTime: value));
  });
}/// Create a copy of BookingScheduleEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClockTimeEntityCopyWith<$Res>? get returnTime {
    if (_self.returnTime == null) {
    return null;
  }

  return $ClockTimeEntityCopyWith<$Res>(_self.returnTime!, (value) {
    return _then(_self.copyWith(returnTime: value));
  });
}
}


/// Adds pattern-matching-related methods to [BookingScheduleEntity].
extension BookingScheduleEntityPatterns on BookingScheduleEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingScheduleEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingScheduleEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingScheduleEntity value)  $default,){
final _that = this;
switch (_that) {
case _BookingScheduleEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingScheduleEntity value)?  $default,){
final _that = this;
switch (_that) {
case _BookingScheduleEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime pickupDate,  DateTime returnDate,  ClockTimeEntity? pickupTime,  ClockTimeEntity? returnTime,  int coolingPeriodDays,  CoolingPeriodMode coolingPeriodMode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingScheduleEntity() when $default != null:
return $default(_that.pickupDate,_that.returnDate,_that.pickupTime,_that.returnTime,_that.coolingPeriodDays,_that.coolingPeriodMode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime pickupDate,  DateTime returnDate,  ClockTimeEntity? pickupTime,  ClockTimeEntity? returnTime,  int coolingPeriodDays,  CoolingPeriodMode coolingPeriodMode)  $default,) {final _that = this;
switch (_that) {
case _BookingScheduleEntity():
return $default(_that.pickupDate,_that.returnDate,_that.pickupTime,_that.returnTime,_that.coolingPeriodDays,_that.coolingPeriodMode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime pickupDate,  DateTime returnDate,  ClockTimeEntity? pickupTime,  ClockTimeEntity? returnTime,  int coolingPeriodDays,  CoolingPeriodMode coolingPeriodMode)?  $default,) {final _that = this;
switch (_that) {
case _BookingScheduleEntity() when $default != null:
return $default(_that.pickupDate,_that.returnDate,_that.pickupTime,_that.returnTime,_that.coolingPeriodDays,_that.coolingPeriodMode);case _:
  return null;

}
}

}

/// @nodoc


class _BookingScheduleEntity extends BookingScheduleEntity {
  const _BookingScheduleEntity({required this.pickupDate, required this.returnDate, this.pickupTime, this.returnTime, required this.coolingPeriodDays, required this.coolingPeriodMode}): super._();
  

@override final  DateTime pickupDate;
@override final  DateTime returnDate;
@override final  ClockTimeEntity? pickupTime;
@override final  ClockTimeEntity? returnTime;
@override final  int coolingPeriodDays;
@override final  CoolingPeriodMode coolingPeriodMode;

/// Create a copy of BookingScheduleEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingScheduleEntityCopyWith<_BookingScheduleEntity> get copyWith => __$BookingScheduleEntityCopyWithImpl<_BookingScheduleEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingScheduleEntity&&(identical(other.pickupDate, pickupDate) || other.pickupDate == pickupDate)&&(identical(other.returnDate, returnDate) || other.returnDate == returnDate)&&(identical(other.pickupTime, pickupTime) || other.pickupTime == pickupTime)&&(identical(other.returnTime, returnTime) || other.returnTime == returnTime)&&(identical(other.coolingPeriodDays, coolingPeriodDays) || other.coolingPeriodDays == coolingPeriodDays)&&(identical(other.coolingPeriodMode, coolingPeriodMode) || other.coolingPeriodMode == coolingPeriodMode));
}


@override
int get hashCode {
    return Object.hash(runtimeType,pickupDate,returnDate,pickupTime,returnTime,coolingPeriodDays,coolingPeriodMode);
}

@override
String toString() {
    return 'BookingScheduleEntity(pickupDate: $pickupDate, returnDate: $returnDate, pickupTime: $pickupTime, returnTime: $returnTime, coolingPeriodDays: $coolingPeriodDays, coolingPeriodMode: $coolingPeriodMode)';
}


}

/// @nodoc
abstract mixin class _$BookingScheduleEntityCopyWith<$Res> implements $BookingScheduleEntityCopyWith<$Res> {
  factory _$BookingScheduleEntityCopyWith(_BookingScheduleEntity value, $Res Function(_BookingScheduleEntity) _then) = __$BookingScheduleEntityCopyWithImpl;
@override @useResult
$Res call({
 DateTime pickupDate, DateTime returnDate, ClockTimeEntity? pickupTime, ClockTimeEntity? returnTime, int coolingPeriodDays, CoolingPeriodMode coolingPeriodMode
});


@override $ClockTimeEntityCopyWith<$Res>? get pickupTime;@override $ClockTimeEntityCopyWith<$Res>? get returnTime;

}
/// @nodoc
class __$BookingScheduleEntityCopyWithImpl<$Res>
    implements _$BookingScheduleEntityCopyWith<$Res> {
  __$BookingScheduleEntityCopyWithImpl(this._self, this._then);

  final _BookingScheduleEntity _self;
  final $Res Function(_BookingScheduleEntity) _then;

/// Create a copy of BookingScheduleEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pickupDate = null,Object? returnDate = null,Object? pickupTime = freezed,Object? returnTime = freezed,Object? coolingPeriodDays = null,Object? coolingPeriodMode = null,}) {
  return _then(_BookingScheduleEntity(
pickupDate: null == pickupDate ? _self.pickupDate : pickupDate // ignore: cast_nullable_to_non_nullable
as DateTime,returnDate: null == returnDate ? _self.returnDate : returnDate // ignore: cast_nullable_to_non_nullable
as DateTime,pickupTime: freezed == pickupTime ? _self.pickupTime : pickupTime // ignore: cast_nullable_to_non_nullable
as ClockTimeEntity?,returnTime: freezed == returnTime ? _self.returnTime : returnTime // ignore: cast_nullable_to_non_nullable
as ClockTimeEntity?,coolingPeriodDays: null == coolingPeriodDays ? _self.coolingPeriodDays : coolingPeriodDays // ignore: cast_nullable_to_non_nullable
as int,coolingPeriodMode: null == coolingPeriodMode ? _self.coolingPeriodMode : coolingPeriodMode // ignore: cast_nullable_to_non_nullable
as CoolingPeriodMode,
  ));
}

/// Create a copy of BookingScheduleEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClockTimeEntityCopyWith<$Res>? get pickupTime {
    if (_self.pickupTime == null) {
    return null;
  }

  return $ClockTimeEntityCopyWith<$Res>(_self.pickupTime!, (value) {
    return _then(_self.copyWith(pickupTime: value));
  });
}/// Create a copy of BookingScheduleEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClockTimeEntityCopyWith<$Res>? get returnTime {
    if (_self.returnTime == null) {
    return null;
  }

  return $ClockTimeEntityCopyWith<$Res>(_self.returnTime!, (value) {
    return _then(_self.copyWith(returnTime: value));
  });
}
}

// dart format on
