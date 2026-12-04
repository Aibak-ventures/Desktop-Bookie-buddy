// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_create_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BookingCreateEntity {

 BookingScheduleEntity get schedule;/// Set for a booking recorded for a past day; null means today.
 DateTime? get bookedDate;/// An existing client, or [newClient] to create one (E.164 phones).
 int? get clientId; ClientRequestEntity? get newClient; String get clientAddress; int get staffId; List<BookingVariantEntity> get variants; List<AdditionalChargeRequestEntity> get additionalCharges;/// Absolute amount — a percentage discount is resolved by the form.
 int get discountAmount;/// The advance, one entry per account; empty when no advance is paid.
 List<BookingPaymentRequestEntity> get advancePayments; BookingSecurityEntity? get security; PurchaseMode get purchaseMode; DeliveryStatus get deliveryStatus; BookingOtherDetailsEntity? get otherDetails; String? get description; bool get sendInvoice; bool? get isTaxApplied; List<DocumentFileEntity> get documents;
/// Create a copy of BookingCreateEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingCreateEntityCopyWith<BookingCreateEntity> get copyWith => _$BookingCreateEntityCopyWithImpl<BookingCreateEntity>(this as BookingCreateEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BookingCreateEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingCreateEntity&&(identical(other.schedule, _this.schedule) || other.schedule == _this.schedule)&&(identical(other.bookedDate, _this.bookedDate) || other.bookedDate == _this.bookedDate)&&(identical(other.clientId, _this.clientId) || other.clientId == _this.clientId)&&(identical(other.newClient, _this.newClient) || other.newClient == _this.newClient)&&(identical(other.clientAddress, _this.clientAddress) || other.clientAddress == _this.clientAddress)&&(identical(other.staffId, _this.staffId) || other.staffId == _this.staffId)&&const DeepCollectionEquality().equals(other.variants, _this.variants)&&const DeepCollectionEquality().equals(other.additionalCharges, _this.additionalCharges)&&(identical(other.discountAmount, _this.discountAmount) || other.discountAmount == _this.discountAmount)&&const DeepCollectionEquality().equals(other.advancePayments, _this.advancePayments)&&(identical(other.security, _this.security) || other.security == _this.security)&&(identical(other.purchaseMode, _this.purchaseMode) || other.purchaseMode == _this.purchaseMode)&&(identical(other.deliveryStatus, _this.deliveryStatus) || other.deliveryStatus == _this.deliveryStatus)&&(identical(other.otherDetails, _this.otherDetails) || other.otherDetails == _this.otherDetails)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.sendInvoice, _this.sendInvoice) || other.sendInvoice == _this.sendInvoice)&&(identical(other.isTaxApplied, _this.isTaxApplied) || other.isTaxApplied == _this.isTaxApplied)&&const DeepCollectionEquality().equals(other.documents, _this.documents));
}


@override
int get hashCode {
  final _this = this as BookingCreateEntity;
  return Object.hash(runtimeType,_this.schedule,_this.bookedDate,_this.clientId,_this.newClient,_this.clientAddress,_this.staffId,const DeepCollectionEquality().hash(_this.variants),const DeepCollectionEquality().hash(_this.additionalCharges),_this.discountAmount,const DeepCollectionEquality().hash(_this.advancePayments),_this.security,_this.purchaseMode,_this.deliveryStatus,_this.otherDetails,_this.description,_this.sendInvoice,_this.isTaxApplied,const DeepCollectionEquality().hash(_this.documents));
}

@override
String toString() {
  final _this = this as BookingCreateEntity;
  return 'BookingCreateEntity(schedule: ${_this.schedule}, bookedDate: ${_this.bookedDate}, clientId: ${_this.clientId}, newClient: ${_this.newClient}, clientAddress: ${_this.clientAddress}, staffId: ${_this.staffId}, variants: ${_this.variants}, additionalCharges: ${_this.additionalCharges}, discountAmount: ${_this.discountAmount}, advancePayments: ${_this.advancePayments}, security: ${_this.security}, purchaseMode: ${_this.purchaseMode}, deliveryStatus: ${_this.deliveryStatus}, otherDetails: ${_this.otherDetails}, description: ${_this.description}, sendInvoice: ${_this.sendInvoice}, isTaxApplied: ${_this.isTaxApplied}, documents: ${_this.documents})';
}


}

