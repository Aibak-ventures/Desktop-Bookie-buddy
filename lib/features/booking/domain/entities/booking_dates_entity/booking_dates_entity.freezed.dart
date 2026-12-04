// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_dates_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BookingDatesEntity {

 DateTime get pickupDate; DateTime get returnDate; ClockTimeEntity? get pickupTime; ClockTimeEntity? get returnTime; int get coolingDays; CoolingPeriodMode get coolingMode;/// Days added by hand on top of the dates.
 int get extraDays;/// The booked date, when set (create: it follows a past pickup date
/// until [isBookedDatePicked]).
 DateTime? get bookedDate;/// The user picked [bookedDate], so it no longer follows the pickup.
 bool get isBookedDatePicked;
/// Create a copy of BookingDatesEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingDatesEntityCopyWith<BookingDatesEntity> get copyWith => _$BookingDatesEntityCopyWithImpl<BookingDatesEntity>(this as BookingDatesEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BookingDatesEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingDatesEntity&&(identical(other.pickupDate, _this.pickupDate) || other.pickupDate == _this.pickupDate)&&(identical(other.returnDate, _this.returnDate) || other.returnDate == _this.returnDate)&&(identical(other.pickupTime, _this.pickupTime) || other.pickupTime == _this.pickupTime)&&(identical(other.returnTime, _this.returnTime) || other.returnTime == _this.returnTime)&&(identical(other.coolingDays, _this.coolingDays) || other.coolingDays == _this.coolingDays)&&(identical(other.coolingMode, _this.coolingMode) || other.coolingMode == _this.coolingMode)&&(identical(other.extraDays, _this.extraDays) || other.extraDays == _this.extraDays)&&(identical(other.bookedDate, _this.bookedDate) || other.bookedDate == _this.bookedDate)&&(identical(other.isBookedDatePicked, _this.isBookedDatePicked) || other.isBookedDatePicked == _this.isBookedDatePicked));
}


@override
int get hashCode {
  final _this = this as BookingDatesEntity;
  return Object.hash(runtimeType,_this.pickupDate,_this.returnDate,_this.pickupTime,_this.returnTime,_this.coolingDays,_this.coolingMode,_this.extraDays,_this.bookedDate,_this.isBookedDatePicked);
}

@override
String toString() {
  final _this = this as BookingDatesEntity;
  return 'BookingDatesEntity(pickupDate: ${_this.pickupDate}, returnDate: ${_this.returnDate}, pickupTime: ${_this.pickupTime}, returnTime: ${_this.returnTime}, coolingDays: ${_this.coolingDays}, coolingMode: ${_this.coolingMode}, extraDays: ${_this.extraDays}, bookedDate: ${_this.bookedDate}, isBookedDatePicked: ${_this.isBookedDatePicked})';
}


}

