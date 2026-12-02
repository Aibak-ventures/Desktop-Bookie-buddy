// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'save_booking_form_values.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SaveBookingFormValues {

 BookingScheduleEntity get schedule;/// Days added by hand (create).
 int get extraDays;/// Only a past booked date (create).
 DateTime? get bookedDate;/// The client's fields; `id` is set while linked to a saved client.
 ClientRequestEntity get client; String get clientAddress; int? get staffId;/// Priced for the current rental days.
 List<BookingVariantEntity> get variants; List<AdditionalChargeRequestEntity> get additionalCharges;/// Absolute amount (a percentage is already resolved).
 int get discountAmount;/// The advance typed (create), and the payments it makes.
 int get advanceAmount; List<BookingPaymentRequestEntity> get advancePayments;/// Amount 0 means no deposit.
 BookingSecurityEntity get security; PurchaseMode get purchaseMode; DeliveryStatus get deliveryStatus;/// Every shown field as typed (see `SaveBookingOtherDetailsController`).
 BookingOtherDetailsEntity get otherDetails; String get description; List<DocumentFileEntity> get documents; bool get sendInvoice;/// Only while the tax toggle is shown.
 bool? get isTaxApplied;
/// Create a copy of SaveBookingFormValues
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaveBookingFormValuesCopyWith<SaveBookingFormValues> get copyWith => _$SaveBookingFormValuesCopyWithImpl<SaveBookingFormValues>(this as SaveBookingFormValues, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SaveBookingFormValues;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveBookingFormValues&&(identical(other.schedule, _this.schedule) || other.schedule == _this.schedule)&&(identical(other.extraDays, _this.extraDays) || other.extraDays == _this.extraDays)&&(identical(other.bookedDate, _this.bookedDate) || other.bookedDate == _this.bookedDate)&&(identical(other.client, _this.client) || other.client == _this.client)&&(identical(other.clientAddress, _this.clientAddress) || other.clientAddress == _this.clientAddress)&&(identical(other.staffId, _this.staffId) || other.staffId == _this.staffId)&&const DeepCollectionEquality().equals(other.variants, _this.variants)&&const DeepCollectionEquality().equals(other.additionalCharges, _this.additionalCharges)&&(identical(other.discountAmount, _this.discountAmount) || other.discountAmount == _this.discountAmount)&&(identical(other.advanceAmount, _this.advanceAmount) || other.advanceAmount == _this.advanceAmount)&&const DeepCollectionEquality().equals(other.advancePayments, _this.advancePayments)&&(identical(other.security, _this.security) || other.security == _this.security)&&(identical(other.purchaseMode, _this.purchaseMode) || other.purchaseMode == _this.purchaseMode)&&(identical(other.deliveryStatus, _this.deliveryStatus) || other.deliveryStatus == _this.deliveryStatus)&&(identical(other.otherDetails, _this.otherDetails) || other.otherDetails == _this.otherDetails)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.documents, _this.documents)&&(identical(other.sendInvoice, _this.sendInvoice) || other.sendInvoice == _this.sendInvoice)&&(identical(other.isTaxApplied, _this.isTaxApplied) || other.isTaxApplied == _this.isTaxApplied));
}


@override
int get hashCode {
  final _this = this as SaveBookingFormValues;
  return Object.hashAll([runtimeType,_this.schedule,_this.extraDays,_this.bookedDate,_this.client,_this.clientAddress,_this.staffId,const DeepCollectionEquality().hash(_this.variants),const DeepCollectionEquality().hash(_this.additionalCharges),_this.discountAmount,_this.advanceAmount,const DeepCollectionEquality().hash(_this.advancePayments),_this.security,_this.purchaseMode,_this.deliveryStatus,_this.otherDetails,_this.description,const DeepCollectionEquality().hash(_this.documents),_this.sendInvoice,_this.isTaxApplied]);
}

