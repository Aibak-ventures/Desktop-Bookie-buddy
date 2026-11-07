// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_update_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BookingUpdateEntity {

 BookingScheduleUpdateEntity? get schedule; BookingClientUpdateEntity? get client; int? get staffId; BookingAmountsUpdateEntity? get amounts; int? get securityAccountId; List<BookingVariantUpdateEntity>? get variants; List<AdditionalChargesEntity>? get additionalCharges; PurchaseMode? get purchaseMode; DeliveryStatus? get deliveryStatus; String? get description; bool get sendInvoice;/// Only the changed `details` keys (locations, total product count…);
/// the backend merges them into the stored details.
 BookingOtherDetailsEntity? get otherDetails; List<DocumentFileEntity> get newDocuments; List<String> get removedDocumentUrls;
/// Create a copy of BookingUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingUpdateEntityCopyWith<BookingUpdateEntity> get copyWith => _$BookingUpdateEntityCopyWithImpl<BookingUpdateEntity>(this as BookingUpdateEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BookingUpdateEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingUpdateEntity&&(identical(other.schedule, _this.schedule) || other.schedule == _this.schedule)&&(identical(other.client, _this.client) || other.client == _this.client)&&(identical(other.staffId, _this.staffId) || other.staffId == _this.staffId)&&(identical(other.amounts, _this.amounts) || other.amounts == _this.amounts)&&(identical(other.securityAccountId, _this.securityAccountId) || other.securityAccountId == _this.securityAccountId)&&const DeepCollectionEquality().equals(other.variants, _this.variants)&&const DeepCollectionEquality().equals(other.additionalCharges, _this.additionalCharges)&&(identical(other.purchaseMode, _this.purchaseMode) || other.purchaseMode == _this.purchaseMode)&&(identical(other.deliveryStatus, _this.deliveryStatus) || other.deliveryStatus == _this.deliveryStatus)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.sendInvoice, _this.sendInvoice) || other.sendInvoice == _this.sendInvoice)&&(identical(other.otherDetails, _this.otherDetails) || other.otherDetails == _this.otherDetails)&&const DeepCollectionEquality().equals(other.newDocuments, _this.newDocuments)&&const DeepCollectionEquality().equals(other.removedDocumentUrls, _this.removedDocumentUrls));
}


@override
int get hashCode {
  final _this = this as BookingUpdateEntity;
  return Object.hash(runtimeType,_this.schedule,_this.client,_this.staffId,_this.amounts,_this.securityAccountId,const DeepCollectionEquality().hash(_this.variants),const DeepCollectionEquality().hash(_this.additionalCharges),_this.purchaseMode,_this.deliveryStatus,_this.description,_this.sendInvoice,_this.otherDetails,const DeepCollectionEquality().hash(_this.newDocuments),const DeepCollectionEquality().hash(_this.removedDocumentUrls));
}

@override
String toString() {
  final _this = this as BookingUpdateEntity;
  return 'BookingUpdateEntity(schedule: ${_this.schedule}, client: ${_this.client}, staffId: ${_this.staffId}, amounts: ${_this.amounts}, securityAccountId: ${_this.securityAccountId}, variants: ${_this.variants}, additionalCharges: ${_this.additionalCharges}, purchaseMode: ${_this.purchaseMode}, deliveryStatus: ${_this.deliveryStatus}, description: ${_this.description}, sendInvoice: ${_this.sendInvoice}, otherDetails: ${_this.otherDetails}, newDocuments: ${_this.newDocuments}, removedDocumentUrls: ${_this.removedDocumentUrls})';
}


}

/// @nodoc
abstract mixin class $BookingUpdateEntityCopyWith<$Res>  {
  factory $BookingUpdateEntityCopyWith(BookingUpdateEntity value, $Res Function(BookingUpdateEntity) _then) = _$BookingUpdateEntityCopyWithImpl;
@useResult
$Res call({
 BookingScheduleUpdateEntity? schedule, BookingClientUpdateEntity? client, int? staffId, BookingAmountsUpdateEntity? amounts, int? securityAccountId, List<BookingVariantUpdateEntity>? variants, List<AdditionalChargesEntity>? additionalCharges, PurchaseMode? purchaseMode, DeliveryStatus? deliveryStatus, String? description, bool sendInvoice, BookingOtherDetailsEntity? otherDetails, List<DocumentFileEntity> newDocuments, List<String> removedDocumentUrls
});


$BookingScheduleUpdateEntityCopyWith<$Res>? get schedule;$BookingClientUpdateEntityCopyWith<$Res>? get client;$BookingAmountsUpdateEntityCopyWith<$Res>? get amounts;$BookingOtherDetailsEntityCopyWith<$Res>? get otherDetails;

}
/// @nodoc
class _$BookingUpdateEntityCopyWithImpl<$Res>
    implements $BookingUpdateEntityCopyWith<$Res> {
  _$BookingUpdateEntityCopyWithImpl(this._self, this._then);

  final BookingUpdateEntity _self;
  final $Res Function(BookingUpdateEntity) _then;

/// Create a copy of BookingUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schedule = freezed,Object? client = freezed,Object? staffId = freezed,Object? amounts = freezed,Object? securityAccountId = freezed,Object? variants = freezed,Object? additionalCharges = freezed,Object? purchaseMode = freezed,Object? deliveryStatus = freezed,Object? description = freezed,Object? sendInvoice = null,Object? otherDetails = freezed,Object? newDocuments = null,Object? removedDocumentUrls = null,}) {
  return _then(BookingUpdateEntity(
schedule: freezed == schedule ? _self.schedule : schedule // ignore: cast_nullable_to_non_nullable
as BookingScheduleUpdateEntity?,client: freezed == client ? _self.client : client // ignore: cast_nullable_to_non_nullable
as BookingClientUpdateEntity?,staffId: freezed == staffId ? _self.staffId : staffId // ignore: cast_nullable_to_non_nullable
as int?,amounts: freezed == amounts ? _self.amounts : amounts // ignore: cast_nullable_to_non_nullable
as BookingAmountsUpdateEntity?,securityAccountId: freezed == securityAccountId ? _self.securityAccountId : securityAccountId // ignore: cast_nullable_to_non_nullable
as int?,variants: freezed == variants ? _self.variants : variants // ignore: cast_nullable_to_non_nullable
as List<BookingVariantUpdateEntity>?,additionalCharges: freezed == additionalCharges ? _self.additionalCharges : additionalCharges // ignore: cast_nullable_to_non_nullable
as List<AdditionalChargesEntity>?,purchaseMode: freezed == purchaseMode ? _self.purchaseMode : purchaseMode // ignore: cast_nullable_to_non_nullable
as PurchaseMode?,deliveryStatus: freezed == deliveryStatus ? _self.deliveryStatus : deliveryStatus // ignore: cast_nullable_to_non_nullable
as DeliveryStatus?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,sendInvoice: null == sendInvoice ? _self.sendInvoice : sendInvoice // ignore: cast_nullable_to_non_nullable
as bool,otherDetails: freezed == otherDetails ? _self.otherDetails : otherDetails // ignore: cast_nullable_to_non_nullable
as BookingOtherDetailsEntity?,newDocuments: null == newDocuments ? _self.newDocuments : newDocuments // ignore: cast_nullable_to_non_nullable
as List<DocumentFileEntity>,removedDocumentUrls: null == removedDocumentUrls ? _self.removedDocumentUrls : removedDocumentUrls // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of BookingUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingScheduleUpdateEntityCopyWith<$Res>? get schedule {
    if (_self.schedule == null) {
    return null;
  }

  return $BookingScheduleUpdateEntityCopyWith<$Res>(_self.schedule!, (value) {
    return _then(_self.copyWith(schedule: value));
  });
}/// Create a copy of BookingUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingClientUpdateEntityCopyWith<$Res>? get client {
    if (_self.client == null) {
    return null;
  }

  return $BookingClientUpdateEntityCopyWith<$Res>(_self.client!, (value) {
    return _then(_self.copyWith(client: value));
  });
}/// Create a copy of BookingUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingAmountsUpdateEntityCopyWith<$Res>? get amounts {
    if (_self.amounts == null) {
    return null;
  }

  return $BookingAmountsUpdateEntityCopyWith<$Res>(_self.amounts!, (value) {
    return _then(_self.copyWith(amounts: value));
  });
}/// Create a copy of BookingUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingOtherDetailsEntityCopyWith<$Res>? get otherDetails {
    if (_self.otherDetails == null) {
    return null;
  }

  return $BookingOtherDetailsEntityCopyWith<$Res>(_self.otherDetails!, (value) {
    return _then(_self.copyWith(otherDetails: value));
  });
}
}


