// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'save_old_booking_form_values.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SaveOldBookingFormValues {

 BookingScheduleEntity get schedule;/// Days added by hand.
 int get extraDays;/// Only a past one; null means today.
 DateTime? get bookedDate; ClientRequestEntity get client; String get clientAddress; int? get staffId; List<BookingVariantEntity> get variants; int get discountAmount;/// As typed (not calculated).
 int get taxAmount; int? get accountId; String get description;
/// Create a copy of SaveOldBookingFormValues
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaveOldBookingFormValuesCopyWith<SaveOldBookingFormValues> get copyWith => _$SaveOldBookingFormValuesCopyWithImpl<SaveOldBookingFormValues>(this as SaveOldBookingFormValues, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SaveOldBookingFormValues;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveOldBookingFormValues&&(identical(other.schedule, _this.schedule) || other.schedule == _this.schedule)&&(identical(other.extraDays, _this.extraDays) || other.extraDays == _this.extraDays)&&(identical(other.bookedDate, _this.bookedDate) || other.bookedDate == _this.bookedDate)&&(identical(other.client, _this.client) || other.client == _this.client)&&(identical(other.clientAddress, _this.clientAddress) || other.clientAddress == _this.clientAddress)&&(identical(other.staffId, _this.staffId) || other.staffId == _this.staffId)&&const DeepCollectionEquality().equals(other.variants, _this.variants)&&(identical(other.discountAmount, _this.discountAmount) || other.discountAmount == _this.discountAmount)&&(identical(other.taxAmount, _this.taxAmount) || other.taxAmount == _this.taxAmount)&&(identical(other.accountId, _this.accountId) || other.accountId == _this.accountId)&&(identical(other.description, _this.description) || other.description == _this.description));
}


@override
int get hashCode {
  final _this = this as SaveOldBookingFormValues;
  return Object.hash(runtimeType,_this.schedule,_this.extraDays,_this.bookedDate,_this.client,_this.clientAddress,_this.staffId,const DeepCollectionEquality().hash(_this.variants),_this.discountAmount,_this.taxAmount,_this.accountId,_this.description);
}

@override
String toString() {
  final _this = this as SaveOldBookingFormValues;
  return 'SaveOldBookingFormValues(schedule: ${_this.schedule}, extraDays: ${_this.extraDays}, bookedDate: ${_this.bookedDate}, client: ${_this.client}, clientAddress: ${_this.clientAddress}, staffId: ${_this.staffId}, variants: ${_this.variants}, discountAmount: ${_this.discountAmount}, taxAmount: ${_this.taxAmount}, accountId: ${_this.accountId}, description: ${_this.description})';
}


}

