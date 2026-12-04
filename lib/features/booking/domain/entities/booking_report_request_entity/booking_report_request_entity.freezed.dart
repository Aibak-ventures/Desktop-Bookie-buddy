// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_report_request_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BookingReportRequestEntity {

 BookingListFilter get status; DateTime? get startDate; DateTime? get endDate; PurchaseMode? get purchaseMode;
/// Create a copy of BookingReportRequestEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingReportRequestEntityCopyWith<BookingReportRequestEntity> get copyWith => _$BookingReportRequestEntityCopyWithImpl<BookingReportRequestEntity>(this as BookingReportRequestEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BookingReportRequestEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingReportRequestEntity&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.endDate, _this.endDate) || other.endDate == _this.endDate)&&(identical(other.purchaseMode, _this.purchaseMode) || other.purchaseMode == _this.purchaseMode));
}


@override
int get hashCode {
  final _this = this as BookingReportRequestEntity;
  return Object.hash(runtimeType,_this.status,_this.startDate,_this.endDate,_this.purchaseMode);
}

@override
String toString() {
  final _this = this as BookingReportRequestEntity;
  return 'BookingReportRequestEntity(status: ${_this.status}, startDate: ${_this.startDate}, endDate: ${_this.endDate}, purchaseMode: ${_this.purchaseMode})';
}


}

/// @nodoc
abstract mixin class $BookingReportRequestEntityCopyWith<$Res>  {
  factory $BookingReportRequestEntityCopyWith(BookingReportRequestEntity value, $Res Function(BookingReportRequestEntity) _then) = _$BookingReportRequestEntityCopyWithImpl;
@useResult
$Res call({
 BookingListFilter status, DateTime? startDate, DateTime? endDate, PurchaseMode? purchaseMode
});




}
/// @nodoc
class _$BookingReportRequestEntityCopyWithImpl<$Res>
    implements $BookingReportRequestEntityCopyWith<$Res> {
  _$BookingReportRequestEntityCopyWithImpl(this._self, this._then);

  final BookingReportRequestEntity _self;
  final $Res Function(BookingReportRequestEntity) _then;

/// Create a copy of BookingReportRequestEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? startDate = freezed,Object? endDate = freezed,Object? purchaseMode = freezed,}) {
  return _then(BookingReportRequestEntity(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BookingListFilter,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,purchaseMode: freezed == purchaseMode ? _self.purchaseMode : purchaseMode // ignore: cast_nullable_to_non_nullable
as PurchaseMode?,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingReportRequestEntity].
extension BookingReportRequestEntityPatterns on BookingReportRequestEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingReportRequestEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingReportRequestEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingReportRequestEntity value)  $default,){
final _that = this;
switch (_that) {
case _BookingReportRequestEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingReportRequestEntity value)?  $default,){
final _that = this;
switch (_that) {
case _BookingReportRequestEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BookingListFilter status,  DateTime? startDate,  DateTime? endDate,  PurchaseMode? purchaseMode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingReportRequestEntity() when $default != null:
return $default(_that.status,_that.startDate,_that.endDate,_that.purchaseMode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BookingListFilter status,  DateTime? startDate,  DateTime? endDate,  PurchaseMode? purchaseMode)  $default,) {final _that = this;
switch (_that) {
case _BookingReportRequestEntity():
return $default(_that.status,_that.startDate,_that.endDate,_that.purchaseMode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BookingListFilter status,  DateTime? startDate,  DateTime? endDate,  PurchaseMode? purchaseMode)?  $default,) {final _that = this;
switch (_that) {
case _BookingReportRequestEntity() when $default != null:
return $default(_that.status,_that.startDate,_that.endDate,_that.purchaseMode);case _:
  return null;

}
}

}

/// @nodoc


class _BookingReportRequestEntity implements BookingReportRequestEntity {
  const _BookingReportRequestEntity({required this.status, this.startDate, this.endDate, this.purchaseMode});
  

@override final  BookingListFilter status;
@override final  DateTime? startDate;
@override final  DateTime? endDate;
@override final  PurchaseMode? purchaseMode;

/// Create a copy of BookingReportRequestEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingReportRequestEntityCopyWith<_BookingReportRequestEntity> get copyWith => __$BookingReportRequestEntityCopyWithImpl<_BookingReportRequestEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingReportRequestEntity&&(identical(other.status, status) || other.status == status)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.purchaseMode, purchaseMode) || other.purchaseMode == purchaseMode));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,startDate,endDate,purchaseMode);
}

@override
String toString() {
    return 'BookingReportRequestEntity(status: $status, startDate: $startDate, endDate: $endDate, purchaseMode: $purchaseMode)';
}


}

/// @nodoc
abstract mixin class _$BookingReportRequestEntityCopyWith<$Res> implements $BookingReportRequestEntityCopyWith<$Res> {
  factory _$BookingReportRequestEntityCopyWith(_BookingReportRequestEntity value, $Res Function(_BookingReportRequestEntity) _then) = __$BookingReportRequestEntityCopyWithImpl;
@override @useResult
$Res call({
 BookingListFilter status, DateTime? startDate, DateTime? endDate, PurchaseMode? purchaseMode
});




}
/// @nodoc
class __$BookingReportRequestEntityCopyWithImpl<$Res>
    implements _$BookingReportRequestEntityCopyWith<$Res> {
  __$BookingReportRequestEntityCopyWithImpl(this._self, this._then);

  final _BookingReportRequestEntity _self;
  final $Res Function(_BookingReportRequestEntity) _then;

/// Create a copy of BookingReportRequestEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? startDate = freezed,Object? endDate = freezed,Object? purchaseMode = freezed,}) {
  return _then(_BookingReportRequestEntity(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BookingListFilter,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,purchaseMode: freezed == purchaseMode ? _self.purchaseMode : purchaseMode // ignore: cast_nullable_to_non_nullable
as PurchaseMode?,
  ));
}


}

// dart format on