/// Adds pattern-matching-related methods to [BookingUpdateEntity].
extension BookingUpdateEntityPatterns on BookingUpdateEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingUpdateEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingUpdateEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingUpdateEntity value)  $default,){
final _that = this;
switch (_that) {
case _BookingUpdateEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingUpdateEntity value)?  $default,){
final _that = this;
switch (_that) {
case _BookingUpdateEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BookingScheduleUpdateEntity? schedule,  BookingClientUpdateEntity? client,  int? staffId,  BookingAmountsUpdateEntity? amounts,  int? securityAccountId,  List<BookingVariantUpdateEntity>? variants,  List<AdditionalChargesEntity>? additionalCharges,  PurchaseMode? purchaseMode,  DeliveryStatus? deliveryStatus,  String? description,  bool sendInvoice,  BookingOtherDetailsEntity? otherDetails,  List<DocumentFileEntity> newDocuments,  List<String> removedDocumentUrls)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingUpdateEntity() when $default != null:
return $default(_that.schedule,_that.client,_that.staffId,_that.amounts,_that.securityAccountId,_that.variants,_that.additionalCharges,_that.purchaseMode,_that.deliveryStatus,_that.description,_that.sendInvoice,_that.otherDetails,_that.newDocuments,_that.removedDocumentUrls);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BookingScheduleUpdateEntity? schedule,  BookingClientUpdateEntity? client,  int? staffId,  BookingAmountsUpdateEntity? amounts,  int? securityAccountId,  List<BookingVariantUpdateEntity>? variants,  List<AdditionalChargesEntity>? additionalCharges,  PurchaseMode? purchaseMode,  DeliveryStatus? deliveryStatus,  String? description,  bool sendInvoice,  BookingOtherDetailsEntity? otherDetails,  List<DocumentFileEntity> newDocuments,  List<String> removedDocumentUrls)  $default,) {final _that = this;
switch (_that) {
case _BookingUpdateEntity():
return $default(_that.schedule,_that.client,_that.staffId,_that.amounts,_that.securityAccountId,_that.variants,_that.additionalCharges,_that.purchaseMode,_that.deliveryStatus,_that.description,_that.sendInvoice,_that.otherDetails,_that.newDocuments,_that.removedDocumentUrls);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BookingScheduleUpdateEntity? schedule,  BookingClientUpdateEntity? client,  int? staffId,  BookingAmountsUpdateEntity? amounts,  int? securityAccountId,  List<BookingVariantUpdateEntity>? variants,  List<AdditionalChargesEntity>? additionalCharges,  PurchaseMode? purchaseMode,  DeliveryStatus? deliveryStatus,  String? description,  bool sendInvoice,  BookingOtherDetailsEntity? otherDetails,  List<DocumentFileEntity> newDocuments,  List<String> removedDocumentUrls)?  $default,) {final _that = this;
switch (_that) {
case _BookingUpdateEntity() when $default != null:
return $default(_that.schedule,_that.client,_that.staffId,_that.amounts,_that.securityAccountId,_that.variants,_that.additionalCharges,_that.purchaseMode,_that.deliveryStatus,_that.description,_that.sendInvoice,_that.otherDetails,_that.newDocuments,_that.removedDocumentUrls);case _:
  return null;

}
}

}

/// @nodoc


class _BookingUpdateEntity implements BookingUpdateEntity {
  const _BookingUpdateEntity({this.schedule, this.client, this.staffId, this.amounts, this.securityAccountId,  List<BookingVariantUpdateEntity>? variants,  List<AdditionalChargesEntity>? additionalCharges, this.purchaseMode, this.deliveryStatus, this.description, this.sendInvoice = false, this.otherDetails,  List<DocumentFileEntity> newDocuments = const [],  List<String> removedDocumentUrls = const []}): _variants = variants,_additionalCharges = additionalCharges,_newDocuments = newDocuments,_removedDocumentUrls = removedDocumentUrls;
  

@override final  BookingScheduleUpdateEntity? schedule;
@override final  BookingClientUpdateEntity? client;
@override final  int? staffId;
@override final  BookingAmountsUpdateEntity? amounts;
@override final  int? securityAccountId;
 final  List<BookingVariantUpdateEntity>? _variants;
@override List<BookingVariantUpdateEntity>? get variants {
  final value = _variants;
  if (value == null) return null;
  if (_variants is EqualUnmodifiableListView) return _variants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<AdditionalChargesEntity>? _additionalCharges;
@override List<AdditionalChargesEntity>? get additionalCharges {
  final value = _additionalCharges;
  if (value == null) return null;
  if (_additionalCharges is EqualUnmodifiableListView) return _additionalCharges;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  PurchaseMode? purchaseMode;
@override final  DeliveryStatus? deliveryStatus;
@override final  String? description;
@override@JsonKey() final  bool sendInvoice;
/// Only the changed `details` keys (locations, total product count…);
/// the backend merges them into the stored details.
@override final  BookingOtherDetailsEntity? otherDetails;
 final  List<DocumentFileEntity> _newDocuments;
@override@JsonKey() List<DocumentFileEntity> get newDocuments {
  if (_newDocuments is EqualUnmodifiableListView) return _newDocuments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_newDocuments);
}

 final  List<String> _removedDocumentUrls;
@override@JsonKey() List<String> get removedDocumentUrls {
  if (_removedDocumentUrls is EqualUnmodifiableListView) return _removedDocumentUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_removedDocumentUrls);
}


/// Create a copy of BookingUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingUpdateEntityCopyWith<_BookingUpdateEntity> get copyWith => __$BookingUpdateEntityCopyWithImpl<_BookingUpdateEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingUpdateEntity&&(identical(other.schedule, schedule) || other.schedule == schedule)&&(identical(other.client, client) || other.client == client)&&(identical(other.staffId, staffId) || other.staffId == staffId)&&(identical(other.amounts, amounts) || other.amounts == amounts)&&(identical(other.securityAccountId, securityAccountId) || other.securityAccountId == securityAccountId)&&const DeepCollectionEquality().equals(other.variants, _variants)&&const DeepCollectionEquality().equals(other.additionalCharges, _additionalCharges)&&(identical(other.purchaseMode, purchaseMode) || other.purchaseMode == purchaseMode)&&(identical(other.deliveryStatus, deliveryStatus) || other.deliveryStatus == deliveryStatus)&&(identical(other.description, description) || other.description == description)&&(identical(other.sendInvoice, sendInvoice) || other.sendInvoice == sendInvoice)&&(identical(other.otherDetails, otherDetails) || other.otherDetails == otherDetails)&&const DeepCollectionEquality().equals(other.newDocuments, _newDocuments)&&const DeepCollectionEquality().equals(other.removedDocumentUrls, _removedDocumentUrls));
}