@override
String toString() {
  final _this = this as SaveBookingFormValues;
  return 'SaveBookingFormValues(schedule: ${_this.schedule}, extraDays: ${_this.extraDays}, bookedDate: ${_this.bookedDate}, client: ${_this.client}, clientAddress: ${_this.clientAddress}, staffId: ${_this.staffId}, variants: ${_this.variants}, additionalCharges: ${_this.additionalCharges}, discountAmount: ${_this.discountAmount}, advanceAmount: ${_this.advanceAmount}, advancePayments: ${_this.advancePayments}, security: ${_this.security}, purchaseMode: ${_this.purchaseMode}, deliveryStatus: ${_this.deliveryStatus}, otherDetails: ${_this.otherDetails}, description: ${_this.description}, documents: ${_this.documents}, sendInvoice: ${_this.sendInvoice}, isTaxApplied: ${_this.isTaxApplied})';
}


}

/// @nodoc
abstract mixin class $SaveBookingFormValuesCopyWith<$Res>  {
  factory $SaveBookingFormValuesCopyWith(SaveBookingFormValues value, $Res Function(SaveBookingFormValues) _then) = _$SaveBookingFormValuesCopyWithImpl;
@useResult
$Res call({
 BookingScheduleEntity schedule, int extraDays, DateTime? bookedDate, ClientRequestEntity client, String clientAddress, int? staffId, List<BookingVariantEntity> variants, List<AdditionalChargeRequestEntity> additionalCharges, int discountAmount, int advanceAmount, List<BookingPaymentRequestEntity> advancePayments, BookingSecurityEntity security, PurchaseMode purchaseMode, DeliveryStatus deliveryStatus, BookingOtherDetailsEntity otherDetails, String description, List<DocumentFileEntity> documents, bool sendInvoice, bool? isTaxApplied
});


$BookingScheduleEntityCopyWith<$Res> get schedule;$ClientRequestEntityCopyWith<$Res> get client;$BookingSecurityEntityCopyWith<$Res> get security;$BookingOtherDetailsEntityCopyWith<$Res> get otherDetails;

}
/// @nodoc
class _$SaveBookingFormValuesCopyWithImpl<$Res>
    implements $SaveBookingFormValuesCopyWith<$Res> {
  _$SaveBookingFormValuesCopyWithImpl(this._self, this._then);

  final SaveBookingFormValues _self;
  final $Res Function(SaveBookingFormValues) _then;

/// Create a copy of SaveBookingFormValues
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schedule = null,Object? extraDays = null,Object? bookedDate = freezed,Object? client = null,Object? clientAddress = null,Object? staffId = freezed,Object? variants = null,Object? additionalCharges = null,Object? discountAmount = null,Object? advanceAmount = null,Object? advancePayments = null,Object? security = null,Object? purchaseMode = null,Object? deliveryStatus = null,Object? otherDetails = null,Object? description = null,Object? documents = null,Object? sendInvoice = null,Object? isTaxApplied = freezed,}) {
  return _then(SaveBookingFormValues(
schedule: null == schedule ? _self.schedule : schedule // ignore: cast_nullable_to_non_nullable
as BookingScheduleEntity,extraDays: null == extraDays ? _self.extraDays : extraDays // ignore: cast_nullable_to_non_nullable
as int,bookedDate: freezed == bookedDate ? _self.bookedDate : bookedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,client: null == client ? _self.client : client // ignore: cast_nullable_to_non_nullable
as ClientRequestEntity,clientAddress: null == clientAddress ? _self.clientAddress : clientAddress // ignore: cast_nullable_to_non_nullable
as String,staffId: freezed == staffId ? _self.staffId : staffId // ignore: cast_nullable_to_non_nullable
as int?,variants: null == variants ? _self.variants : variants // ignore: cast_nullable_to_non_nullable
as List<BookingVariantEntity>,additionalCharges: null == additionalCharges ? _self.additionalCharges : additionalCharges // ignore: cast_nullable_to_non_nullable
as List<AdditionalChargeRequestEntity>,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int,advanceAmount: null == advanceAmount ? _self.advanceAmount : advanceAmount // ignore: cast_nullable_to_non_nullable
as int,advancePayments: null == advancePayments ? _self.advancePayments : advancePayments // ignore: cast_nullable_to_non_nullable
as List<BookingPaymentRequestEntity>,security: null == security ? _self.security : security // ignore: cast_nullable_to_non_nullable
as BookingSecurityEntity,purchaseMode: null == purchaseMode ? _self.purchaseMode : purchaseMode // ignore: cast_nullable_to_non_nullable
as PurchaseMode,deliveryStatus: null == deliveryStatus ? _self.deliveryStatus : deliveryStatus // ignore: cast_nullable_to_non_nullable
as DeliveryStatus,otherDetails: null == otherDetails ? _self.otherDetails : otherDetails // ignore: cast_nullable_to_non_nullable
as BookingOtherDetailsEntity,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,documents: null == documents ? _self.documents : documents // ignore: cast_nullable_to_non_nullable
as List<DocumentFileEntity>,sendInvoice: null == sendInvoice ? _self.sendInvoice : sendInvoice // ignore: cast_nullable_to_non_nullable
as bool,isTaxApplied: freezed == isTaxApplied ? _self.isTaxApplied : isTaxApplied // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}
/// Create a copy of SaveBookingFormValues
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingScheduleEntityCopyWith<$Res> get schedule {
  
  return $BookingScheduleEntityCopyWith<$Res>(_self.schedule, (value) {
    return _then(_self.copyWith(schedule: value));
  });
}/// Create a copy of SaveBookingFormValues
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClientRequestEntityCopyWith<$Res> get client {
  
  return $ClientRequestEntityCopyWith<$Res>(_self.client, (value) {
    return _then(_self.copyWith(client: value));
  });
}/// Create a copy of SaveBookingFormValues
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingSecurityEntityCopyWith<$Res> get security {
  
  return $BookingSecurityEntityCopyWith<$Res>(_self.security, (value) {
    return _then(_self.copyWith(security: value));
  });
}/// Create a copy of SaveBookingFormValues
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingOtherDetailsEntityCopyWith<$Res> get otherDetails {
  
  return $BookingOtherDetailsEntityCopyWith<$Res>(_self.otherDetails, (value) {
    return _then(_self.copyWith(otherDetails: value));
  });
}
}


/// Adds pattern-matching-related methods to [SaveBookingFormValues].
extension SaveBookingFormValuesPatterns on SaveBookingFormValues {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SaveBookingFormValues value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SaveBookingFormValues() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SaveBookingFormValues value)  $default,){
final _that = this;
switch (_that) {
case _SaveBookingFormValues():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SaveBookingFormValues value)?  $default,){
final _that = this;
switch (_that) {
case _SaveBookingFormValues() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BookingScheduleEntity schedule,  int extraDays,  DateTime? bookedDate,  ClientRequestEntity client,  String clientAddress,  int? staffId,  List<BookingVariantEntity> variants,  List<AdditionalChargeRequestEntity> additionalCharges,  int discountAmount,  int advanceAmount,  List<BookingPaymentRequestEntity> advancePayments,  BookingSecurityEntity security,  PurchaseMode purchaseMode,  DeliveryStatus deliveryStatus,  BookingOtherDetailsEntity otherDetails,  String description,  List<DocumentFileEntity> documents,  bool sendInvoice,  bool? isTaxApplied)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SaveBookingFormValues() when $default != null:
return $default(_that.schedule,_that.extraDays,_that.bookedDate,_that.client,_that.clientAddress,_that.staffId,_that.variants,_that.additionalCharges,_that.discountAmount,_that.advanceAmount,_that.advancePayments,_that.security,_that.purchaseMode,_that.deliveryStatus,_that.otherDetails,_that.description,_that.documents,_that.sendInvoice,_that.isTaxApplied);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BookingScheduleEntity schedule,  int extraDays,  DateTime? bookedDate,  ClientRequestEntity client,  String clientAddress,  int? staffId,  List<BookingVariantEntity> variants,  List<AdditionalChargeRequestEntity> additionalCharges,  int discountAmount,  int advanceAmount,  List<BookingPaymentRequestEntity> advancePayments,  BookingSecurityEntity security,  PurchaseMode purchaseMode,  DeliveryStatus deliveryStatus,  BookingOtherDetailsEntity otherDetails,  String description,  List<DocumentFileEntity> documents,  bool sendInvoice,  bool? isTaxApplied)  $default,) {final _that = this;
switch (_that) {
case _SaveBookingFormValues():
return $default(_that.schedule,_that.extraDays,_that.bookedDate,_that.client,_that.clientAddress,_that.staffId,_that.variants,_that.additionalCharges,_that.discountAmount,_that.advanceAmount,_that.advancePayments,_that.security,_that.purchaseMode,_that.deliveryStatus,_that.otherDetails,_that.description,_that.documents,_that.sendInvoice,_that.isTaxApplied);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BookingScheduleEntity schedule,  int extraDays,  DateTime? bookedDate,  ClientRequestEntity client,  String clientAddress,  int? staffId,  List<BookingVariantEntity> variants,  List<AdditionalChargeRequestEntity> additionalCharges,  int discountAmount,  int advanceAmount,  List<BookingPaymentRequestEntity> advancePayments,  BookingSecurityEntity security,  PurchaseMode purchaseMode,  DeliveryStatus deliveryStatus,  BookingOtherDetailsEntity otherDetails,  String description,  List<DocumentFileEntity> documents,  bool sendInvoice,  bool? isTaxApplied)?  $default,) {final _that = this;
switch (_that) {
case _SaveBookingFormValues() when $default != null:
return $default(_that.schedule,_that.extraDays,_that.bookedDate,_that.client,_that.clientAddress,_that.staffId,_that.variants,_that.additionalCharges,_that.discountAmount,_that.advanceAmount,_that.advancePayments,_that.security,_that.purchaseMode,_that.deliveryStatus,_that.otherDetails,_that.description,_that.documents,_that.sendInvoice,_that.isTaxApplied);case _:
  return null;

}
}

}