/// @nodoc
abstract mixin class $BookingCreateEntityCopyWith<$Res>  {
  factory $BookingCreateEntityCopyWith(BookingCreateEntity value, $Res Function(BookingCreateEntity) _then) = _$BookingCreateEntityCopyWithImpl;
@useResult
$Res call({
 BookingScheduleEntity schedule, DateTime? bookedDate, int? clientId, ClientRequestEntity? newClient, String clientAddress, int staffId, List<BookingVariantEntity> variants, List<AdditionalChargeRequestEntity> additionalCharges, int discountAmount, List<BookingPaymentRequestEntity> advancePayments, BookingSecurityEntity? security, PurchaseMode purchaseMode, DeliveryStatus deliveryStatus, BookingOtherDetailsEntity? otherDetails, String? description, bool sendInvoice, bool? isTaxApplied, List<DocumentFileEntity> documents
});


$BookingScheduleEntityCopyWith<$Res> get schedule;$ClientRequestEntityCopyWith<$Res>? get newClient;$BookingSecurityEntityCopyWith<$Res>? get security;$BookingOtherDetailsEntityCopyWith<$Res>? get otherDetails;

}
/// @nodoc
class _$BookingCreateEntityCopyWithImpl<$Res>
    implements $BookingCreateEntityCopyWith<$Res> {
  _$BookingCreateEntityCopyWithImpl(this._self, this._then);

  final BookingCreateEntity _self;
  final $Res Function(BookingCreateEntity) _then;

/// Create a copy of BookingCreateEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schedule = null,Object? bookedDate = freezed,Object? clientId = freezed,Object? newClient = freezed,Object? clientAddress = null,Object? staffId = null,Object? variants = null,Object? additionalCharges = null,Object? discountAmount = null,Object? advancePayments = null,Object? security = freezed,Object? purchaseMode = null,Object? deliveryStatus = null,Object? otherDetails = freezed,Object? description = freezed,Object? sendInvoice = null,Object? isTaxApplied = freezed,Object? documents = null,}) {
  return _then(BookingCreateEntity(
schedule: null == schedule ? _self.schedule : schedule // ignore: cast_nullable_to_non_nullable
as BookingScheduleEntity,bookedDate: freezed == bookedDate ? _self.bookedDate : bookedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,clientId: freezed == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as int?,newClient: freezed == newClient ? _self.newClient : newClient // ignore: cast_nullable_to_non_nullable
as ClientRequestEntity?,clientAddress: null == clientAddress ? _self.clientAddress : clientAddress // ignore: cast_nullable_to_non_nullable
as String,staffId: null == staffId ? _self.staffId : staffId // ignore: cast_nullable_to_non_nullable
as int,variants: null == variants ? _self.variants : variants // ignore: cast_nullable_to_non_nullable
as List<BookingVariantEntity>,additionalCharges: null == additionalCharges ? _self.additionalCharges : additionalCharges // ignore: cast_nullable_to_non_nullable
as List<AdditionalChargeRequestEntity>,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int,advancePayments: null == advancePayments ? _self.advancePayments : advancePayments // ignore: cast_nullable_to_non_nullable
as List<BookingPaymentRequestEntity>,security: freezed == security ? _self.security : security // ignore: cast_nullable_to_non_nullable
as BookingSecurityEntity?,purchaseMode: null == purchaseMode ? _self.purchaseMode : purchaseMode // ignore: cast_nullable_to_non_nullable
as PurchaseMode,deliveryStatus: null == deliveryStatus ? _self.deliveryStatus : deliveryStatus // ignore: cast_nullable_to_non_nullable
as DeliveryStatus,otherDetails: freezed == otherDetails ? _self.otherDetails : otherDetails // ignore: cast_nullable_to_non_nullable
as BookingOtherDetailsEntity?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,sendInvoice: null == sendInvoice ? _self.sendInvoice : sendInvoice // ignore: cast_nullable_to_non_nullable
as bool,isTaxApplied: freezed == isTaxApplied ? _self.isTaxApplied : isTaxApplied // ignore: cast_nullable_to_non_nullable
as bool?,documents: null == documents ? _self.documents : documents // ignore: cast_nullable_to_non_nullable
as List<DocumentFileEntity>,
  ));
}
/// Create a copy of BookingCreateEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingScheduleEntityCopyWith<$Res> get schedule {
  
  return $BookingScheduleEntityCopyWith<$Res>(_self.schedule, (value) {
    return _then(_self.copyWith(schedule: value));
  });
}/// Create a copy of BookingCreateEntity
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
}/// Create a copy of BookingCreateEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingSecurityEntityCopyWith<$Res>? get security {
    if (_self.security == null) {
    return null;
  }

  return $BookingSecurityEntityCopyWith<$Res>(_self.security!, (value) {
    return _then(_self.copyWith(security: value));
  });
}/// Create a copy of BookingCreateEntity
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