@override
int get hashCode {
    return Object.hash(runtimeType,schedule,client,staffId,amounts,securityAccountId,const DeepCollectionEquality().hash(_variants),const DeepCollectionEquality().hash(_additionalCharges),purchaseMode,deliveryStatus,description,sendInvoice,otherDetails,const DeepCollectionEquality().hash(_newDocuments),const DeepCollectionEquality().hash(_removedDocumentUrls));
}

@override
String toString() {
    return 'BookingUpdateEntity(schedule: $schedule, client: $client, staffId: $staffId, amounts: $amounts, securityAccountId: $securityAccountId, variants: $variants, additionalCharges: $additionalCharges, purchaseMode: $purchaseMode, deliveryStatus: $deliveryStatus, description: $description, sendInvoice: $sendInvoice, otherDetails: $otherDetails, newDocuments: $newDocuments, removedDocumentUrls: $removedDocumentUrls)';
}


}

/// @nodoc
abstract mixin class _$BookingUpdateEntityCopyWith<$Res> implements $BookingUpdateEntityCopyWith<$Res> {
  factory _$BookingUpdateEntityCopyWith(_BookingUpdateEntity value, $Res Function(_BookingUpdateEntity) _then) = __$BookingUpdateEntityCopyWithImpl;
@override @useResult
$Res call({
 BookingScheduleUpdateEntity? schedule, BookingClientUpdateEntity? client, int? staffId, BookingAmountsUpdateEntity? amounts, int? securityAccountId, List<BookingVariantUpdateEntity>? variants, List<AdditionalChargesEntity>? additionalCharges, PurchaseMode? purchaseMode, DeliveryStatus? deliveryStatus, String? description, bool sendInvoice, BookingOtherDetailsEntity? otherDetails, List<DocumentFileEntity> newDocuments, List<String> removedDocumentUrls
});


@override $BookingScheduleUpdateEntityCopyWith<$Res>? get schedule;@override $BookingClientUpdateEntityCopyWith<$Res>? get client;@override $BookingAmountsUpdateEntityCopyWith<$Res>? get amounts;@override $BookingOtherDetailsEntityCopyWith<$Res>? get otherDetails;

}
/// @nodoc
class __$BookingUpdateEntityCopyWithImpl<$Res>
    implements _$BookingUpdateEntityCopyWith<$Res> {
  __$BookingUpdateEntityCopyWithImpl(this._self, this._then);

  final _BookingUpdateEntity _self;
  final $Res Function(_BookingUpdateEntity) _then;

/// Create a copy of BookingUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schedule = freezed,Object? client = freezed,Object? staffId = freezed,Object? amounts = freezed,Object? securityAccountId = freezed,Object? variants = freezed,Object? additionalCharges = freezed,Object? purchaseMode = freezed,Object? deliveryStatus = freezed,Object? description = freezed,Object? sendInvoice = null,Object? otherDetails = freezed,Object? newDocuments = null,Object? removedDocumentUrls = null,}) {
  return _then(_BookingUpdateEntity(
schedule: freezed == schedule ? _self.schedule : schedule // ignore: cast_nullable_to_non_nullable
as BookingScheduleUpdateEntity?,client: freezed == client ? _self.client : client // ignore: cast_nullable_to_non_nullable
as BookingClientUpdateEntity?,staffId: freezed == staffId ? _self.staffId : staffId // ignore: cast_nullable_to_non_nullable
as int?,amounts: freezed == amounts ? _self.amounts : amounts // ignore: cast_nullable_to_non_nullable
as BookingAmountsUpdateEntity?,securityAccountId: freezed == securityAccountId ? _self.securityAccountId : securityAccountId // ignore: cast_nullable_to_non_nullable
as int?,variants: freezed == variants ? _self._variants : variants // ignore: cast_nullable_to_non_nullable
as List<BookingVariantUpdateEntity>?,additionalCharges: freezed == additionalCharges ? _self._additionalCharges : additionalCharges // ignore: cast_nullable_to_non_nullable
as List<AdditionalChargesEntity>?,purchaseMode: freezed == purchaseMode ? _self.purchaseMode : purchaseMode // ignore: cast_nullable_to_non_nullable
as PurchaseMode?,deliveryStatus: freezed == deliveryStatus ? _self.deliveryStatus : deliveryStatus // ignore: cast_nullable_to_non_nullable
as DeliveryStatus?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,sendInvoice: null == sendInvoice ? _self.sendInvoice : sendInvoice // ignore: cast_nullable_to_non_nullable
as bool,otherDetails: freezed == otherDetails ? _self.otherDetails : otherDetails // ignore: cast_nullable_to_non_nullable
as BookingOtherDetailsEntity?,newDocuments: null == newDocuments ? _self._newDocuments : newDocuments // ignore: cast_nullable_to_non_nullable
as List<DocumentFileEntity>,removedDocumentUrls: null == removedDocumentUrls ? _self._removedDocumentUrls : removedDocumentUrls // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of BookingUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingScheduleUpdateEntityCopyWith<$Res>? get schedule {
    if (_self.schedule == null) {
    return null;
  }

  return $BookingScheduleUpdateEntityCopyWith<$Res>(_self.schedule!, (value) {
    return _then(_self.copyWith(schedule: value));
  });
}/// Create a copy of BookingUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingClientUpdateEntityCopyWith<$Res>? get client {
    if (_self.client == null) {
    return null;
  }

  return $BookingClientUpdateEntityCopyWith<$Res>(_self.client!, (value) {
    return _then(_self.copyWith(client: value));
  });
}/// Create a copy of BookingUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingAmountsUpdateEntityCopyWith<$Res>? get amounts {
    if (_self.amounts == null) {
    return null;
  }

  return $BookingAmountsUpdateEntityCopyWith<$Res>(_self.amounts!, (value) {
    return _then(_self.copyWith(amounts: value));
  });
}/// Create a copy of BookingUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingOtherDetailsEntityCopyWith<$Res>? get otherDetails {
    if (_self.otherDetails == null) {
    return null;
  }

  return $BookingOtherDetailsEntityCopyWith<$Res>(_self.otherDetails!, (value) {
    return _then(_self.copyWith(otherDetails: value));
  });
}
}