/// @nodoc


class _SaveBookingFormValues implements SaveBookingFormValues {
  const _SaveBookingFormValues({required this.schedule, required this.extraDays, this.bookedDate, required this.client, required this.clientAddress, this.staffId, required  List<BookingVariantEntity> variants, required  List<AdditionalChargeRequestEntity> additionalCharges, required this.discountAmount, required this.advanceAmount, required  List<BookingPaymentRequestEntity> advancePayments, required this.security, required this.purchaseMode, required this.deliveryStatus, required this.otherDetails, required this.description, required  List<DocumentFileEntity> documents, required this.sendInvoice, this.isTaxApplied}): _variants = variants,_additionalCharges = additionalCharges,_advancePayments = advancePayments,_documents = documents;
  

@override final  BookingScheduleEntity schedule;
/// Days added by hand (create).
@override final  int extraDays;
/// Only a past booked date (create).
@override final  DateTime? bookedDate;
/// The client's fields; `id` is set while linked to a saved client.
@override final  ClientRequestEntity client;
@override final  String clientAddress;
@override final  int? staffId;
/// Priced for the current rental days.
 final  List<BookingVariantEntity> _variants;
/// Priced for the current rental days.
@override List<BookingVariantEntity> get variants {
  if (_variants is EqualUnmodifiableListView) return _variants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_variants);
}

 final  List<AdditionalChargeRequestEntity> _additionalCharges;