/// Adds pattern-matching-related methods to [BookingCreateEntity].
extension BookingCreateEntityPatterns on BookingCreateEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingCreateEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingCreateEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingCreateEntity value)  $default,){
final _that = this;
switch (_that) {
case _BookingCreateEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingCreateEntity value)?  $default,){
final _that = this;
switch (_that) {
case _BookingCreateEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BookingScheduleEntity schedule,  DateTime? bookedDate,  int? clientId,  ClientRequestEntity? newClient,  String clientAddress,  int staffId,  List<BookingVariantEntity> variants,  List<AdditionalChargeRequestEntity> additionalCharges,  int discountAmount,  List<BookingPaymentRequestEntity> advancePayments,  BookingSecurityEntity? security,  PurchaseMode purchaseMode,  DeliveryStatus deliveryStatus,  BookingOtherDetailsEntity? otherDetails,  String? description,  bool sendInvoice,  bool? isTaxApplied,  List<DocumentFileEntity> documents)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingCreateEntity() when $default != null:
return $default(_that.schedule,_that.bookedDate,_that.clientId,_that.newClient,_that.clientAddress,_that.staffId,_that.variants,_that.additionalCharges,_that.discountAmount,_that.advancePayments,_that.security,_that.purchaseMode,_that.deliveryStatus,_that.otherDetails,_that.description,_that.sendInvoice,_that.isTaxApplied,_that.documents);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BookingScheduleEntity schedule,  DateTime? bookedDate,  int? clientId,  ClientRequestEntity? newClient,  String clientAddress,  int staffId,  List<BookingVariantEntity> variants,  List<AdditionalChargeRequestEntity> additionalCharges,  int discountAmount,  List<BookingPaymentRequestEntity> advancePayments,  BookingSecurityEntity? security,  PurchaseMode purchaseMode,  DeliveryStatus deliveryStatus,  BookingOtherDetailsEntity? otherDetails,  String? description,  bool sendInvoice,  bool? isTaxApplied,  List<DocumentFileEntity> documents)  $default,) {final _that = this;
switch (_that) {
case _BookingCreateEntity():
return $default(_that.schedule,_that.bookedDate,_that.clientId,_that.newClient,_that.clientAddress,_that.staffId,_that.variants,_that.additionalCharges,_that.discountAmount,_that.advancePayments,_that.security,_that.purchaseMode,_that.deliveryStatus,_that.otherDetails,_that.description,_that.sendInvoice,_that.isTaxApplied,_that.documents);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BookingScheduleEntity schedule,  DateTime? bookedDate,  int? clientId,  ClientRequestEntity? newClient,  String clientAddress,  int staffId,  List<BookingVariantEntity> variants,  List<AdditionalChargeRequestEntity> additionalCharges,  int discountAmount,  List<BookingPaymentRequestEntity> advancePayments,  BookingSecurityEntity? security,  PurchaseMode purchaseMode,  DeliveryStatus deliveryStatus,  BookingOtherDetailsEntity? otherDetails,  String? description,  bool sendInvoice,  bool? isTaxApplied,  List<DocumentFileEntity> documents)?  $default,) {final _that = this;
switch (_that) {
case _BookingCreateEntity() when $default != null:
return $default(_that.schedule,_that.bookedDate,_that.clientId,_that.newClient,_that.clientAddress,_that.staffId,_that.variants,_that.additionalCharges,_that.discountAmount,_that.advancePayments,_that.security,_that.purchaseMode,_that.deliveryStatus,_that.otherDetails,_that.description,_that.sendInvoice,_that.isTaxApplied,_that.documents);case _:
  return null;

}
}

}