/// @nodoc
abstract mixin class $SaveOldBookingFormValuesCopyWith<$Res>  {
  factory $SaveOldBookingFormValuesCopyWith(SaveOldBookingFormValues value, $Res Function(SaveOldBookingFormValues) _then) = _$SaveOldBookingFormValuesCopyWithImpl;
@useResult
$Res call({
 BookingScheduleEntity schedule, int extraDays, DateTime? bookedDate, ClientRequestEntity client, String clientAddress, int? staffId, List<BookingVariantEntity> variants, int discountAmount, int taxAmount, int? accountId, String description
});


$BookingScheduleEntityCopyWith<$Res> get schedule;$ClientRequestEntityCopyWith<$Res> get client;

}
/// @nodoc
class _$SaveOldBookingFormValuesCopyWithImpl<$Res>
    implements $SaveOldBookingFormValuesCopyWith<$Res> {
  _$SaveOldBookingFormValuesCopyWithImpl(this._self, this._then);

  final SaveOldBookingFormValues _self;
  final $Res Function(SaveOldBookingFormValues) _then;

/// Create a copy of SaveOldBookingFormValues
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schedule = null,Object? extraDays = null,Object? bookedDate = freezed,Object? client = null,Object? clientAddress = null,Object? staffId = freezed,Object? variants = null,Object? discountAmount = null,Object? taxAmount = null,Object? accountId = freezed,Object? description = null,}) {
  return _then(SaveOldBookingFormValues(
schedule: null == schedule ? _self.schedule : schedule // ignore: cast_nullable_to_non_nullable
as BookingScheduleEntity,extraDays: null == extraDays ? _self.extraDays : extraDays // ignore: cast_nullable_to_non_nullable
as int,bookedDate: freezed == bookedDate ? _self.bookedDate : bookedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,client: null == client ? _self.client : client // ignore: cast_nullable_to_non_nullable
as ClientRequestEntity,clientAddress: null == clientAddress ? _self.clientAddress : clientAddress // ignore: cast_nullable_to_non_nullable
as String,staffId: freezed == staffId ? _self.staffId : staffId // ignore: cast_nullable_to_non_nullable
as int?,variants: null == variants ? _self.variants : variants // ignore: cast_nullable_to_non_nullable
as List<BookingVariantEntity>,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int,taxAmount: null == taxAmount ? _self.taxAmount : taxAmount // ignore: cast_nullable_to_non_nullable
as int,accountId: freezed == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as int?,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of SaveOldBookingFormValues
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingScheduleEntityCopyWith<$Res> get schedule {
  
  return $BookingScheduleEntityCopyWith<$Res>(_self.schedule, (value) {
    return _then(_self.copyWith(schedule: value));
  });
}/// Create a copy of SaveOldBookingFormValues
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClientRequestEntityCopyWith<$Res> get client {
  
  return $ClientRequestEntityCopyWith<$Res>(_self.client, (value) {
    return _then(_self.copyWith(client: value));
  });
}
}


/// Adds pattern-matching-related methods to [SaveOldBookingFormValues].
extension SaveOldBookingFormValuesPatterns on SaveOldBookingFormValues {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SaveOldBookingFormValues value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SaveOldBookingFormValues() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SaveOldBookingFormValues value)  $default,){
final _that = this;
switch (_that) {
case _SaveOldBookingFormValues():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SaveOldBookingFormValues value)?  $default,){
final _that = this;
switch (_that) {
case _SaveOldBookingFormValues() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BookingScheduleEntity schedule,  int extraDays,  DateTime? bookedDate,  ClientRequestEntity client,  String clientAddress,  int? staffId,  List<BookingVariantEntity> variants,  int discountAmount,  int taxAmount,  int? accountId,  String description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SaveOldBookingFormValues() when $default != null:
return $default(_that.schedule,_that.extraDays,_that.bookedDate,_that.client,_that.clientAddress,_that.staffId,_that.variants,_that.discountAmount,_that.taxAmount,_that.accountId,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BookingScheduleEntity schedule,  int extraDays,  DateTime? bookedDate,  ClientRequestEntity client,  String clientAddress,  int? staffId,  List<BookingVariantEntity> variants,  int discountAmount,  int taxAmount,  int? accountId,  String description)  $default,) {final _that = this;
switch (_that) {
case _SaveOldBookingFormValues():
return $default(_that.schedule,_that.extraDays,_that.bookedDate,_that.client,_that.clientAddress,_that.staffId,_that.variants,_that.discountAmount,_that.taxAmount,_that.accountId,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BookingScheduleEntity schedule,  int extraDays,  DateTime? bookedDate,  ClientRequestEntity client,  String clientAddress,  int? staffId,  List<BookingVariantEntity> variants,  int discountAmount,  int taxAmount,  int? accountId,  String description)?  $default,) {final _that = this;
switch (_that) {
case _SaveOldBookingFormValues() when $default != null:
return $default(_that.schedule,_that.extraDays,_that.bookedDate,_that.client,_that.clientAddress,_that.staffId,_that.variants,_that.discountAmount,_that.taxAmount,_that.accountId,_that.description);case _:
  return null;

}
}

}

/// @nodoc


class _SaveOldBookingFormValues implements SaveOldBookingFormValues {
  const _SaveOldBookingFormValues({required this.schedule, required this.extraDays, this.bookedDate, required this.client, required this.clientAddress, this.staffId, required  List<BookingVariantEntity> variants, required this.discountAmount, required this.taxAmount, this.accountId, required this.description}): _variants = variants;
  

@override final  BookingScheduleEntity schedule;
/// Days added by hand.
@override final  int extraDays;
/// Only a past one; null means today.
@override final  DateTime? bookedDate;
@override final  ClientRequestEntity client;
@override final  String clientAddress;
@override final  int? staffId;
 final  List<BookingVariantEntity> _variants;
@override List<BookingVariantEntity> get variants {
  if (_variants is EqualUnmodifiableListView) return _variants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_variants);
}

@override final  int discountAmount;
/// As typed (not calculated).
@override final  int taxAmount;
@override final  int? accountId;
@override final  String description;

/// Create a copy of SaveOldBookingFormValues
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaveOldBookingFormValuesCopyWith<_SaveOldBookingFormValues> get copyWith => __$SaveOldBookingFormValuesCopyWithImpl<_SaveOldBookingFormValues>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaveOldBookingFormValues&&(identical(other.schedule, schedule) || other.schedule == schedule)&&(identical(other.extraDays, extraDays) || other.extraDays == extraDays)&&(identical(other.bookedDate, bookedDate) || other.bookedDate == bookedDate)&&(identical(other.client, client) || other.client == client)&&(identical(other.clientAddress, clientAddress) || other.clientAddress == clientAddress)&&(identical(other.staffId, staffId) || other.staffId == staffId)&&const DeepCollectionEquality().equals(other.variants, _variants)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.taxAmount, taxAmount) || other.taxAmount == taxAmount)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode {
    return Object.hash(runtimeType,schedule,extraDays,bookedDate,client,clientAddress,staffId,const DeepCollectionEquality().hash(_variants),discountAmount,taxAmount,accountId,description);
}

