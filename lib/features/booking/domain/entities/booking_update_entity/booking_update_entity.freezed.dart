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

/// Dates, times and cooling period — always sent together.
 BookingScheduleEntity? get schedule;/// `false` when only the cooling settings changed: the backend then gets
/// `return_date` (+ times + cooling) but not `pickup_date`.
 bool get includePickupDate;/// Sent as one object whenever any part of the client changed.
 ClientRequestEntity? get client;/// `client_address`; sent even when empty (clears it).
 String? get clientAddress; int? get staffId; BookingAmountsUpdateEntity? get amounts; int? get securityAccountId; List<BookingVariantEntity>? get variants; List<AdditionalChargeRequestEntity>? get additionalCharges; PurchaseMode? get purchaseMode; DeliveryStatus? get deliveryStatus; String? get description; bool get sendInvoice;/// Only the changed `details` keys (locations, total product count…);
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingUpdateEntity&&(identical(other.schedule, _this.schedule) || other.schedule == _this.schedule)&&(identical(other.includePickupDate, _this.includePickupDate) || other.includePickupDate == _this.includePickupDate)&&(identical(other.client, _this.client) || other.client == _this.client)&&(identical(other.clientAddress, _this.clientAddress) || other.clientAddress == _this.clientAddress)&&(identical(other.staffId, _this.staffId) || other.staffId == _this.staffId)&&(identical(other.amounts, _this.amounts) || other.amounts == _this.amounts)&&(identical(other.securityAccountId, _this.securityAccountId) || other.securityAccountId == _this.securityAccountId)&&const DeepCollectionEquality().equals(other.variants, _this.variants)&&const DeepCollectionEquality().equals(other.additionalCharges, _this.additionalCharges)&&(identical(other.purchaseMode, _this.purchaseMode) || other.purchaseMode == _this.purchaseMode)&&(identical(other.deliveryStatus, _this.deliveryStatus) || other.deliveryStatus == _this.deliveryStatus)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.sendInvoice, _this.sendInvoice) || other.sendInvoice == _this.sendInvoice)&&(identical(other.otherDetails, _this.otherDetails) || other.otherDetails == _this.otherDetails)&&const DeepCollectionEquality().equals(other.newDocuments, _this.newDocuments)&&const DeepCollectionEquality().equals(other.removedDocumentUrls, _this.removedDocumentUrls));
}


@override
int get hashCode {
  final _this = this as BookingUpdateEntity;
  return Object.hash(runtimeType,_this.schedule,_this.includePickupDate,_this.client,_this.clientAddress,_this.staffId,_this.amounts,_this.securityAccountId,const DeepCollectionEquality().hash(_this.variants),const DeepCollectionEquality().hash(_this.additionalCharges),_this.purchaseMode,_this.deliveryStatus,_this.description,_this.sendInvoice,_this.otherDetails,const DeepCollectionEquality().hash(_this.newDocuments),const DeepCollectionEquality().hash(_this.removedDocumentUrls));
}

@override
String toString() {
  final _this = this as BookingUpdateEntity;
  return 'BookingUpdateEntity(schedule: ${_this.schedule}, includePickupDate: ${_this.includePickupDate}, client: ${_this.client}, clientAddress: ${_this.clientAddress}, staffId: ${_this.staffId}, amounts: ${_this.amounts}, securityAccountId: ${_this.securityAccountId}, variants: ${_this.variants}, additionalCharges: ${_this.additionalCharges}, purchaseMode: ${_this.purchaseMode}, deliveryStatus: ${_this.deliveryStatus}, description: ${_this.description}, sendInvoice: ${_this.sendInvoice}, otherDetails: ${_this.otherDetails}, newDocuments: ${_this.newDocuments}, removedDocumentUrls: ${_this.removedDocumentUrls})';
}


}