/// @nodoc


class _BookingCreateEntity extends BookingCreateEntity {
  const _BookingCreateEntity({required this.schedule, this.bookedDate, this.clientId, this.newClient, this.clientAddress = '', required this.staffId, required  List<BookingVariantEntity> variants,  List<AdditionalChargeRequestEntity> additionalCharges = const [], this.discountAmount = 0,  List<BookingPaymentRequestEntity> advancePayments = const [], this.security, this.purchaseMode = PurchaseMode.normal, required this.deliveryStatus, this.otherDetails, this.description, this.sendInvoice = false, this.isTaxApplied,  List<DocumentFileEntity> documents = const []}): _variants = variants,_additionalCharges = additionalCharges,_advancePayments = advancePayments,_documents = documents,super._();
  

@override final  BookingScheduleEntity schedule;
/// Set for a booking recorded for a past day; null means today.
@override final  DateTime? bookedDate;
/// An existing client, or [newClient] to create one (E.164 phones).
@override final  int? clientId;
@override final  ClientRequestEntity? newClient;
@override@JsonKey() final  String clientAddress;
@override final  int staffId;
 final  List<BookingVariantEntity> _variants;
@override List<BookingVariantEntity> get variants {
  if (_variants is EqualUnmodifiableListView) return _variants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_variants);
}

 final  List<AdditionalChargeRequestEntity> _additionalCharges;
@override@JsonKey() List<AdditionalChargeRequestEntity> get additionalCharges {
  if (_additionalCharges is EqualUnmodifiableListView) return _additionalCharges;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_additionalCharges);
}

/// Absolute amount — a percentage discount is resolved by the form.
@override@JsonKey() final  int discountAmount;
/// The advance, one entry per account; empty when no advance is paid.
 final  List<BookingPaymentRequestEntity> _advancePayments;
/// The advance, one entry per account; empty when no advance is paid.
@override@JsonKey() List<BookingPaymentRequestEntity> get advancePayments {
  if (_advancePayments is EqualUnmodifiableListView) return _advancePayments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_advancePayments);
}

@override final  BookingSecurityEntity? security;
@override@JsonKey() final  PurchaseMode purchaseMode;
@override final  DeliveryStatus deliveryStatus;
@override final  BookingOtherDetailsEntity? otherDetails;
@override final  String? description;
@override@JsonKey() final  bool sendInvoice;
@override final  bool? isTaxApplied;
 final  List<DocumentFileEntity> _documents;
@override@JsonKey() List<DocumentFileEntity> get documents {
  if (_documents is EqualUnmodifiableListView) return _documents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_documents);
}


/// Create a copy of BookingCreateEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingCreateEntityCopyWith<_BookingCreateEntity> get copyWith => __$BookingCreateEntityCopyWithImpl<_BookingCreateEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingCreateEntity&&(identical(other.schedule, schedule) || other.schedule == schedule)&&(identical(other.bookedDate, bookedDate) || other.bookedDate == bookedDate)&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.newClient, newClient) || other.newClient == newClient)&&(identical(other.clientAddress, clientAddress) || other.clientAddress == clientAddress)&&(identical(other.staffId, staffId) || other.staffId == staffId)&&const DeepCollectionEquality().equals(other.variants, _variants)&&const DeepCollectionEquality().equals(other.additionalCharges, _additionalCharges)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&const DeepCollectionEquality().equals(other.advancePayments, _advancePayments)&&(identical(other.security, security) || other.security == security)&&(identical(other.purchaseMode, purchaseMode) || other.purchaseMode == purchaseMode)&&(identical(other.deliveryStatus, deliveryStatus) || other.deliveryStatus == deliveryStatus)&&(identical(other.otherDetails, otherDetails) || other.otherDetails == otherDetails)&&(identical(other.description, description) || other.description == description)&&(identical(other.sendInvoice, sendInvoice) || other.sendInvoice == sendInvoice)&&(identical(other.isTaxApplied, isTaxApplied) || other.isTaxApplied == isTaxApplied)&&const DeepCollectionEquality().equals(other.documents, _documents));
}