@override
String toString() {
    return 'SaveOldBookingFormValues(schedule: $schedule, extraDays: $extraDays, bookedDate: $bookedDate, client: $client, clientAddress: $clientAddress, staffId: $staffId, variants: $variants, discountAmount: $discountAmount, taxAmount: $taxAmount, accountId: $accountId, description: $description)';
}


}

/// @nodoc
abstract mixin class _$SaveOldBookingFormValuesCopyWith<$Res> implements $SaveOldBookingFormValuesCopyWith<$Res> {
  factory _$SaveOldBookingFormValuesCopyWith(_SaveOldBookingFormValues value, $Res Function(_SaveOldBookingFormValues) _then) = __$SaveOldBookingFormValuesCopyWithImpl;
@override @useResult
$Res call({
 BookingScheduleEntity schedule, int extraDays, DateTime? bookedDate, ClientRequestEntity client, String clientAddress, int? staffId, List<BookingVariantEntity> variants, int discountAmount, int taxAmount, int? accountId, String description
});


@override $BookingScheduleEntityCopyWith<$Res> get schedule;@override $ClientRequestEntityCopyWith<$Res> get client;

}
/// @nodoc
class __$SaveOldBookingFormValuesCopyWithImpl<$Res>
    implements _$SaveOldBookingFormValuesCopyWith<$Res> {
  __$SaveOldBookingFormValuesCopyWithImpl(this._self, this._then);

  final _SaveOldBookingFormValues _self;
  final $Res Function(_SaveOldBookingFormValues) _then;

/// Create a copy of SaveOldBookingFormValues
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schedule = null,Object? extraDays = null,Object? bookedDate = freezed,Object? client = null,Object? clientAddress = null,Object? staffId = freezed,Object? variants = null,Object? discountAmount = null,Object? taxAmount = null,Object? accountId = freezed,Object? description = null,}) {
  return _then(_SaveOldBookingFormValues(
schedule: null == schedule ? _self.schedule : schedule // ignore: cast_nullable_to_non_nullable
as BookingScheduleEntity,extraDays: null == extraDays ? _self.extraDays : extraDays // ignore: cast_nullable_to_non_nullable
as int,bookedDate: freezed == bookedDate ? _self.bookedDate : bookedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,client: null == client ? _self.client : client // ignore: cast_nullable_to_non_nullable
as ClientRequestEntity,clientAddress: null == clientAddress ? _self.clientAddress : clientAddress // ignore: cast_nullable_to_non_nullable
as String,staffId: freezed == staffId ? _self.staffId : staffId // ignore: cast_nullable_to_non_nullable
as int?,variants: null == variants ? _self._variants : variants // ignore: cast_nullable_to_non_nullable
as List<BookingVariantEntity>,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int,taxAmount: null == taxAmount ? _self.taxAmount : taxAmount // ignore: cast_nullable_to_non_nullable
as int,accountId: freezed == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as int?,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of SaveOldBookingFormValues
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingScheduleEntityCopyWith<$Res> get schedule {
  
  return $BookingScheduleEntityCopyWith<$Res>(_self.schedule, (value) {
    return _then(_self.copyWith(schedule: value));
  });
}/// Create a copy of SaveOldBookingFormValues
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClientRequestEntityCopyWith<$Res> get client {
  
  return $ClientRequestEntityCopyWith<$Res>(_self.client, (value) {
    return _then(_self.copyWith(client: value));
  });
}
}

// dart format on