/// @nodoc
abstract mixin class $BookingUpdateEntityCopyWith<$Res>  {
  factory $BookingUpdateEntityCopyWith(BookingUpdateEntity value, $Res Function(BookingUpdateEntity) _then) = _$BookingUpdateEntityCopyWithImpl;
@useResult
$Res call({
 BookingScheduleEntity? schedule, bool includePickupDate, ClientRequestEntity? client, String? clientAddress, int? staffId, BookingAmountsUpdateEntity? amounts, int? securityAccountId, List<BookingVariantEntity>? variants, List<AdditionalChargeRequestEntity>? additionalCharges, PurchaseMode? purchaseMode, DeliveryStatus? deliveryStatus, String? description, bool sendInvoice, BookingOtherDetailsEntity? otherDetails, List<DocumentFileEntity> newDocuments, List<String> removedDocumentUrls
});


$BookingScheduleEntityCopyWith<$Res>? get schedule;$ClientRequestEntityCopyWith<$Res>? get client;$BookingAmountsUpdateEntityCopyWith<$Res>? get amounts;$BookingOtherDetailsEntityCopyWith<$Res>? get otherDetails;

}
/// @nodoc
class _$BookingUpdateEntityCopyWithImpl<$Res>
    implements $BookingUpdateEntityCopyWith<$Res> {
  _$BookingUpdateEntityCopyWithImpl(this._self, this._then);

  final BookingUpdateEntity _self;
  final $Res Function(BookingUpdateEntity) _then;

/// Create a copy of BookingUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schedule = freezed,Object? includePickupDate = null,Object? client = freezed,Object? clientAddress = freezed,Object? staffId = freezed,Object? amounts = freezed,Object? securityAccountId = freezed,Object? variants = freezed,Object? additionalCharges = freezed,Object? purchaseMode = freezed,Object? deliveryStatus = freezed,Object? description = freezed,Object? sendInvoice = null,Object? otherDetails = freezed,Object? newDocuments = null,Object? removedDocumentUrls = null,}) {
  return _then(BookingUpdateEntity(
schedule: freezed == schedule ? _self.schedule : schedule // ignore: cast_nullable_to_non_nullable
as BookingScheduleEntity?,includePickupDate: null == includePickupDate ? _self.includePickupDate : includePickupDate // ignore: cast_nullable_to_non_nullable
as bool,client: freezed == client ? _self.client : client // ignore: cast_nullable_to_non_nullable
as ClientRequestEntity?,clientAddress: freezed == clientAddress ? _self.clientAddress : clientAddress // ignore: cast_nullable_to_non_nullable
as String?,staffId: freezed == staffId ? _self.staffId : staffId // ignore: cast_nullable_to_non_nullable
as int?,amounts: freezed == amounts ? _self.amounts : amounts // ignore: cast_nullable_to_non_nullable
as BookingAmountsUpdateEntity?,securityAccountId: freezed == securityAccountId ? _self.securityAccountId : securityAccountId // ignore: cast_nullable_to_non_nullable
as int?,variants: freezed == variants ? _self.variants : variants // ignore: cast_nullable_to_non_nullable
as List<BookingVariantEntity>?,additionalCharges: freezed == additionalCharges ? _self.additionalCharges : additionalCharges // ignore: cast_nullable_to_non_nullable
as List<AdditionalChargeRequestEntity>?,purchaseMode: freezed == purchaseMode ? _self.purchaseMode : purchaseMode // ignore: cast_nullable_to_non_nullable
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
$BookingScheduleEntityCopyWith<$Res>? get schedule {
    if (_self.schedule == null) {
    return null;
  }

  return $BookingScheduleEntityCopyWith<$Res>(_self.schedule!, (value) {
    return _then(_self.copyWith(schedule: value));
  });
}/// Create a copy of BookingUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClientRequestEntityCopyWith<$Res>? get client {
    if (_self.client == null) {
    return null;
  }

  return $ClientRequestEntityCopyWith<$Res>(_self.client!, (value) {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BookingScheduleEntity? schedule,  bool includePickupDate,  ClientRequestEntity? client,  String? clientAddress,  int? staffId,  BookingAmountsUpdateEntity? amounts,  int? securityAccountId,  List<BookingVariantEntity>? variants,  List<AdditionalChargeRequestEntity>? additionalCharges,  PurchaseMode? purchaseMode,  DeliveryStatus? deliveryStatus,  String? description,  bool sendInvoice,  BookingOtherDetailsEntity? otherDetails,  List<DocumentFileEntity> newDocuments,  List<String> removedDocumentUrls)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingUpdateEntity() when $default != null:
return $default(_that.schedule,_that.includePickupDate,_that.client,_that.clientAddress,_that.staffId,_that.amounts,_that.securityAccountId,_that.variants,_that.additionalCharges,_that.purchaseMode,_that.deliveryStatus,_that.description,_that.sendInvoice,_that.otherDetails,_that.newDocuments,_that.removedDocumentUrls);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BookingScheduleEntity? schedule,  bool includePickupDate,  ClientRequestEntity? client,  String? clientAddress,  int? staffId,  BookingAmountsUpdateEntity? amounts,  int? securityAccountId,  List<BookingVariantEntity>? variants,  List<AdditionalChargeRequestEntity>? additionalCharges,  PurchaseMode? purchaseMode,  DeliveryStatus? deliveryStatus,  String? description,  bool sendInvoice,  BookingOtherDetailsEntity? otherDetails,  List<DocumentFileEntity> newDocuments,  List<String> removedDocumentUrls)  $default,) {final _that = this;
switch (_that) {
case _BookingUpdateEntity():
return $default(_that.schedule,_that.includePickupDate,_that.client,_that.clientAddress,_that.staffId,_that.amounts,_that.securityAccountId,_that.variants,_that.additionalCharges,_that.purchaseMode,_that.deliveryStatus,_that.description,_that.sendInvoice,_that.otherDetails,_that.newDocuments,_that.removedDocumentUrls);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BookingScheduleEntity? schedule,  bool includePickupDate,  ClientRequestEntity? client,  String? clientAddress,  int? staffId,  BookingAmountsUpdateEntity? amounts,  int? securityAccountId,  List<BookingVariantEntity>? variants,  List<AdditionalChargeRequestEntity>? additionalCharges,  PurchaseMode? purchaseMode,  DeliveryStatus? deliveryStatus,  String? description,  bool sendInvoice,  BookingOtherDetailsEntity? otherDetails,  List<DocumentFileEntity> newDocuments,  List<String> removedDocumentUrls)?  $default,) {final _that = this;
switch (_that) {
case _BookingUpdateEntity() when $default != null:
return $default(_that.schedule,_that.includePickupDate,_that.client,_that.clientAddress,_that.staffId,_that.amounts,_that.securityAccountId,_that.variants,_that.additionalCharges,_that.purchaseMode,_that.deliveryStatus,_that.description,_that.sendInvoice,_that.otherDetails,_that.newDocuments,_that.removedDocumentUrls);case _:
  return null;

}
}

}

/// @nodoc


class _BookingUpdateEntity implements BookingUpdateEntity {
  const _BookingUpdateEntity({this.schedule, this.includePickupDate = true, this.client, this.clientAddress, this.staffId, this.amounts, this.securityAccountId,  List<BookingVariantEntity>? variants,  List<AdditionalChargeRequestEntity>? additionalCharges, this.purchaseMode, this.deliveryStatus, this.description, this.sendInvoice = false, this.otherDetails,  List<DocumentFileEntity> newDocuments = const [],  List<String> removedDocumentUrls = const []}): _variants = variants,_additionalCharges = additionalCharges,_newDocuments = newDocuments,_removedDocumentUrls = removedDocumentUrls;
  

/// Dates, times and cooling period — always sent together.
@override final  BookingScheduleEntity? schedule;
/// `false` when only the cooling settings changed: the backend then gets
/// `return_date` (+ times + cooling) but not `pickup_date`.
@override@JsonKey() final  bool includePickupDate;
/// Sent as one object whenever any part of the client changed.
@override final  ClientRequestEntity? client;
/// `client_address`; sent even when empty (clears it).
@override final  String? clientAddress;
@override final  int? staffId;
@override final  BookingAmountsUpdateEntity? amounts;
@override final  int? securityAccountId;
 final  List<BookingVariantEntity>? _variants;
@override List<BookingVariantEntity>? get variants {
  final value = _variants;
  if (value == null) return null;
  if (_variants is EqualUnmodifiableListView) return _variants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<AdditionalChargeRequestEntity>? _additionalCharges;
@override List<AdditionalChargeRequestEntity>? get additionalCharges {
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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingUpdateEntity&&(identical(other.schedule, schedule) || other.schedule == schedule)&&(identical(other.includePickupDate, includePickupDate) || other.includePickupDate == includePickupDate)&&(identical(other.client, client) || other.client == client)&&(identical(other.clientAddress, clientAddress) || other.clientAddress == clientAddress)&&(identical(other.staffId, staffId) || other.staffId == staffId)&&(identical(other.amounts, amounts) || other.amounts == amounts)&&(identical(other.securityAccountId, securityAccountId) || other.securityAccountId == securityAccountId)&&const DeepCollectionEquality().equals(other.variants, _variants)&&const DeepCollectionEquality().equals(other.additionalCharges, _additionalCharges)&&(identical(other.purchaseMode, purchaseMode) || other.purchaseMode == purchaseMode)&&(identical(other.deliveryStatus, deliveryStatus) || other.deliveryStatus == deliveryStatus)&&(identical(other.description, description) || other.description == description)&&(identical(other.sendInvoice, sendInvoice) || other.sendInvoice == sendInvoice)&&(identical(other.otherDetails, otherDetails) || other.otherDetails == otherDetails)&&const DeepCollectionEquality().equals(other.newDocuments, _newDocuments)&&const DeepCollectionEquality().equals(other.removedDocumentUrls, _removedDocumentUrls));
}


@override
int get hashCode {
    return Object.hash(runtimeType,schedule,includePickupDate,client,clientAddress,staffId,amounts,securityAccountId,const DeepCollectionEquality().hash(_variants),const DeepCollectionEquality().hash(_additionalCharges),purchaseMode,deliveryStatus,description,sendInvoice,otherDetails,const DeepCollectionEquality().hash(_newDocuments),const DeepCollectionEquality().hash(_removedDocumentUrls));
}

@override
String toString() {
    return 'BookingUpdateEntity(schedule: $schedule, includePickupDate: $includePickupDate, client: $client, clientAddress: $clientAddress, staffId: $staffId, amounts: $amounts, securityAccountId: $securityAccountId, variants: $variants, additionalCharges: $additionalCharges, purchaseMode: $purchaseMode, deliveryStatus: $deliveryStatus, description: $description, sendInvoice: $sendInvoice, otherDetails: $otherDetails, newDocuments: $newDocuments, removedDocumentUrls: $removedDocumentUrls)';
}


}

/// @nodoc
abstract mixin class _$BookingUpdateEntityCopyWith<$Res> implements $BookingUpdateEntityCopyWith<$Res> {
  factory _$BookingUpdateEntityCopyWith(_BookingUpdateEntity value, $Res Function(_BookingUpdateEntity) _then) = __$BookingUpdateEntityCopyWithImpl;
@override @useResult
$Res call({
 BookingScheduleEntity? schedule, bool includePickupDate, ClientRequestEntity? client, String? clientAddress, int? staffId, BookingAmountsUpdateEntity? amounts, int? securityAccountId, List<BookingVariantEntity>? variants, List<AdditionalChargeRequestEntity>? additionalCharges, PurchaseMode? purchaseMode, DeliveryStatus? deliveryStatus, String? description, bool sendInvoice, BookingOtherDetailsEntity? otherDetails, List<DocumentFileEntity> newDocuments, List<String> removedDocumentUrls
});


@override $BookingScheduleEntityCopyWith<$Res>? get schedule;@override $ClientRequestEntityCopyWith<$Res>? get client;@override $BookingAmountsUpdateEntityCopyWith<$Res>? get amounts;@override $BookingOtherDetailsEntityCopyWith<$Res>? get otherDetails;

}
/// @nodoc
class __$BookingUpdateEntityCopyWithImpl<$Res>
    implements _$BookingUpdateEntityCopyWith<$Res> {
  __$BookingUpdateEntityCopyWithImpl(this._self, this._then);

  final _BookingUpdateEntity _self;
  final $Res Function(_BookingUpdateEntity) _then;

/// Create a copy of BookingUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schedule = freezed,Object? includePickupDate = null,Object? client = freezed,Object? clientAddress = freezed,Object? staffId = freezed,Object? amounts = freezed,Object? securityAccountId = freezed,Object? variants = freezed,Object? additionalCharges = freezed,Object? purchaseMode = freezed,Object? deliveryStatus = freezed,Object? description = freezed,Object? sendInvoice = null,Object? otherDetails = freezed,Object? newDocuments = null,Object? removedDocumentUrls = null,}) {
  return _then(_BookingUpdateEntity(
schedule: freezed == schedule ? _self.schedule : schedule // ignore: cast_nullable_to_non_nullable
as BookingScheduleEntity?,includePickupDate: null == includePickupDate ? _self.includePickupDate : includePickupDate // ignore: cast_nullable_to_non_nullable
as bool,client: freezed == client ? _self.client : client // ignore: cast_nullable_to_non_nullable
as ClientRequestEntity?,clientAddress: freezed == clientAddress ? _self.clientAddress : clientAddress // ignore: cast_nullable_to_non_nullable
as String?,staffId: freezed == staffId ? _self.staffId : staffId // ignore: cast_nullable_to_non_nullable
as int?,amounts: freezed == amounts ? _self.amounts : amounts // ignore: cast_nullable_to_non_nullable
as BookingAmountsUpdateEntity?,securityAccountId: freezed == securityAccountId ? _self.securityAccountId : securityAccountId // ignore: cast_nullable_to_non_nullable
as int?,variants: freezed == variants ? _self._variants : variants // ignore: cast_nullable_to_non_nullable
as List<BookingVariantEntity>?,additionalCharges: freezed == additionalCharges ? _self._additionalCharges : additionalCharges // ignore: cast_nullable_to_non_nullable
as List<AdditionalChargeRequestEntity>?,purchaseMode: freezed == purchaseMode ? _self.purchaseMode : purchaseMode // ignore: cast_nullable_to_non_nullable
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
$BookingScheduleEntityCopyWith<$Res>? get schedule {
    if (_self.schedule == null) {
    return null;
  }

  return $BookingScheduleEntityCopyWith<$Res>(_self.schedule!, (value) {
    return _then(_self.copyWith(schedule: value));
  });
}/// Create a copy of BookingUpdateEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClientRequestEntityCopyWith<$Res>? get client {
    if (_self.client == null) {
    return null;
  }

  return $ClientRequestEntityCopyWith<$Res>(_self.client!, (value) {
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

// dart format on