/// @nodoc
mixin _$BookingScheduleUpdateEntity {

 DateTime get pickupDate; DateTime get returnDate; ClockTimeEntity? get pickupTime; ClockTimeEntity? get returnTime;/// `false` when only the cooling settings changed: the backend then gets
/// `return_date` (+ times + cooling) but not `pickup_date`.
 bool get includePickupDate; int get coolingPeriodDays; CoolingPeriodMode get coolingPeriodMode;
/// Create a copy of BookingScheduleUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingScheduleUpdateEntityCopyWith<BookingScheduleUpdateEntity> get copyWith => _$BookingScheduleUpdateEntityCopyWithImpl<BookingScheduleUpdateEntity>(this as BookingScheduleUpdateEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BookingScheduleUpdateEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingScheduleUpdateEntity&&(identical(other.pickupDate, _this.pickupDate) || other.pickupDate == _this.pickupDate)&&(identical(other.returnDate, _this.returnDate) || other.returnDate == _this.returnDate)&&(identical(other.pickupTime, _this.pickupTime) || other.pickupTime == _this.pickupTime)&&(identical(other.returnTime, _this.returnTime) || other.returnTime == _this.returnTime)&&(identical(other.includePickupDate, _this.includePickupDate) || other.includePickupDate == _this.includePickupDate)&&(identical(other.coolingPeriodDays, _this.coolingPeriodDays) || other.coolingPeriodDays == _this.coolingPeriodDays)&&(identical(other.coolingPeriodMode, _this.coolingPeriodMode) || other.coolingPeriodMode == _this.coolingPeriodMode));
}


@override
int get hashCode {
  final _this = this as BookingScheduleUpdateEntity;
  return Object.hash(runtimeType,_this.pickupDate,_this.returnDate,_this.pickupTime,_this.returnTime,_this.includePickupDate,_this.coolingPeriodDays,_this.coolingPeriodMode);
}

@override
String toString() {
  final _this = this as BookingScheduleUpdateEntity;
  return 'BookingScheduleUpdateEntity(pickupDate: ${_this.pickupDate}, returnDate: ${_this.returnDate}, pickupTime: ${_this.pickupTime}, returnTime: ${_this.returnTime}, includePickupDate: ${_this.includePickupDate}, coolingPeriodDays: ${_this.coolingPeriodDays}, coolingPeriodMode: ${_this.coolingPeriodMode})';
}


}

/// @nodoc
abstract mixin class $BookingScheduleUpdateEntityCopyWith<$Res>  {
  factory $BookingScheduleUpdateEntityCopyWith(BookingScheduleUpdateEntity value, $Res Function(BookingScheduleUpdateEntity) _then) = _$BookingScheduleUpdateEntityCopyWithImpl;
@useResult
$Res call({
 DateTime pickupDate, DateTime returnDate, ClockTimeEntity? pickupTime, ClockTimeEntity? returnTime, bool includePickupDate, int coolingPeriodDays, CoolingPeriodMode coolingPeriodMode
});


$ClockTimeEntityCopyWith<$Res>? get pickupTime;$ClockTimeEntityCopyWith<$Res>? get returnTime;

}
/// @nodoc
class _$BookingScheduleUpdateEntityCopyWithImpl<$Res>
    implements $BookingScheduleUpdateEntityCopyWith<$Res> {
  _$BookingScheduleUpdateEntityCopyWithImpl(this._self, this._then);

  final BookingScheduleUpdateEntity _self;
  final $Res Function(BookingScheduleUpdateEntity) _then;

/// Create a copy of BookingScheduleUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pickupDate = null,Object? returnDate = null,Object? pickupTime = freezed,Object? returnTime = freezed,Object? includePickupDate = null,Object? coolingPeriodDays = null,Object? coolingPeriodMode = null,}) {
  return _then(BookingScheduleUpdateEntity(
pickupDate: null == pickupDate ? _self.pickupDate : pickupDate // ignore: cast_nullable_to_non_nullable
as DateTime,returnDate: null == returnDate ? _self.returnDate : returnDate // ignore: cast_nullable_to_non_nullable
as DateTime,pickupTime: freezed == pickupTime ? _self.pickupTime : pickupTime // ignore: cast_nullable_to_non_nullable
as ClockTimeEntity?,returnTime: freezed == returnTime ? _self.returnTime : returnTime // ignore: cast_nullable_to_non_nullable
as ClockTimeEntity?,includePickupDate: null == includePickupDate ? _self.includePickupDate : includePickupDate // ignore: cast_nullable_to_non_nullable
as bool,coolingPeriodDays: null == coolingPeriodDays ? _self.coolingPeriodDays : coolingPeriodDays // ignore: cast_nullable_to_non_nullable
as int,coolingPeriodMode: null == coolingPeriodMode ? _self.coolingPeriodMode : coolingPeriodMode // ignore: cast_nullable_to_non_nullable
as CoolingPeriodMode,
  ));
}
/// Create a copy of BookingScheduleUpdateEntity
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
}/// Create a copy of BookingScheduleUpdateEntity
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