/// @nodoc
abstract mixin class $BookingDatesEntityCopyWith<$Res>  {
  factory $BookingDatesEntityCopyWith(BookingDatesEntity value, $Res Function(BookingDatesEntity) _then) = _$BookingDatesEntityCopyWithImpl;
@useResult
$Res call({
 DateTime pickupDate, DateTime returnDate, ClockTimeEntity? pickupTime, ClockTimeEntity? returnTime, int coolingDays, CoolingPeriodMode coolingMode, int extraDays, DateTime? bookedDate, bool isBookedDatePicked
});


$ClockTimeEntityCopyWith<$Res>? get pickupTime;$ClockTimeEntityCopyWith<$Res>? get returnTime;

}
/// @nodoc
class _$BookingDatesEntityCopyWithImpl<$Res>
    implements $BookingDatesEntityCopyWith<$Res> {
  _$BookingDatesEntityCopyWithImpl(this._self, this._then);

  final BookingDatesEntity _self;
  final $Res Function(BookingDatesEntity) _then;

/// Create a copy of BookingDatesEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pickupDate = null,Object? returnDate = null,Object? pickupTime = freezed,Object? returnTime = freezed,Object? coolingDays = null,Object? coolingMode = null,Object? extraDays = null,Object? bookedDate = freezed,Object? isBookedDatePicked = null,}) {
  return _then(BookingDatesEntity(
pickupDate: null == pickupDate ? _self.pickupDate : pickupDate // ignore: cast_nullable_to_non_nullable
as DateTime,returnDate: null == returnDate ? _self.returnDate : returnDate // ignore: cast_nullable_to_non_nullable
as DateTime,pickupTime: freezed == pickupTime ? _self.pickupTime : pickupTime // ignore: cast_nullable_to_non_nullable
as ClockTimeEntity?,returnTime: freezed == returnTime ? _self.returnTime : returnTime // ignore: cast_nullable_to_non_nullable
as ClockTimeEntity?,coolingDays: null == coolingDays ? _self.coolingDays : coolingDays // ignore: cast_nullable_to_non_nullable
as int,coolingMode: null == coolingMode ? _self.coolingMode : coolingMode // ignore: cast_nullable_to_non_nullable
as CoolingPeriodMode,extraDays: null == extraDays ? _self.extraDays : extraDays // ignore: cast_nullable_to_non_nullable
as int,bookedDate: freezed == bookedDate ? _self.bookedDate : bookedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,isBookedDatePicked: null == isBookedDatePicked ? _self.isBookedDatePicked : isBookedDatePicked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of BookingDatesEntity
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
}/// Create a copy of BookingDatesEntity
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


/// Adds pattern-matching-related methods to [BookingDatesEntity].
extension BookingDatesEntityPatterns on BookingDatesEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingDatesEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingDatesEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingDatesEntity value)  $default,){
final _that = this;
switch (_that) {
case _BookingDatesEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingDatesEntity value)?  $default,){
final _that = this;
switch (_that) {
case _BookingDatesEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime pickupDate,  DateTime returnDate,  ClockTimeEntity? pickupTime,  ClockTimeEntity? returnTime,  int coolingDays,  CoolingPeriodMode coolingMode,  int extraDays,  DateTime? bookedDate,  bool isBookedDatePicked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingDatesEntity() when $default != null:
return $default(_that.pickupDate,_that.returnDate,_that.pickupTime,_that.returnTime,_that.coolingDays,_that.coolingMode,_that.extraDays,_that.bookedDate,_that.isBookedDatePicked);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime pickupDate,  DateTime returnDate,  ClockTimeEntity? pickupTime,  ClockTimeEntity? returnTime,  int coolingDays,  CoolingPeriodMode coolingMode,  int extraDays,  DateTime? bookedDate,  bool isBookedDatePicked)  $default,) {final _that = this;
switch (_that) {
case _BookingDatesEntity():
return $default(_that.pickupDate,_that.returnDate,_that.pickupTime,_that.returnTime,_that.coolingDays,_that.coolingMode,_that.extraDays,_that.bookedDate,_that.isBookedDatePicked);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime pickupDate,  DateTime returnDate,  ClockTimeEntity? pickupTime,  ClockTimeEntity? returnTime,  int coolingDays,  CoolingPeriodMode coolingMode,  int extraDays,  DateTime? bookedDate,  bool isBookedDatePicked)?  $default,) {final _that = this;
switch (_that) {
case _BookingDatesEntity() when $default != null:
return $default(_that.pickupDate,_that.returnDate,_that.pickupTime,_that.returnTime,_that.coolingDays,_that.coolingMode,_that.extraDays,_that.bookedDate,_that.isBookedDatePicked);case _:
  return null;

}
}

}

/// @nodoc


class _BookingDatesEntity extends BookingDatesEntity {
  const _BookingDatesEntity({required this.pickupDate, required this.returnDate, this.pickupTime, this.returnTime, this.coolingDays = 0, this.coolingMode = CoolingPeriodMode.after, this.extraDays = 0, this.bookedDate, this.isBookedDatePicked = false}): super._();
  

@override final  DateTime pickupDate;
@override final  DateTime returnDate;
@override final  ClockTimeEntity? pickupTime;
@override final  ClockTimeEntity? returnTime;
@override@JsonKey() final  int coolingDays;
@override@JsonKey() final  CoolingPeriodMode coolingMode;
/// Days added by hand on top of the dates.
@override@JsonKey() final  int extraDays;
/// The booked date, when set (create: it follows a past pickup date
/// until [isBookedDatePicked]).
@override final  DateTime? bookedDate;
/// The user picked [bookedDate], so it no longer follows the pickup.
@override@JsonKey() final  bool isBookedDatePicked;

/// Create a copy of BookingDatesEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingDatesEntityCopyWith<_BookingDatesEntity> get copyWith => __$BookingDatesEntityCopyWithImpl<_BookingDatesEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingDatesEntity&&(identical(other.pickupDate, pickupDate) || other.pickupDate == pickupDate)&&(identical(other.returnDate, returnDate) || other.returnDate == returnDate)&&(identical(other.pickupTime, pickupTime) || other.pickupTime == pickupTime)&&(identical(other.returnTime, returnTime) || other.returnTime == returnTime)&&(identical(other.coolingDays, coolingDays) || other.coolingDays == coolingDays)&&(identical(other.coolingMode, coolingMode) || other.coolingMode == coolingMode)&&(identical(other.extraDays, extraDays) || other.extraDays == extraDays)&&(identical(other.bookedDate, bookedDate) || other.bookedDate == bookedDate)&&(identical(other.isBookedDatePicked, isBookedDatePicked) || other.isBookedDatePicked == isBookedDatePicked));
}


