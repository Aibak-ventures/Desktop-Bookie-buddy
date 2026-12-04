// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'old_booking_create_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OldBookingCreateEntity {

/// Pickup and return dates only.
 BookingScheduleEntity get schedule;/// When it was booked, if before today; null means today.
 DateTime? get bookedDate;/// An existing client, or [newClient] to create one (E.164 phones).
 int? get clientId; ClientRequestEntity? get newClient; String get clientAddress;/// Optional for an old booking.
 int? get staffId; List<BookingVariantEntity> get variants;/// Absolute amount.
 int get discountAmount;/// The tax as the user typed it for this record (not computed from the
/// shop's tax settings); added after the discount.
 int get taxAmount;/// The account the whole amount was paid into.
 int get accountId; String? get description;
/// Create a copy of OldBookingCreateEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OldBookingCreateEntityCopyWith<OldBookingCreateEntity> get copyWith => _$OldBookingCreateEntityCopyWithImpl<OldBookingCreateEntity>(this as OldBookingCreateEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OldBookingCreateEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OldBookingCreateEntity&&(identical(other.schedule, _this.schedule) || other.schedule == _this.schedule)&&(identical(other.bookedDate, _this.bookedDate) || other.bookedDate == _this.bookedDate)&&(identical(other.clientId, _this.clientId) || other.clientId == _this.clientId)&&(identical(other.newClient, _this.newClient) || other.newClient == _this.newClient)&&(identical(other.clientAddress, _this.clientAddress) || other.clientAddress == _this.clientAddress)&&(identical(other.staffId, _this.staffId) || other.staffId == _this.staffId)&&const DeepCollectionEquality().equals(other.variants, _this.variants)&&(identical(other.discountAmount, _this.discountAmount) || other.discountAmount == _this.discountAmount)&&(identical(other.taxAmount, _this.taxAmount) || other.taxAmount == _this.taxAmount)&&(identical(other.accountId, _this.accountId) || other.accountId == _this.accountId)&&(identical(other.description, _this.description) || other.description == _this.description));
}


@override
int get hashCode {
  final _this = this as OldBookingCreateEntity;
  return Object.hash(runtimeType,_this.schedule,_this.bookedDate,_this.clientId,_this.newClient,_this.clientAddress,_this.staffId,const DeepCollectionEquality().hash(_this.variants),_this.discountAmount,_this.taxAmount,_this.accountId,_this.description);
}

@override
String toString() {
  final _this = this as OldBookingCreateEntity;
  return 'OldBookingCreateEntity(schedule: ${_this.schedule}, bookedDate: ${_this.bookedDate}, clientId: ${_this.clientId}, newClient: ${_this.newClient}, clientAddress: ${_this.clientAddress}, staffId: ${_this.staffId}, variants: ${_this.variants}, discountAmount: ${_this.discountAmount}, taxAmount: ${_this.taxAmount}, accountId: ${_this.accountId}, description: ${_this.description})';
}


}