/// Adds pattern-matching-related methods to [BookingScheduleUpdateEntity].
extension BookingScheduleUpdateEntityPatterns on BookingScheduleUpdateEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingScheduleUpdateEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingScheduleUpdateEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingScheduleUpdateEntity value)  $default,){
final _that = this;
switch (_that) {
case _BookingScheduleUpdateEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingScheduleUpdateEntity value)?  $default,){
final _that = this;
switch (_that) {
case _BookingScheduleUpdateEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime pickupDate,  DateTime returnDate,  ClockTimeEntity? pickupTime,  ClockTimeEntity? returnTime,  bool includePickupDate,  int coolingPeriodDays,  CoolingPeriodMode coolingPeriodMode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingScheduleUpdateEntity() when $default != null:
return $default(_that.pickupDate,_that.returnDate,_that.pickupTime,_that.returnTime,_that.includePickupDate,_that.coolingPeriodDays,_that.coolingPeriodMode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime pickupDate,  DateTime returnDate,  ClockTimeEntity? pickupTime,  ClockTimeEntity? returnTime,  bool includePickupDate,  int coolingPeriodDays,  CoolingPeriodMode coolingPeriodMode)  $default,) {final _that = this;
switch (_that) {
case _BookingScheduleUpdateEntity():
return $default(_that.pickupDate,_that.returnDate,_that.pickupTime,_that.returnTime,_that.includePickupDate,_that.coolingPeriodDays,_that.coolingPeriodMode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime pickupDate,  DateTime returnDate,  ClockTimeEntity? pickupTime,  ClockTimeEntity? returnTime,  bool includePickupDate,  int coolingPeriodDays,  CoolingPeriodMode coolingPeriodMode)?  $default,) {final _that = this;
switch (_that) {
case _BookingScheduleUpdateEntity() when $default != null:
return $default(_that.pickupDate,_that.returnDate,_that.pickupTime,_that.returnTime,_that.includePickupDate,_that.coolingPeriodDays,_that.coolingPeriodMode);case _:
  return null;

}
}

}

/// @nodoc


class _BookingScheduleUpdateEntity extends BookingScheduleUpdateEntity {
  const _BookingScheduleUpdateEntity({required this.pickupDate, required this.returnDate, this.pickupTime, this.returnTime, this.includePickupDate = true, required this.coolingPeriodDays, required this.coolingPeriodMode}): super._();
  

@override final  DateTime pickupDate;
@override final  DateTime returnDate;
@override final  ClockTimeEntity? pickupTime;
@override final  ClockTimeEntity? returnTime;
/// `false` when only the cooling settings changed: the backend then gets
/// `return_date` (+ times + cooling) but not `pickup_date`.
@override@JsonKey() final  bool includePickupDate;
@override final  int coolingPeriodDays;
@override final  CoolingPeriodMode coolingPeriodMode;

/// Create a copy of BookingScheduleUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingScheduleUpdateEntityCopyWith<_BookingScheduleUpdateEntity> get copyWith => __$BookingScheduleUpdateEntityCopyWithImpl<_BookingScheduleUpdateEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingScheduleUpdateEntity&&(identical(other.pickupDate, pickupDate) || other.pickupDate == pickupDate)&&(identical(other.returnDate, returnDate) || other.returnDate == returnDate)&&(identical(other.pickupTime, pickupTime) || other.pickupTime == pickupTime)&&(identical(other.returnTime, returnTime) || other.returnTime == returnTime)&&(identical(other.includePickupDate, includePickupDate) || other.includePickupDate == includePickupDate)&&(identical(other.coolingPeriodDays, coolingPeriodDays) || other.coolingPeriodDays == coolingPeriodDays)&&(identical(other.coolingPeriodMode, coolingPeriodMode) || other.coolingPeriodMode == coolingPeriodMode));
}


@override
int get hashCode {
    return Object.hash(runtimeType,pickupDate,returnDate,pickupTime,returnTime,includePickupDate,coolingPeriodDays,coolingPeriodMode);
}

@override
String toString() {
    return 'BookingScheduleUpdateEntity(pickupDate: $pickupDate, returnDate: $returnDate, pickupTime: $pickupTime, returnTime: $returnTime, includePickupDate: $includePickupDate, coolingPeriodDays: $coolingPeriodDays, coolingPeriodMode: $coolingPeriodMode)';
}


}

/// @nodoc
abstract mixin class _$BookingScheduleUpdateEntityCopyWith<$Res> implements $BookingScheduleUpdateEntityCopyWith<$Res> {
  factory _$BookingScheduleUpdateEntityCopyWith(_BookingScheduleUpdateEntity value, $Res Function(_BookingScheduleUpdateEntity) _then) = __$BookingScheduleUpdateEntityCopyWithImpl;
@override @useResult
$Res call({
 DateTime pickupDate, DateTime returnDate, ClockTimeEntity? pickupTime, ClockTimeEntity? returnTime, bool includePickupDate, int coolingPeriodDays, CoolingPeriodMode coolingPeriodMode
});


@override $ClockTimeEntityCopyWith<$Res>? get pickupTime;@override $ClockTimeEntityCopyWith<$Res>? get returnTime;

}
/// @nodoc
class __$BookingScheduleUpdateEntityCopyWithImpl<$Res>
    implements _$BookingScheduleUpdateEntityCopyWith<$Res> {
  __$BookingScheduleUpdateEntityCopyWithImpl(this._self, this._then);

  final _BookingScheduleUpdateEntity _self;
  final $Res Function(_BookingScheduleUpdateEntity) _then;

/// Create a copy of BookingScheduleUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pickupDate = null,Object? returnDate = null,Object? pickupTime = freezed,Object? returnTime = freezed,Object? includePickupDate = null,Object? coolingPeriodDays = null,Object? coolingPeriodMode = null,}) {
  return _then(_BookingScheduleUpdateEntity(
pickupDate: null == pickupDate ? _self.pickupDate : pickupDate // ignore: cast_nullable_to_non_nullable
as DateTime,returnDate: null == returnDate ? _self.returnDate : returnDate // ignore: cast_nullable_to_non_nullable
as DateTime,pickupTime: freezed == pickupTime ? _self.pickupTime : pickupTime // ignore: cast_nullable_to_non_nullable
as ClockTimeEntity?,returnTime: freezed == returnTime ? _self.returnTime : returnTime // ignore: cast_nullable_to_non_nullable
as ClockTimeEntity?,includePickupDate: null == includePickupDate ? _self.includePickupDate : includePickupDate // ignore: cast_nullable_to_non_nullable
as bool,coolingPeriodDays: null == coolingPeriodDays ? _self.coolingPeriodDays : coolingPeriodDays // ignore: cast_nullable_to_non_nullable
as int,coolingPeriodMode: null == coolingPeriodMode ? _self.coolingPeriodMode : coolingPeriodMode // ignore: cast_nullable_to_non_nullable
as CoolingPeriodMode,
  ));
}

/// Create a copy of BookingScheduleUpdateEntity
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
}/// Create a copy of BookingScheduleUpdateEntity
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

/// @nodoc
mixin _$BookingClientUpdateEntity {

/// Existing client id, when one was picked from search.
 int? get id; String? get name; String? get phone1E164; String? get phone2E164;/// Sent even when empty (clears the address).
 String get address;
/// Create a copy of BookingClientUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingClientUpdateEntityCopyWith<BookingClientUpdateEntity> get copyWith => _$BookingClientUpdateEntityCopyWithImpl<BookingClientUpdateEntity>(this as BookingClientUpdateEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BookingClientUpdateEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingClientUpdateEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.phone1E164, _this.phone1E164) || other.phone1E164 == _this.phone1E164)&&(identical(other.phone2E164, _this.phone2E164) || other.phone2E164 == _this.phone2E164)&&(identical(other.address, _this.address) || other.address == _this.address));
}


@override
int get hashCode {
  final _this = this as BookingClientUpdateEntity;
  return Object.hash(runtimeType,_this.id,_this.name,_this.phone1E164,_this.phone2E164,_this.address);
}