@override List<AdditionalChargeRequestEntity> get additionalCharges {
  if (_additionalCharges is EqualUnmodifiableListView) return _additionalCharges;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_additionalCharges);
}

/// Absolute amount (a percentage is already resolved).
@override final  int discountAmount;
/// The advance typed (create), and the payments it makes.
@override final  int advanceAmount;
 final  List<BookingPaymentRequestEntity> _advancePayments;
@override List<BookingPaymentRequestEntity> get advancePayments {
  if (_advancePayments is EqualUnmodifiableListView) return _advancePayments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_advancePayments);
}

/// Amount 0 means no deposit.
@override final  BookingSecurityEntity security;
@override final  PurchaseMode purchaseMode;
@override final  DeliveryStatus deliveryStatus;
/// Every shown field as typed (see `SaveBookingOtherDetailsController`).
@override final  BookingOtherDetailsEntity otherDetails;
@override final  String description;
 final  List<DocumentFileEntity> _documents;
@override List<DocumentFileEntity> get documents {
  if (_documents is EqualUnmodifiableListView) return _documents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_documents);
}

@override final  bool sendInvoice;
/// Only while the tax toggle is shown.
@override final  bool? isTaxApplied;

/// Create a copy of SaveBookingFormValues
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaveBookingFormValuesCopyWith<_SaveBookingFormValues> get copyWith => __$SaveBookingFormValuesCopyWithImpl<_SaveBookingFormValues>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaveBookingFormValues&&(identical(other.schedule, schedule) || other.schedule == schedule)&&(identical(other.extraDays, extraDays) || other.extraDays == extraDays)&&(identical(other.bookedDate, bookedDate) || other.bookedDate == bookedDate)&&(identical(other.client, client) || other.client == client)&&(identical(other.clientAddress, clientAddress) || other.clientAddress == clientAddress)&&(identical(other.staffId, staffId) || other.staffId == staffId)&&const DeepCollectionEquality().equals(other.variants, _variants)&&const DeepCollectionEquality().equals(other.additionalCharges, _additionalCharges)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.advanceAmount, advanceAmount) || other.advanceAmount == advanceAmount)&&const DeepCollectionEquality().equals(other.advancePayments, _advancePayments)&&(identical(other.security, security) || other.security == security)&&(identical(other.purchaseMode, purchaseMode) || other.purchaseMode == purchaseMode)&&(identical(other.deliveryStatus, deliveryStatus) || other.deliveryStatus == deliveryStatus)&&(identical(other.otherDetails, otherDetails) || other.otherDetails == otherDetails)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.documents, _documents)&&(identical(other.sendInvoice, sendInvoice) || other.sendInvoice == sendInvoice)&&(identical(other.isTaxApplied, isTaxApplied) || other.isTaxApplied == isTaxApplied));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,schedule,extraDays,bookedDate,client,clientAddress,staffId,const DeepCollectionEquality().hash(_variants),const DeepCollectionEquality().hash(_additionalCharges),discountAmount,advanceAmount,const DeepCollectionEquality().hash(_advancePayments),security,purchaseMode,deliveryStatus,otherDetails,description,const DeepCollectionEquality().hash(_documents),sendInvoice,isTaxApplied]);
}