/// @nodoc
abstract mixin class $OldBookingCreateEntityCopyWith<$Res>  {
  factory $OldBookingCreateEntityCopyWith(OldBookingCreateEntity value, $Res Function(OldBookingCreateEntity) _then) = _$OldBookingCreateEntityCopyWithImpl;
@useResult
$Res call({
 BookingScheduleEntity schedule, DateTime? bookedDate, int? clientId, ClientRequestEntity? newClient, String clientAddress, int? staffId, List<BookingVariantEntity> variants, int discountAmount, int taxAmount, int accountId, String? description
});


$BookingScheduleEntityCopyWith<$Res> get schedule;$ClientRequestEntityCopyWith<$Res>? get newClient;

}
/// @nodoc
class _$OldBookingCreateEntityCopyWithImpl<$Res>
    implements $OldBookingCreateEntityCopyWith<$Res> {
  _$OldBookingCreateEntityCopyWithImpl(this._self, this._then);

  final OldBookingCreateEntity _self;
  final $Res Function(OldBookingCreateEntity) _then;

/// Create a copy of OldBookingCreateEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schedule = null,Object? bookedDate = freezed,Object? clientId = freezed,Object? newClient = freezed,Object? clientAddress = null,Object? staffId = freezed,Object? variants = null,Object? discountAmount = null,Object? taxAmount = null,Object? accountId = null,Object? description = freezed,}) {
  return _then(OldBookingCreateEntity(
schedule: null == schedule ? _self.schedule : schedule // ignore: cast_nullable_to_non_nullable
as BookingScheduleEntity,bookedDate: freezed == bookedDate ? _self.bookedDate : bookedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,clientId: freezed == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as int?,newClient: freezed == newClient ? _self.newClient : newClient // ignore: cast_nullable_to_non_nullable
as ClientRequestEntity?,clientAddress: null == clientAddress ? _self.clientAddress : clientAddress // ignore: cast_nullable_to_non_nullable
as String,staffId: freezed == staffId ? _self.staffId : staffId // ignore: cast_nullable_to_non_nullable
as int?,variants: null == variants ? _self.variants : variants // ignore: cast_nullable_to_non_nullable
as List<BookingVariantEntity>,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int,taxAmount: null == taxAmount ? _self.taxAmount : taxAmount // ignore: cast_nullable_to_non_nullable
as int,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as int,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of OldBookingCreateEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingScheduleEntityCopyWith<$Res> get schedule {
  
  return $BookingScheduleEntityCopyWith<$Res>(_self.schedule, (value) {
    return _then(_self.copyWith(schedule: value));
  });
}/// Create a copy of OldBookingCreateEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClientRequestEntityCopyWith<$Res>? get newClient {
    if (_self.newClient == null) {
    return null;
  }

  return $ClientRequestEntityCopyWith<$Res>(_self.newClient!, (value) {
    return _then(_self.copyWith(newClient: value));
  });
}
}


/// Adds pattern-matching-related methods to [OldBookingCreateEntity].
extension OldBookingCreateEntityPatterns on OldBookingCreateEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OldBookingCreateEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OldBookingCreateEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OldBookingCreateEntity value)  $default,){
final _that = this;
switch (_that) {
case _OldBookingCreateEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OldBookingCreateEntity value)?  $default,){
final _that = this;
switch (_that) {
case _OldBookingCreateEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BookingScheduleEntity schedule,  DateTime? bookedDate,  int? clientId,  ClientRequestEntity? newClient,  String clientAddress,  int? staffId,  List<BookingVariantEntity> variants,  int discountAmount,  int taxAmount,  int accountId,  String? description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OldBookingCreateEntity() when $default != null:
return $default(_that.schedule,_that.bookedDate,_that.clientId,_that.newClient,_that.clientAddress,_that.staffId,_that.variants,_that.discountAmount,_that.taxAmount,_that.accountId,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BookingScheduleEntity schedule,  DateTime? bookedDate,  int? clientId,  ClientRequestEntity? newClient,  String clientAddress,  int? staffId,  List<BookingVariantEntity> variants,  int discountAmount,  int taxAmount,  int accountId,  String? description)  $default,) {final _that = this;
switch (_that) {
case _OldBookingCreateEntity():
return $default(_that.schedule,_that.bookedDate,_that.clientId,_that.newClient,_that.clientAddress,_that.staffId,_that.variants,_that.discountAmount,_that.taxAmount,_that.accountId,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BookingScheduleEntity schedule,  DateTime? bookedDate,  int? clientId,  ClientRequestEntity? newClient,  String clientAddress,  int? staffId,  List<BookingVariantEntity> variants,  int discountAmount,  int taxAmount,  int accountId,  String? description)?  $default,) {final _that = this;
switch (_that) {
case _OldBookingCreateEntity() when $default != null:
return $default(_that.schedule,_that.bookedDate,_that.clientId,_that.newClient,_that.clientAddress,_that.staffId,_that.variants,_that.discountAmount,_that.taxAmount,_that.accountId,_that.description);case _:
  return null;

}
}

}

/// @nodoc


class _OldBookingCreateEntity extends OldBookingCreateEntity {
  const _OldBookingCreateEntity({required this.schedule, this.bookedDate, this.clientId, this.newClient, this.clientAddress = '', this.staffId, required  List<BookingVariantEntity> variants, this.discountAmount = 0, this.taxAmount = 0, required this.accountId, this.description}): _variants = variants,super._();
  

/// Pickup and return dates only.
@override final  BookingScheduleEntity schedule;
/// When it was booked, if before today; null means today.
@override final  DateTime? bookedDate;
/// An existing client, or [newClient] to create one (E.164 phones).
@override final  int? clientId;
@override final  ClientRequestEntity? newClient;
@override@JsonKey() final  String clientAddress;
/// Optional for an old booking.
@override final  int? staffId;
 final  List<BookingVariantEntity> _variants;
@override List<BookingVariantEntity> get variants {
  if (_variants is EqualUnmodifiableListView) return _variants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_variants);
}

/// Absolute amount.
@override@JsonKey() final  int discountAmount;
/// The tax as the user typed it for this record (not computed from the
/// shop's tax settings); added after the discount.
@override@JsonKey() final  int taxAmount;
/// The account the whole amount was paid into.
@override final  int accountId;
@override final  String? description;

/// Create a copy of OldBookingCreateEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OldBookingCreateEntityCopyWith<_OldBookingCreateEntity> get copyWith => __$OldBookingCreateEntityCopyWithImpl<_OldBookingCreateEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OldBookingCreateEntity&&(identical(other.schedule, schedule) || other.schedule == schedule)&&(identical(other.bookedDate, bookedDate) || other.bookedDate == bookedDate)&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.newClient, newClient) || other.newClient == newClient)&&(identical(other.clientAddress, clientAddress) || other.clientAddress == clientAddress)&&(identical(other.staffId, staffId) || other.staffId == staffId)&&const DeepCollectionEquality().equals(other.variants, _variants)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.taxAmount, taxAmount) || other.taxAmount == taxAmount)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode {
    return Object.hash(runtimeType,schedule,bookedDate,clientId,newClient,clientAddress,staffId,const DeepCollectionEquality().hash(_variants),discountAmount,taxAmount,accountId,description);
}