@override
String toString() {
  final _this = this as BookingClientUpdateEntity;
  return 'BookingClientUpdateEntity(id: ${_this.id}, name: ${_this.name}, phone1E164: ${_this.phone1E164}, phone2E164: ${_this.phone2E164}, address: ${_this.address})';
}


}

/// @nodoc
abstract mixin class $BookingClientUpdateEntityCopyWith<$Res>  {
  factory $BookingClientUpdateEntityCopyWith(BookingClientUpdateEntity value, $Res Function(BookingClientUpdateEntity) _then) = _$BookingClientUpdateEntityCopyWithImpl;
@useResult
$Res call({
 int? id, String? name, String? phone1E164, String? phone2E164, String address
});




}
/// @nodoc
class _$BookingClientUpdateEntityCopyWithImpl<$Res>
    implements $BookingClientUpdateEntityCopyWith<$Res> {
  _$BookingClientUpdateEntityCopyWithImpl(this._self, this._then);

  final BookingClientUpdateEntity _self;
  final $Res Function(BookingClientUpdateEntity) _then;

/// Create a copy of BookingClientUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? phone1E164 = freezed,Object? phone2E164 = freezed,Object? address = null,}) {
  return _then(BookingClientUpdateEntity(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,phone1E164: freezed == phone1E164 ? _self.phone1E164 : phone1E164 // ignore: cast_nullable_to_non_nullable
as String?,phone2E164: freezed == phone2E164 ? _self.phone2E164 : phone2E164 // ignore: cast_nullable_to_non_nullable
as String?,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingClientUpdateEntity].
extension BookingClientUpdateEntityPatterns on BookingClientUpdateEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingClientUpdateEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingClientUpdateEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingClientUpdateEntity value)  $default,){
final _that = this;
switch (_that) {
case _BookingClientUpdateEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingClientUpdateEntity value)?  $default,){
final _that = this;
switch (_that) {
case _BookingClientUpdateEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String? name,  String? phone1E164,  String? phone2E164,  String address)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingClientUpdateEntity() when $default != null:
return $default(_that.id,_that.name,_that.phone1E164,_that.phone2E164,_that.address);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String? name,  String? phone1E164,  String? phone2E164,  String address)  $default,) {final _that = this;
switch (_that) {
case _BookingClientUpdateEntity():
return $default(_that.id,_that.name,_that.phone1E164,_that.phone2E164,_that.address);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String? name,  String? phone1E164,  String? phone2E164,  String address)?  $default,) {final _that = this;
switch (_that) {
case _BookingClientUpdateEntity() when $default != null:
return $default(_that.id,_that.name,_that.phone1E164,_that.phone2E164,_that.address);case _:
  return null;

}
}

}

/// @nodoc


class _BookingClientUpdateEntity implements BookingClientUpdateEntity {
  const _BookingClientUpdateEntity({this.id, this.name, this.phone1E164, this.phone2E164, this.address = ''});
  

/// Existing client id, when one was picked from search.
@override final  int? id;
@override final  String? name;
@override final  String? phone1E164;
@override final  String? phone2E164;
/// Sent even when empty (clears the address).
@override@JsonKey() final  String address;

/// Create a copy of BookingClientUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingClientUpdateEntityCopyWith<_BookingClientUpdateEntity> get copyWith => __$BookingClientUpdateEntityCopyWithImpl<_BookingClientUpdateEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingClientUpdateEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.phone1E164, phone1E164) || other.phone1E164 == phone1E164)&&(identical(other.phone2E164, phone2E164) || other.phone2E164 == phone2E164)&&(identical(other.address, address) || other.address == address));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,phone1E164,phone2E164,address);
}

@override
String toString() {
    return 'BookingClientUpdateEntity(id: $id, name: $name, phone1E164: $phone1E164, phone2E164: $phone2E164, address: $address)';
}


}