@override
int get hashCode {
    return Object.hash(runtimeType,schedule,bookedDate,clientId,newClient,clientAddress,staffId,const DeepCollectionEquality().hash(_variants),const DeepCollectionEquality().hash(_additionalCharges),discountAmount,const DeepCollectionEquality().hash(_advancePayments),security,purchaseMode,deliveryStatus,otherDetails,description,sendInvoice,isTaxApplied,const DeepCollectionEquality().hash(_documents));
}

@override
String toString() {
    return 'BookingCreateEntity(schedule: $schedule, bookedDate: $bookedDate, clientId: $clientId, newClient: $newClient, clientAddress: $clientAddress, staffId: $staffId, variants: $variants, additionalCharges: $additionalCharges, discountAmount: $discountAmount, advancePayments: $advancePayments, security: $security, purchaseMode: $purchaseMode, deliveryStatus: $deliveryStatus, otherDetails: $otherDetails, description: $description, sendInvoice: $sendInvoice, isTaxApplied: $isTaxApplied, documents: $documents)';
}


}

/// @nodoc
abstract mixin class _$BookingCreateEntityCopyWith<$Res> implements $BookingCreateEntityCopyWith<$Res> {
  factory _$BookingCreateEntityCopyWith(_BookingCreateEntity value, $Res Function(_BookingCreateEntity) _then) = __$BookingCreateEntityCopyWithImpl;
@override @useResult
$Res call({
 BookingScheduleEntity schedule, DateTime? bookedDate, int? clientId, ClientRequestEntity? newClient, String clientAddress, int staffId, List<BookingVariantEntity> variants, List<AdditionalChargeRequestEntity> additionalCharges, int discountAmount, List<BookingPaymentRequestEntity> advancePayments, BookingSecurityEntity? security, PurchaseMode purchaseMode, DeliveryStatus deliveryStatus, BookingOtherDetailsEntity? otherDetails, String? description, bool sendInvoice, bool? isTaxApplied, List<DocumentFileEntity> documents
});


@override $BookingScheduleEntityCopyWith<$Res> get schedule;@override $ClientRequestEntityCopyWith<$Res>? get newClient;@override $BookingSecurityEntityCopyWith<$Res>? get security;@override $BookingOtherDetailsEntityCopyWith<$Res>? get otherDetails;

}
/// @nodoc
class __$BookingCreateEntityCopyWithImpl<$Res>
    implements _$BookingCreateEntityCopyWith<$Res> {
  __$BookingCreateEntityCopyWithImpl(this._self, this._then);

  final _BookingCreateEntity _self;
  final $Res Function(_BookingCreateEntity) _then;

/// Create a copy of BookingCreateEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schedule = null,Object? bookedDate = freezed,Object? clientId = freezed,Object? newClient = freezed,Object? clientAddress = null,Object? staffId = null,Object? variants = null,Object? additionalCharges = null,Object? discountAmount = null,Object? advancePayments = null,Object? security = freezed,Object? purchaseMode = null,Object? deliveryStatus = null,Object? otherDetails = freezed,Object? description = freezed,Object? sendInvoice = null,Object? isTaxApplied = freezed,Object? documents = null,}) {
  return _then(_BookingCreateEntity(
schedule: null == schedule ? _self.schedule : schedule // ignore: cast_nullable_to_non_nullable
as BookingScheduleEntity,bookedDate: freezed == bookedDate ? _self.bookedDate : bookedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,clientId: freezed == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as int?,newClient: freezed == newClient ? _self.newClient : newClient // ignore: cast_nullable_to_non_nullable
as ClientRequestEntity?,clientAddress: null == clientAddress ? _self.clientAddress : clientAddress // ignore: cast_nullable_to_non_nullable
as String,staffId: null == staffId ? _self.staffId : staffId // ignore: cast_nullable_to_non_nullable
as int,variants: null == variants ? _self._variants : variants // ignore: cast_nullable_to_non_nullable
as List<BookingVariantEntity>,additionalCharges: null == additionalCharges ? _self._additionalCharges : additionalCharges // ignore: cast_nullable_to_non_nullable
as List<AdditionalChargeRequestEntity>,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int,advancePayments: null == advancePayments ? _self._advancePayments : advancePayments // ignore: cast_nullable_to_non_nullable
as List<BookingPaymentRequestEntity>,security: freezed == security ? _self.security : security // ignore: cast_nullable_to_non_nullable
as BookingSecurityEntity?,purchaseMode: null == purchaseMode ? _self.purchaseMode : purchaseMode // ignore: cast_nullable_to_non_nullable
as PurchaseMode,deliveryStatus: null == deliveryStatus ? _self.deliveryStatus : deliveryStatus // ignore: cast_nullable_to_non_nullable
as DeliveryStatus,otherDetails: freezed == otherDetails ? _self.otherDetails : otherDetails // ignore: cast_nullable_to_non_nullable
as BookingOtherDetailsEntity?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,sendInvoice: null == sendInvoice ? _self.sendInvoice : sendInvoice // ignore: cast_nullable_to_non_nullable
as bool,isTaxApplied: freezed == isTaxApplied ? _self.isTaxApplied : isTaxApplied // ignore: cast_nullable_to_non_nullable
as bool?,documents: null == documents ? _self._documents : documents // ignore: cast_nullable_to_non_nullable
as List<DocumentFileEntity>,
  ));
}