@override
String toString() {
    return 'OldBookingCreateEntity(schedule: $schedule, bookedDate: $bookedDate, clientId: $clientId, newClient: $newClient, clientAddress: $clientAddress, staffId: $staffId, variants: $variants, discountAmount: $discountAmount, taxAmount: $taxAmount, accountId: $accountId, description: $description)';
}


}

/// @nodoc
abstract mixin class _$OldBookingCreateEntityCopyWith<$Res> implements $OldBookingCreateEntityCopyWith<$Res> {
  factory _$OldBookingCreateEntityCopyWith(_OldBookingCreateEntity value, $Res Function(_OldBookingCreateEntity) _then) = __$OldBookingCreateEntityCopyWithImpl;
@override @useResult
$Res call({
 BookingScheduleEntity schedule, DateTime? bookedDate, int? clientId, ClientRequestEntity? newClient, String clientAddress, int? staffId, List<BookingVariantEntity> variants, int discountAmount, int taxAmount, int accountId, String? description
});


@override $BookingScheduleEntityCopyWith<$Res> get schedule;@override $ClientRequestEntityCopyWith<$Res>? get newClient;

}
/// @nodoc
class __$OldBookingCreateEntityCopyWithImpl<$Res>
    implements _$OldBookingCreateEntityCopyWith<$Res> {
  __$OldBookingCreateEntityCopyWithImpl(this._self, this._then);

  final _OldBookingCreateEntity _self;
  final $Res Function(_OldBookingCreateEntity) _then;

/// Create a copy of OldBookingCreateEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schedule = null,Object? bookedDate = freezed,Object? clientId = freezed,Object? newClient = freezed,Object? clientAddress = null,Object? staffId = freezed,Object? variants = null,Object? discountAmount = null,Object? taxAmount = null,Object? accountId = null,Object? description = freezed,}) {
  return _then(_OldBookingCreateEntity(
schedule: null == schedule ? _self.schedule : schedule // ignore: cast_nullable_to_non_nullable
as BookingScheduleEntity,bookedDate: freezed == bookedDate ? _self.bookedDate : bookedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,clientId: freezed == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as int?,newClient: freezed == newClient ? _self.newClient : newClient // ignore: cast_nullable_to_non_nullable
as ClientRequestEntity?,clientAddress: null == clientAddress ? _self.clientAddress : clientAddress // ignore: cast_nullable_to_non_nullable
as String,staffId: freezed == staffId ? _self.staffId : staffId // ignore: cast_nullable_to_non_nullable
as int?,variants: null == variants ? _self._variants : variants // ignore: cast_nullable_to_non_nullable
as List<BookingVariantEntity>,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int,taxAmount: null == taxAmount ? _self.taxAmount : taxAmount // ignore: cast_nullable_to_non_nullable
as int,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as int,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of OldBookingCreateEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingScheduleEntityCopyWith<$Res> get schedule {
  
  return $BookingScheduleEntityCopyWith<$Res>(_self.schedule, (value) {
    return _then(_self.copyWith(schedule: value));
  });
}/// Create a copy of OldBookingCreateEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClientRequestEntityCopyWith<$Res>? get newClient {
    if (_self.newClient == null) {
    return null;
  }

  return $ClientRequestEntityCopyWith<$Res>(_self.newClient!, (value) {
    return _then(_self.copyWith(newClient: value));
  });
}
}

// dart format on