/// @nodoc
abstract mixin class _$BookingClientUpdateEntityCopyWith<$Res> implements $BookingClientUpdateEntityCopyWith<$Res> {
  factory _$BookingClientUpdateEntityCopyWith(_BookingClientUpdateEntity value, $Res Function(_BookingClientUpdateEntity) _then) = __$BookingClientUpdateEntityCopyWithImpl;
@override @useResult
$Res call({
 int? id, String? name, String? phone1E164, String? phone2E164, String address
});




}
/// @nodoc
class __$BookingClientUpdateEntityCopyWithImpl<$Res>
    implements _$BookingClientUpdateEntityCopyWith<$Res> {
  __$BookingClientUpdateEntityCopyWithImpl(this._self, this._then);

  final _BookingClientUpdateEntity _self;
  final $Res Function(_BookingClientUpdateEntity) _then;

/// Create a copy of BookingClientUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? phone1E164 = freezed,Object? phone2E164 = freezed,Object? address = null,}) {
  return _then(_BookingClientUpdateEntity(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,phone1E164: freezed == phone1E164 ? _self.phone1E164 : phone1E164 // ignore: cast_nullable_to_non_nullable
as String?,phone2E164: freezed == phone2E164 ? _self.phone2E164 : phone2E164 // ignore: cast_nullable_to_non_nullable
as String?,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$BookingAmountsUpdateEntity {

 int? get securityAmount; bool? get isSecurityPaid; DateTime? get securityPaidDate;/// Absolute amount — a percentage discount is resolved by the form.
 int get discountAmount;
/// Create a copy of BookingAmountsUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingAmountsUpdateEntityCopyWith<BookingAmountsUpdateEntity> get copyWith => _$BookingAmountsUpdateEntityCopyWithImpl<BookingAmountsUpdateEntity>(this as BookingAmountsUpdateEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BookingAmountsUpdateEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingAmountsUpdateEntity&&(identical(other.securityAmount, _this.securityAmount) || other.securityAmount == _this.securityAmount)&&(identical(other.isSecurityPaid, _this.isSecurityPaid) || other.isSecurityPaid == _this.isSecurityPaid)&&(identical(other.securityPaidDate, _this.securityPaidDate) || other.securityPaidDate == _this.securityPaidDate)&&(identical(other.discountAmount, _this.discountAmount) || other.discountAmount == _this.discountAmount));
}


@override
int get hashCode {
  final _this = this as BookingAmountsUpdateEntity;
  return Object.hash(runtimeType,_this.securityAmount,_this.isSecurityPaid,_this.securityPaidDate,_this.discountAmount);
}

@override
String toString() {
  final _this = this as BookingAmountsUpdateEntity;
  return 'BookingAmountsUpdateEntity(securityAmount: ${_this.securityAmount}, isSecurityPaid: ${_this.isSecurityPaid}, securityPaidDate: ${_this.securityPaidDate}, discountAmount: ${_this.discountAmount})';
}


}

/// @nodoc
abstract mixin class $BookingAmountsUpdateEntityCopyWith<$Res>  {
  factory $BookingAmountsUpdateEntityCopyWith(BookingAmountsUpdateEntity value, $Res Function(BookingAmountsUpdateEntity) _then) = _$BookingAmountsUpdateEntityCopyWithImpl;
@useResult
$Res call({
 int? securityAmount, bool? isSecurityPaid, DateTime? securityPaidDate, int discountAmount
});




}
/// @nodoc
class _$BookingAmountsUpdateEntityCopyWithImpl<$Res>
    implements $BookingAmountsUpdateEntityCopyWith<$Res> {
  _$BookingAmountsUpdateEntityCopyWithImpl(this._self, this._then);

  final BookingAmountsUpdateEntity _self;
  final $Res Function(BookingAmountsUpdateEntity) _then;

/// Create a copy of BookingAmountsUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? securityAmount = freezed,Object? isSecurityPaid = freezed,Object? securityPaidDate = freezed,Object? discountAmount = null,}) {
  return _then(BookingAmountsUpdateEntity(
securityAmount: freezed == securityAmount ? _self.securityAmount : securityAmount // ignore: cast_nullable_to_non_nullable
as int?,isSecurityPaid: freezed == isSecurityPaid ? _self.isSecurityPaid : isSecurityPaid // ignore: cast_nullable_to_non_nullable
as bool?,securityPaidDate: freezed == securityPaidDate ? _self.securityPaidDate : securityPaidDate // ignore: cast_nullable_to_non_nullable
as DateTime?,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingAmountsUpdateEntity].
extension BookingAmountsUpdateEntityPatterns on BookingAmountsUpdateEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingAmountsUpdateEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingAmountsUpdateEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingAmountsUpdateEntity value)  $default,){
final _that = this;
switch (_that) {
case _BookingAmountsUpdateEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingAmountsUpdateEntity value)?  $default,){
final _that = this;
switch (_that) {
case _BookingAmountsUpdateEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? securityAmount,  bool? isSecurityPaid,  DateTime? securityPaidDate,  int discountAmount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingAmountsUpdateEntity() when $default != null:
return $default(_that.securityAmount,_that.isSecurityPaid,_that.securityPaidDate,_that.discountAmount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? securityAmount,  bool? isSecurityPaid,  DateTime? securityPaidDate,  int discountAmount)  $default,) {final _that = this;
switch (_that) {
case _BookingAmountsUpdateEntity():
return $default(_that.securityAmount,_that.isSecurityPaid,_that.securityPaidDate,_that.discountAmount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? securityAmount,  bool? isSecurityPaid,  DateTime? securityPaidDate,  int discountAmount)?  $default,) {final _that = this;
switch (_that) {
case _BookingAmountsUpdateEntity() when $default != null:
return $default(_that.securityAmount,_that.isSecurityPaid,_that.securityPaidDate,_that.discountAmount);case _:
  return null;

}
}

}

/// @nodoc


class _BookingAmountsUpdateEntity implements BookingAmountsUpdateEntity {
  const _BookingAmountsUpdateEntity({this.securityAmount, this.isSecurityPaid, this.securityPaidDate, required this.discountAmount});
  

@override final  int? securityAmount;
@override final  bool? isSecurityPaid;
@override final  DateTime? securityPaidDate;
/// Absolute amount — a percentage discount is resolved by the form.
@override final  int discountAmount;

/// Create a copy of BookingAmountsUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingAmountsUpdateEntityCopyWith<_BookingAmountsUpdateEntity> get copyWith => __$BookingAmountsUpdateEntityCopyWithImpl<_BookingAmountsUpdateEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingAmountsUpdateEntity&&(identical(other.securityAmount, securityAmount) || other.securityAmount == securityAmount)&&(identical(other.isSecurityPaid, isSecurityPaid) || other.isSecurityPaid == isSecurityPaid)&&(identical(other.securityPaidDate, securityPaidDate) || other.securityPaidDate == securityPaidDate)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,securityAmount,isSecurityPaid,securityPaidDate,discountAmount);
}

@override
String toString() {
    return 'BookingAmountsUpdateEntity(securityAmount: $securityAmount, isSecurityPaid: $isSecurityPaid, securityPaidDate: $securityPaidDate, discountAmount: $discountAmount)';
}


}

/// @nodoc
abstract mixin class _$BookingAmountsUpdateEntityCopyWith<$Res> implements $BookingAmountsUpdateEntityCopyWith<$Res> {
  factory _$BookingAmountsUpdateEntityCopyWith(_BookingAmountsUpdateEntity value, $Res Function(_BookingAmountsUpdateEntity) _then) = __$BookingAmountsUpdateEntityCopyWithImpl;
@override @useResult
$Res call({
 int? securityAmount, bool? isSecurityPaid, DateTime? securityPaidDate, int discountAmount
});




}
/// @nodoc
class __$BookingAmountsUpdateEntityCopyWithImpl<$Res>
    implements _$BookingAmountsUpdateEntityCopyWith<$Res> {
  __$BookingAmountsUpdateEntityCopyWithImpl(this._self, this._then);

  final _BookingAmountsUpdateEntity _self;
  final $Res Function(_BookingAmountsUpdateEntity) _then;

/// Create a copy of BookingAmountsUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? securityAmount = freezed,Object? isSecurityPaid = freezed,Object? securityPaidDate = freezed,Object? discountAmount = null,}) {
  return _then(_BookingAmountsUpdateEntity(
securityAmount: freezed == securityAmount ? _self.securityAmount : securityAmount // ignore: cast_nullable_to_non_nullable
as int?,isSecurityPaid: freezed == isSecurityPaid ? _self.isSecurityPaid : isSecurityPaid // ignore: cast_nullable_to_non_nullable
as bool?,securityPaidDate: freezed == securityPaidDate ? _self.securityPaidDate : securityPaidDate // ignore: cast_nullable_to_non_nullable
as DateTime?,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$BookingVariantUpdateEntity {

 int get variantId; int get quantity;/// Line total (unit price × quantity × day multiplier).
 int get lineAmount; List<PersonMeasurementsEntity> get peopleMeasurements; String? get runningKilometers;
/// Create a copy of BookingVariantUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingVariantUpdateEntityCopyWith<BookingVariantUpdateEntity> get copyWith => _$BookingVariantUpdateEntityCopyWithImpl<BookingVariantUpdateEntity>(this as BookingVariantUpdateEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BookingVariantUpdateEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingVariantUpdateEntity&&(identical(other.variantId, _this.variantId) || other.variantId == _this.variantId)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.lineAmount, _this.lineAmount) || other.lineAmount == _this.lineAmount)&&const DeepCollectionEquality().equals(other.peopleMeasurements, _this.peopleMeasurements)&&(identical(other.runningKilometers, _this.runningKilometers) || other.runningKilometers == _this.runningKilometers));
}


@override
int get hashCode {
  final _this = this as BookingVariantUpdateEntity;
  return Object.hash(runtimeType,_this.variantId,_this.quantity,_this.lineAmount,const DeepCollectionEquality().hash(_this.peopleMeasurements),_this.runningKilometers);
}

@override
String toString() {
  final _this = this as BookingVariantUpdateEntity;
  return 'BookingVariantUpdateEntity(variantId: ${_this.variantId}, quantity: ${_this.quantity}, lineAmount: ${_this.lineAmount}, peopleMeasurements: ${_this.peopleMeasurements}, runningKilometers: ${_this.runningKilometers})';
}


}

/// @nodoc
abstract mixin class $BookingVariantUpdateEntityCopyWith<$Res>  {
  factory $BookingVariantUpdateEntityCopyWith(BookingVariantUpdateEntity value, $Res Function(BookingVariantUpdateEntity) _then) = _$BookingVariantUpdateEntityCopyWithImpl;
@useResult
$Res call({
 int variantId, int quantity, int lineAmount, List<PersonMeasurementsEntity> peopleMeasurements, String? runningKilometers
});




}
/// @nodoc
class _$BookingVariantUpdateEntityCopyWithImpl<$Res>
    implements $BookingVariantUpdateEntityCopyWith<$Res> {
  _$BookingVariantUpdateEntityCopyWithImpl(this._self, this._then);

  final BookingVariantUpdateEntity _self;
  final $Res Function(BookingVariantUpdateEntity) _then;

/// Create a copy of BookingVariantUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? variantId = null,Object? quantity = null,Object? lineAmount = null,Object? peopleMeasurements = null,Object? runningKilometers = freezed,}) {
  return _then(BookingVariantUpdateEntity(
variantId: null == variantId ? _self.variantId : variantId // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,lineAmount: null == lineAmount ? _self.lineAmount : lineAmount // ignore: cast_nullable_to_non_nullable
as int,peopleMeasurements: null == peopleMeasurements ? _self.peopleMeasurements : peopleMeasurements // ignore: cast_nullable_to_non_nullable
as List<PersonMeasurementsEntity>,runningKilometers: freezed == runningKilometers ? _self.runningKilometers : runningKilometers // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingVariantUpdateEntity].
extension BookingVariantUpdateEntityPatterns on BookingVariantUpdateEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingVariantUpdateEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingVariantUpdateEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingVariantUpdateEntity value)  $default,){
final _that = this;
switch (_that) {
case _BookingVariantUpdateEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingVariantUpdateEntity value)?  $default,){
final _that = this;
switch (_that) {
case _BookingVariantUpdateEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int variantId,  int quantity,  int lineAmount,  List<PersonMeasurementsEntity> peopleMeasurements,  String? runningKilometers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingVariantUpdateEntity() when $default != null:
return $default(_that.variantId,_that.quantity,_that.lineAmount,_that.peopleMeasurements,_that.runningKilometers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int variantId,  int quantity,  int lineAmount,  List<PersonMeasurementsEntity> peopleMeasurements,  String? runningKilometers)  $default,) {final _that = this;
switch (_that) {
case _BookingVariantUpdateEntity():
return $default(_that.variantId,_that.quantity,_that.lineAmount,_that.peopleMeasurements,_that.runningKilometers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int variantId,  int quantity,  int lineAmount,  List<PersonMeasurementsEntity> peopleMeasurements,  String? runningKilometers)?  $default,) {final _that = this;
switch (_that) {
case _BookingVariantUpdateEntity() when $default != null:
return $default(_that.variantId,_that.quantity,_that.lineAmount,_that.peopleMeasurements,_that.runningKilometers);case _:
  return null;

}
}

}

/// @nodoc


class _BookingVariantUpdateEntity implements BookingVariantUpdateEntity {
  const _BookingVariantUpdateEntity({required this.variantId, required this.quantity, required this.lineAmount,  List<PersonMeasurementsEntity> peopleMeasurements = const [], this.runningKilometers}): _peopleMeasurements = peopleMeasurements;
  

@override final  int variantId;
@override final  int quantity;
/// Line total (unit price × quantity × day multiplier).
@override final  int lineAmount;
 final  List<PersonMeasurementsEntity> _peopleMeasurements;
@override@JsonKey() List<PersonMeasurementsEntity> get peopleMeasurements {
  if (_peopleMeasurements is EqualUnmodifiableListView) return _peopleMeasurements;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_peopleMeasurements);
}

@override final  String? runningKilometers;

/// Create a copy of BookingVariantUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingVariantUpdateEntityCopyWith<_BookingVariantUpdateEntity> get copyWith => __$BookingVariantUpdateEntityCopyWithImpl<_BookingVariantUpdateEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingVariantUpdateEntity&&(identical(other.variantId, variantId) || other.variantId == variantId)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.lineAmount, lineAmount) || other.lineAmount == lineAmount)&&const DeepCollectionEquality().equals(other.peopleMeasurements, _peopleMeasurements)&&(identical(other.runningKilometers, runningKilometers) || other.runningKilometers == runningKilometers));
}


@override
int get hashCode {
    return Object.hash(runtimeType,variantId,quantity,lineAmount,const DeepCollectionEquality().hash(_peopleMeasurements),runningKilometers);
}

@override
String toString() {
    return 'BookingVariantUpdateEntity(variantId: $variantId, quantity: $quantity, lineAmount: $lineAmount, peopleMeasurements: $peopleMeasurements, runningKilometers: $runningKilometers)';
}


}

/// @nodoc
abstract mixin class _$BookingVariantUpdateEntityCopyWith<$Res> implements $BookingVariantUpdateEntityCopyWith<$Res> {
  factory _$BookingVariantUpdateEntityCopyWith(_BookingVariantUpdateEntity value, $Res Function(_BookingVariantUpdateEntity) _then) = __$BookingVariantUpdateEntityCopyWithImpl;
@override @useResult
$Res call({
 int variantId, int quantity, int lineAmount, List<PersonMeasurementsEntity> peopleMeasurements, String? runningKilometers
});




}
/// @nodoc
class __$BookingVariantUpdateEntityCopyWithImpl<$Res>
    implements _$BookingVariantUpdateEntityCopyWith<$Res> {
  __$BookingVariantUpdateEntityCopyWithImpl(this._self, this._then);

  final _BookingVariantUpdateEntity _self;
  final $Res Function(_BookingVariantUpdateEntity) _then;

/// Create a copy of BookingVariantUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? variantId = null,Object? quantity = null,Object? lineAmount = null,Object? peopleMeasurements = null,Object? runningKilometers = freezed,}) {
  return _then(_BookingVariantUpdateEntity(
variantId: null == variantId ? _self.variantId : variantId // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,lineAmount: null == lineAmount ? _self.lineAmount : lineAmount // ignore: cast_nullable_to_non_nullable
as int,peopleMeasurements: null == peopleMeasurements ? _self._peopleMeasurements : peopleMeasurements // ignore: cast_nullable_to_non_nullable
as List<PersonMeasurementsEntity>,runningKilometers: freezed == runningKilometers ? _self.runningKilometers : runningKilometers // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