@override
String toString() {
    return 'SaveBookingFormValues(schedule: $schedule, extraDays: $extraDays, bookedDate: $bookedDate, client: $client, clientAddress: $clientAddress, staffId: $staffId, variants: $variants, additionalCharges: $additionalCharges, discountAmount: $discountAmount, advanceAmount: $advanceAmount, advancePayments: $advancePayments, security: $security, purchaseMode: $purchaseMode, deliveryStatus: $deliveryStatus, otherDetails: $otherDetails, description: $description, documents: $documents, sendInvoice: $sendInvoice, isTaxApplied: $isTaxApplied)';
}


}

/// @nodoc
abstract mixin class _$SaveBookingFormValuesCopyWith<$Res> implements $SaveBookingFormValuesCopyWith<$Res> {
  factory _$SaveBookingFormValuesCopyWith(_SaveBookingFormValues value, $Res Function(_SaveBookingFormValues) _then) = __$SaveBookingFormValuesCopyWithImpl;
@override @useResult
$Res call({
 BookingScheduleEntity schedule, int extraDays, DateTime? bookedDate, ClientRequestEntity client, String clientAddress, int? staffId, List<BookingVariantEntity> variants, List<AdditionalChargeRequestEntity> additionalCharges, int discountAmount, int advanceAmount, List<BookingPaymentRequestEntity> advancePayments, BookingSecurityEntity security, PurchaseMode purchaseMode, DeliveryStatus deliveryStatus, BookingOtherDetailsEntity otherDetails, String description, List<DocumentFileEntity> documents, bool sendInvoice, bool? isTaxApplied
});


@override $BookingScheduleEntityCopyWith<$Res> get schedule;@override $ClientRequestEntityCopyWith<$Res> get client;@override $BookingSecurityEntityCopyWith<$Res> get security;@override $BookingOtherDetailsEntityCopyWith<$Res> get otherDetails;

}
/// @nodoc
class __$SaveBookingFormValuesCopyWithImpl<$Res>
    implements _$SaveBookingFormValuesCopyWith<$Res> {
  __$SaveBookingFormValuesCopyWithImpl(this._self, this._then);

  final _SaveBookingFormValues _self;
  final $Res Function(_SaveBookingFormValues) _then;

/// Create a copy of SaveBookingFormValues
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schedule = null,Object? extraDays = null,Object? bookedDate = freezed,Object? client = null,Object? clientAddress = null,Object? staffId = freezed,Object? variants = null,Object? additionalCharges = null,Object? discountAmount = null,Object? advanceAmount = null,Object? advancePayments = null,Object? security = null,Object? purchaseMode = null,Object? deliveryStatus = null,Object? otherDetails = null,Object? description = null,Object? documents = null,Object? sendInvoice = null,Object? isTaxApplied = freezed,}) {
  return _then(_SaveBookingFormValues(
schedule: null == schedule ? _self.schedule : schedule // ignore: cast_nullable_to_non_nullable
as BookingScheduleEntity,extraDays: null == extraDays ? _self.extraDays : extraDays // ignore: cast_nullable_to_non_nullable
as int,bookedDate: freezed == bookedDate ? _self.bookedDate : bookedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,client: null == client ? _self.client : client // ignore: cast_nullable_to_non_nullable
as ClientRequestEntity,clientAddress: null == clientAddress ? _self.clientAddress : clientAddress // ignore: cast_nullable_to_non_nullable
as String,staffId: freezed == staffId ? _self.staffId : staffId // ignore: cast_nullable_to_non_nullable
as int?,variants: null == variants ? _self._variants : variants // ignore: cast_nullable_to_non_nullable
as List<BookingVariantEntity>,additionalCharges: null == additionalCharges ? _self._additionalCharges : additionalCharges // ignore: cast_nullable_to_non_nullable
as List<AdditionalChargeRequestEntity>,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int,advanceAmount: null == advanceAmount ? _self.advanceAmount : advanceAmount // ignore: cast_nullable_to_non_nullable
as int,advancePayments: null == advancePayments ? _self._advancePayments : advancePayments // ignore: cast_nullable_to_non_nullable
as List<BookingPaymentRequestEntity>,security: null == security ? _self.security : security // ignore: cast_nullable_to_non_nullable
as BookingSecurityEntity,purchaseMode: null == purchaseMode ? _self.purchaseMode : purchaseMode // ignore: cast_nullable_to_non_nullable
as PurchaseMode,deliveryStatus: null == deliveryStatus ? _self.deliveryStatus : deliveryStatus // ignore: cast_nullable_to_non_nullable
as DeliveryStatus,otherDetails: null == otherDetails ? _self.otherDetails : otherDetails // ignore: cast_nullable_to_non_nullable
as BookingOtherDetailsEntity,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,documents: null == documents ? _self._documents : documents // ignore: cast_nullable_to_non_nullable
as List<DocumentFileEntity>,sendInvoice: null == sendInvoice ? _self.sendInvoice : sendInvoice // ignore: cast_nullable_to_non_nullable
as bool,isTaxApplied: freezed == isTaxApplied ? _self.isTaxApplied : isTaxApplied // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

/// Create a copy of SaveBookingFormValues
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingScheduleEntityCopyWith<$Res> get schedule {
  
  return $BookingScheduleEntityCopyWith<$Res>(_self.schedule, (value) {
    return _then(_self.copyWith(schedule: value));
  });
}/// Create a copy of SaveBookingFormValues
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClientRequestEntityCopyWith<$Res> get client {
  
  return $ClientRequestEntityCopyWith<$Res>(_self.client, (value) {
    return _then(_self.copyWith(client: value));
  });
}/// Create a copy of SaveBookingFormValues
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingSecurityEntityCopyWith<$Res> get security {
  
  return $BookingSecurityEntityCopyWith<$Res>(_self.security, (value) {
    return _then(_self.copyWith(security: value));
  });
}/// Create a copy of SaveBookingFormValues
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingOtherDetailsEntityCopyWith<$Res> get otherDetails {
  
  return $BookingOtherDetailsEntityCopyWith<$Res>(_self.otherDetails, (value) {
    return _then(_self.copyWith(otherDetails: value));
  });
}
}

// dart format on