@override
int get hashCode {
    return Object.hash(runtimeType,pickupDate,returnDate,pickupTime,returnTime,coolingDays,coolingMode,extraDays,bookedDate,isBookedDatePicked);
}

@override
String toString() {
    return 'BookingDatesEntity(pickupDate: $pickupDate, returnDate: $returnDate, pickupTime: $pickupTime, returnTime: $returnTime, coolingDays: $coolingDays, coolingMode: $coolingMode, extraDays: $extraDays, bookedDate: $bookedDate, isBookedDatePicked: $isBookedDatePicked)';
}


}

/// @nodoc
abstract mixin class _$BookingDatesEntityCopyWith<$Res> implements $BookingDatesEntityCopyWith<$Res> {
  factory _$BookingDatesEntityCopyWith(_BookingDatesEntity value, $Res Function(_BookingDatesEntity) _then) = __$BookingDatesEntityCopyWithImpl;
@override @useResult
$Res call({
 DateTime pickupDate, DateTime returnDate, ClockTimeEntity? pickupTime, ClockTimeEntity? returnTime, int coolingDays, CoolingPeriodMode coolingMode, int extraDays, DateTime? bookedDate, bool isBookedDatePicked
});


@override $ClockTimeEntityCopyWith<$Res>? get pickupTime;@override $ClockTimeEntityCopyWith<$Res>? get returnTime;

}
/// @nodoc
class __$BookingDatesEntityCopyWithImpl<$Res>
    implements _$BookingDatesEntityCopyWith<$Res> {
  __$BookingDatesEntityCopyWithImpl(this._self, this._then);

  final _BookingDatesEntity _self;
  final $Res Function(_BookingDatesEntity) _then;

/// Create a copy of BookingDatesEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pickupDate = null,Object? returnDate = null,Object? pickupTime = freezed,Object? returnTime = freezed,Object? coolingDays = null,Object? coolingMode = null,Object? extraDays = null,Object? bookedDate = freezed,Object? isBookedDatePicked = null,}) {
  return _then(_BookingDatesEntity(
pickupDate: null == pickupDate ? _self.pickupDate : pickupDate // ignore: cast_nullable_to_non_nullable
as DateTime,returnDate: null == returnDate ? _self.returnDate : returnDate // ignore: cast_nullable_to_non_nullable
as DateTime,pickupTime: freezed == pickupTime ? _self.pickupTime : pickupTime // ignore: cast_nullable_to_non_nullable
as ClockTimeEntity?,returnTime: freezed == returnTime ? _self.returnTime : returnTime // ignore: cast_nullable_to_non_nullable
as ClockTimeEntity?,coolingDays: null == coolingDays ? _self.coolingDays : coolingDays // ignore: cast_nullable_to_non_nullable
as int,coolingMode: null == coolingMode ? _self.coolingMode : coolingMode // ignore: cast_nullable_to_non_nullable
as CoolingPeriodMode,extraDays: null == extraDays ? _self.extraDays : extraDays // ignore: cast_nullable_to_non_nullable
as int,bookedDate: freezed == bookedDate ? _self.bookedDate : bookedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,isBookedDatePicked: null == isBookedDatePicked ? _self.isBookedDatePicked : isBookedDatePicked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of BookingDatesEntity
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
}/// Create a copy of BookingDatesEntity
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