/// Create a copy of BookingCreateEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingScheduleEntityCopyWith<$Res> get schedule {
  
  return $BookingScheduleEntityCopyWith<$Res>(_self.schedule, (value) {
    return _then(_self.copyWith(schedule: value));
  });
}/// Create a copy of BookingCreateEntity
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
}/// Create a copy of BookingCreateEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingSecurityEntityCopyWith<$Res>? get security {
    if (_self.security == null) {
    return null;
  }

  return $BookingSecurityEntityCopyWith<$Res>(_self.security!, (value) {
    return _then(_self.copyWith(security: value));
  });
}/// Create a copy of BookingCreateEntity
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
mixin _$BookingSecurityEntity {

 int get amount; bool get isPaid;/// When it was paid; only for a past booked date.
 DateTime? get paidDate;/// The account it was paid into; only when paid.
 int? get accountId;
/// Create a copy of BookingSecurityEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingSecurityEntityCopyWith<BookingSecurityEntity> get copyWith => _$BookingSecurityEntityCopyWithImpl<BookingSecurityEntity>(this as BookingSecurityEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BookingSecurityEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingSecurityEntity&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.isPaid, _this.isPaid) || other.isPaid == _this.isPaid)&&(identical(other.paidDate, _this.paidDate) || other.paidDate == _this.paidDate)&&(identical(other.accountId, _this.accountId) || other.accountId == _this.accountId));
}


@override
int get hashCode {
  final _this = this as BookingSecurityEntity;
  return Object.hash(runtimeType,_this.amount,_this.isPaid,_this.paidDate,_this.accountId);
}

@override
String toString() {
  final _this = this as BookingSecurityEntity;
  return 'BookingSecurityEntity(amount: ${_this.amount}, isPaid: ${_this.isPaid}, paidDate: ${_this.paidDate}, accountId: ${_this.accountId})';
}


}

/// @nodoc
abstract mixin class $BookingSecurityEntityCopyWith<$Res>  {
  factory $BookingSecurityEntityCopyWith(BookingSecurityEntity value, $Res Function(BookingSecurityEntity) _then) = _$BookingSecurityEntityCopyWithImpl;
@useResult
$Res call({
 int amount, bool isPaid, DateTime? paidDate, int? accountId
});




}
/// @nodoc
class _$BookingSecurityEntityCopyWithImpl<$Res>
    implements $BookingSecurityEntityCopyWith<$Res> {
  _$BookingSecurityEntityCopyWithImpl(this._self, this._then);

  final BookingSecurityEntity _self;
  final $Res Function(BookingSecurityEntity) _then;

/// Create a copy of BookingSecurityEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = null,Object? isPaid = null,Object? paidDate = freezed,Object? accountId = freezed,}) {
  return _then(BookingSecurityEntity(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,isPaid: null == isPaid ? _self.isPaid : isPaid // ignore: cast_nullable_to_non_nullable
as bool,paidDate: freezed == paidDate ? _self.paidDate : paidDate // ignore: cast_nullable_to_non_nullable
as DateTime?,accountId: freezed == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingSecurityEntity].
extension BookingSecurityEntityPatterns on BookingSecurityEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingSecurityEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingSecurityEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingSecurityEntity value)  $default,){
final _that = this;
switch (_that) {
case _BookingSecurityEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingSecurityEntity value)?  $default,){
final _that = this;
switch (_that) {
case _BookingSecurityEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int amount,  bool isPaid,  DateTime? paidDate,  int? accountId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingSecurityEntity() when $default != null:
return $default(_that.amount,_that.isPaid,_that.paidDate,_that.accountId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int amount,  bool isPaid,  DateTime? paidDate,  int? accountId)  $default,) {final _that = this;
switch (_that) {
case _BookingSecurityEntity():
return $default(_that.amount,_that.isPaid,_that.paidDate,_that.accountId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int amount,  bool isPaid,  DateTime? paidDate,  int? accountId)?  $default,) {final _that = this;
switch (_that) {
case _BookingSecurityEntity() when $default != null:
return $default(_that.amount,_that.isPaid,_that.paidDate,_that.accountId);case _:
  return null;

}
}

}

/// @nodoc


class _BookingSecurityEntity implements BookingSecurityEntity {
  const _BookingSecurityEntity({required this.amount, required this.isPaid, this.paidDate, this.accountId});
  

@override final  int amount;
@override final  bool isPaid;
/// When it was paid; only for a past booked date.
@override final  DateTime? paidDate;
/// The account it was paid into; only when paid.
@override final  int? accountId;

/// Create a copy of BookingSecurityEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingSecurityEntityCopyWith<_BookingSecurityEntity> get copyWith => __$BookingSecurityEntityCopyWithImpl<_BookingSecurityEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingSecurityEntity&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.isPaid, isPaid) || other.isPaid == isPaid)&&(identical(other.paidDate, paidDate) || other.paidDate == paidDate)&&(identical(other.accountId, accountId) || other.accountId == accountId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,amount,isPaid,paidDate,accountId);
}

@override
String toString() {
    return 'BookingSecurityEntity(amount: $amount, isPaid: $isPaid, paidDate: $paidDate, accountId: $accountId)';
}


}

/// @nodoc
abstract mixin class _$BookingSecurityEntityCopyWith<$Res> implements $BookingSecurityEntityCopyWith<$Res> {
  factory _$BookingSecurityEntityCopyWith(_BookingSecurityEntity value, $Res Function(_BookingSecurityEntity) _then) = __$BookingSecurityEntityCopyWithImpl;
@override @useResult
$Res call({
 int amount, bool isPaid, DateTime? paidDate, int? accountId
});




}
/// @nodoc
class __$BookingSecurityEntityCopyWithImpl<$Res>
    implements _$BookingSecurityEntityCopyWith<$Res> {
  __$BookingSecurityEntityCopyWithImpl(this._self, this._then);

  final _BookingSecurityEntity _self;
  final $Res Function(_BookingSecurityEntity) _then;

/// Create a copy of BookingSecurityEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = null,Object? isPaid = null,Object? paidDate = freezed,Object? accountId = freezed,}) {
  return _then(_BookingSecurityEntity(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,isPaid: null == isPaid ? _self.isPaid : isPaid // ignore: cast_nullable_to_non_nullable
as bool,paidDate: freezed == paidDate ? _self.paidDate : paidDate // ignore: cast_nullable_to_non_nullable
as DateTime?,accountId: freezed == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
