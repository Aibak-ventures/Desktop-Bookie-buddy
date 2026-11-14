// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'old_booking_create_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OldBookingCreateRequestModel {

@JsonKey(name: 'pickup_date') String get pickupDate;@JsonKey(name: 'return_date') String get returnDate;@JsonKey(name: 'booked_date') String? get bookedDate;@JsonKey(name: 'client_id') int? get clientId;@JsonKey(name: 'client') BookingClientRequestModel? get client;@JsonKey(name: 'client_address') String? get clientAddress;@JsonKey(name: 'staff_id') int? get staffId;@JsonKey(name: 'variants') List<BookingVariantRequestModel> get variants;@JsonKey(name: 'advance_amount') int get advanceAmount;@JsonKey(name: 'discount_amount') int? get discountAmount;@JsonKey(name: 'tax_amount') int? get taxAmount;@JsonKey(name: 'account_id') int get accountId;@JsonKey(name: 'delivery_status') String get deliveryStatus;@JsonKey(name: 'booking_status') String get bookingStatus;@JsonKey(name: 'description') String? get description;@JsonKey(name: 'send_invoice') bool get sendInvoice;
/// Create a copy of OldBookingCreateRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OldBookingCreateRequestModelCopyWith<OldBookingCreateRequestModel> get copyWith => _$OldBookingCreateRequestModelCopyWithImpl<OldBookingCreateRequestModel>(this as OldBookingCreateRequestModel, _$identity);

  /// Serializes this OldBookingCreateRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OldBookingCreateRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OldBookingCreateRequestModel&&(identical(other.pickupDate, _this.pickupDate) || other.pickupDate == _this.pickupDate)&&(identical(other.returnDate, _this.returnDate) || other.returnDate == _this.returnDate)&&(identical(other.bookedDate, _this.bookedDate) || other.bookedDate == _this.bookedDate)&&(identical(other.clientId, _this.clientId) || other.clientId == _this.clientId)&&(identical(other.client, _this.client) || other.client == _this.client)&&(identical(other.clientAddress, _this.clientAddress) || other.clientAddress == _this.clientAddress)&&(identical(other.staffId, _this.staffId) || other.staffId == _this.staffId)&&const DeepCollectionEquality().equals(other.variants, _this.variants)&&(identical(other.advanceAmount, _this.advanceAmount) || other.advanceAmount == _this.advanceAmount)&&(identical(other.discountAmount, _this.discountAmount) || other.discountAmount == _this.discountAmount)&&(identical(other.taxAmount, _this.taxAmount) || other.taxAmount == _this.taxAmount)&&(identical(other.accountId, _this.accountId) || other.accountId == _this.accountId)&&(identical(other.deliveryStatus, _this.deliveryStatus) || other.deliveryStatus == _this.deliveryStatus)&&(identical(other.bookingStatus, _this.bookingStatus) || other.bookingStatus == _this.bookingStatus)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.sendInvoice, _this.sendInvoice) || other.sendInvoice == _this.sendInvoice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OldBookingCreateRequestModel;
  return Object.hash(runtimeType,_this.pickupDate,_this.returnDate,_this.bookedDate,_this.clientId,_this.client,_this.clientAddress,_this.staffId,const DeepCollectionEquality().hash(_this.variants),_this.advanceAmount,_this.discountAmount,_this.taxAmount,_this.accountId,_this.deliveryStatus,_this.bookingStatus,_this.description,_this.sendInvoice);
}

@override
String toString() {
  final _this = this as OldBookingCreateRequestModel;
  return 'OldBookingCreateRequestModel(pickupDate: ${_this.pickupDate}, returnDate: ${_this.returnDate}, bookedDate: ${_this.bookedDate}, clientId: ${_this.clientId}, client: ${_this.client}, clientAddress: ${_this.clientAddress}, staffId: ${_this.staffId}, variants: ${_this.variants}, advanceAmount: ${_this.advanceAmount}, discountAmount: ${_this.discountAmount}, taxAmount: ${_this.taxAmount}, accountId: ${_this.accountId}, deliveryStatus: ${_this.deliveryStatus}, bookingStatus: ${_this.bookingStatus}, description: ${_this.description}, sendInvoice: ${_this.sendInvoice})';
}


}

/// @nodoc
abstract mixin class $OldBookingCreateRequestModelCopyWith<$Res>  {
  factory $OldBookingCreateRequestModelCopyWith(OldBookingCreateRequestModel value, $Res Function(OldBookingCreateRequestModel) _then) = _$OldBookingCreateRequestModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'pickup_date') String pickupDate,@JsonKey(name: 'return_date') String returnDate,@JsonKey(name: 'booked_date') String? bookedDate,@JsonKey(name: 'client_id') int? clientId,@JsonKey(name: 'client') BookingClientRequestModel? client,@JsonKey(name: 'client_address') String? clientAddress,@JsonKey(name: 'staff_id') int? staffId,@JsonKey(name: 'variants') List<BookingVariantRequestModel> variants,@JsonKey(name: 'advance_amount') int advanceAmount,@JsonKey(name: 'discount_amount') int? discountAmount,@JsonKey(name: 'tax_amount') int? taxAmount,@JsonKey(name: 'account_id') int accountId,@JsonKey(name: 'delivery_status') String deliveryStatus,@JsonKey(name: 'booking_status') String bookingStatus,@JsonKey(name: 'description') String? description,@JsonKey(name: 'send_invoice') bool sendInvoice
});


$BookingClientRequestModelCopyWith<$Res>? get client;

}
/// @nodoc
class _$OldBookingCreateRequestModelCopyWithImpl<$Res>
    implements $OldBookingCreateRequestModelCopyWith<$Res> {
  _$OldBookingCreateRequestModelCopyWithImpl(this._self, this._then);

  final OldBookingCreateRequestModel _self;
  final $Res Function(OldBookingCreateRequestModel) _then;

/// Create a copy of OldBookingCreateRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pickupDate = null,Object? returnDate = null,Object? bookedDate = freezed,Object? clientId = freezed,Object? client = freezed,Object? clientAddress = freezed,Object? staffId = freezed,Object? variants = null,Object? advanceAmount = null,Object? discountAmount = freezed,Object? taxAmount = freezed,Object? accountId = null,Object? deliveryStatus = null,Object? bookingStatus = null,Object? description = freezed,Object? sendInvoice = null,}) {
  return _then(OldBookingCreateRequestModel(
pickupDate: null == pickupDate ? _self.pickupDate : pickupDate // ignore: cast_nullable_to_non_nullable
as String,returnDate: null == returnDate ? _self.returnDate : returnDate // ignore: cast_nullable_to_non_nullable
as String,bookedDate: freezed == bookedDate ? _self.bookedDate : bookedDate // ignore: cast_nullable_to_non_nullable
as String?,clientId: freezed == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as int?,client: freezed == client ? _self.client : client // ignore: cast_nullable_to_non_nullable
as BookingClientRequestModel?,clientAddress: freezed == clientAddress ? _self.clientAddress : clientAddress // ignore: cast_nullable_to_non_nullable
as String?,staffId: freezed == staffId ? _self.staffId : staffId // ignore: cast_nullable_to_non_nullable
as int?,variants: null == variants ? _self.variants : variants // ignore: cast_nullable_to_non_nullable
as List<BookingVariantRequestModel>,advanceAmount: null == advanceAmount ? _self.advanceAmount : advanceAmount // ignore: cast_nullable_to_non_nullable
as int,discountAmount: freezed == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int?,taxAmount: freezed == taxAmount ? _self.taxAmount : taxAmount // ignore: cast_nullable_to_non_nullable
as int?,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as int,deliveryStatus: null == deliveryStatus ? _self.deliveryStatus : deliveryStatus // ignore: cast_nullable_to_non_nullable
as String,bookingStatus: null == bookingStatus ? _self.bookingStatus : bookingStatus // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,sendInvoice: null == sendInvoice ? _self.sendInvoice : sendInvoice // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of OldBookingCreateRequestModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingClientRequestModelCopyWith<$Res>? get client {
    if (_self.client == null) {
    return null;
  }

  return $BookingClientRequestModelCopyWith<$Res>(_self.client!, (value) {
    return _then(_self.copyWith(client: value));
  });
}
}


/// Adds pattern-matching-related methods to [OldBookingCreateRequestModel].
extension OldBookingCreateRequestModelPatterns on OldBookingCreateRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OldBookingCreateRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OldBookingCreateRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OldBookingCreateRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _OldBookingCreateRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OldBookingCreateRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _OldBookingCreateRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'pickup_date')  String pickupDate, @JsonKey(name: 'return_date')  String returnDate, @JsonKey(name: 'booked_date')  String? bookedDate, @JsonKey(name: 'client_id')  int? clientId, @JsonKey(name: 'client')  BookingClientRequestModel? client, @JsonKey(name: 'client_address')  String? clientAddress, @JsonKey(name: 'staff_id')  int? staffId, @JsonKey(name: 'variants')  List<BookingVariantRequestModel> variants, @JsonKey(name: 'advance_amount')  int advanceAmount, @JsonKey(name: 'discount_amount')  int? discountAmount, @JsonKey(name: 'tax_amount')  int? taxAmount, @JsonKey(name: 'account_id')  int accountId, @JsonKey(name: 'delivery_status')  String deliveryStatus, @JsonKey(name: 'booking_status')  String bookingStatus, @JsonKey(name: 'description')  String? description, @JsonKey(name: 'send_invoice')  bool sendInvoice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OldBookingCreateRequestModel() when $default != null:
return $default(_that.pickupDate,_that.returnDate,_that.bookedDate,_that.clientId,_that.client,_that.clientAddress,_that.staffId,_that.variants,_that.advanceAmount,_that.discountAmount,_that.taxAmount,_that.accountId,_that.deliveryStatus,_that.bookingStatus,_that.description,_that.sendInvoice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'pickup_date')  String pickupDate, @JsonKey(name: 'return_date')  String returnDate, @JsonKey(name: 'booked_date')  String? bookedDate, @JsonKey(name: 'client_id')  int? clientId, @JsonKey(name: 'client')  BookingClientRequestModel? client, @JsonKey(name: 'client_address')  String? clientAddress, @JsonKey(name: 'staff_id')  int? staffId, @JsonKey(name: 'variants')  List<BookingVariantRequestModel> variants, @JsonKey(name: 'advance_amount')  int advanceAmount, @JsonKey(name: 'discount_amount')  int? discountAmount, @JsonKey(name: 'tax_amount')  int? taxAmount, @JsonKey(name: 'account_id')  int accountId, @JsonKey(name: 'delivery_status')  String deliveryStatus, @JsonKey(name: 'booking_status')  String bookingStatus, @JsonKey(name: 'description')  String? description, @JsonKey(name: 'send_invoice')  bool sendInvoice)  $default,) {final _that = this;
switch (_that) {
case _OldBookingCreateRequestModel():
return $default(_that.pickupDate,_that.returnDate,_that.bookedDate,_that.clientId,_that.client,_that.clientAddress,_that.staffId,_that.variants,_that.advanceAmount,_that.discountAmount,_that.taxAmount,_that.accountId,_that.deliveryStatus,_that.bookingStatus,_that.description,_that.sendInvoice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'pickup_date')  String pickupDate, @JsonKey(name: 'return_date')  String returnDate, @JsonKey(name: 'booked_date')  String? bookedDate, @JsonKey(name: 'client_id')  int? clientId, @JsonKey(name: 'client')  BookingClientRequestModel? client, @JsonKey(name: 'client_address')  String? clientAddress, @JsonKey(name: 'staff_id')  int? staffId, @JsonKey(name: 'variants')  List<BookingVariantRequestModel> variants, @JsonKey(name: 'advance_amount')  int advanceAmount, @JsonKey(name: 'discount_amount')  int? discountAmount, @JsonKey(name: 'tax_amount')  int? taxAmount, @JsonKey(name: 'account_id')  int accountId, @JsonKey(name: 'delivery_status')  String deliveryStatus, @JsonKey(name: 'booking_status')  String bookingStatus, @JsonKey(name: 'description')  String? description, @JsonKey(name: 'send_invoice')  bool sendInvoice)?  $default,) {final _that = this;
switch (_that) {
case _OldBookingCreateRequestModel() when $default != null:
return $default(_that.pickupDate,_that.returnDate,_that.bookedDate,_that.clientId,_that.client,_that.clientAddress,_that.staffId,_that.variants,_that.advanceAmount,_that.discountAmount,_that.taxAmount,_that.accountId,_that.deliveryStatus,_that.bookingStatus,_that.description,_that.sendInvoice);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(includeIfNull: false, explicitToJson: true)
class _OldBookingCreateRequestModel implements OldBookingCreateRequestModel {
  const _OldBookingCreateRequestModel({@JsonKey(name: 'pickup_date') required this.pickupDate, @JsonKey(name: 'return_date') required this.returnDate, @JsonKey(name: 'booked_date') this.bookedDate, @JsonKey(name: 'client_id') this.clientId, @JsonKey(name: 'client') this.client, @JsonKey(name: 'client_address') this.clientAddress, @JsonKey(name: 'staff_id') this.staffId, @JsonKey(name: 'variants') required  List<BookingVariantRequestModel> variants, @JsonKey(name: 'advance_amount') required this.advanceAmount, @JsonKey(name: 'discount_amount') this.discountAmount, @JsonKey(name: 'tax_amount') this.taxAmount, @JsonKey(name: 'account_id') required this.accountId, @JsonKey(name: 'delivery_status') required this.deliveryStatus, @JsonKey(name: 'booking_status') required this.bookingStatus, @JsonKey(name: 'description') this.description, @JsonKey(name: 'send_invoice') this.sendInvoice = false}): _variants = variants;
  factory _OldBookingCreateRequestModel.fromJson(Map<String, dynamic> json) => _$OldBookingCreateRequestModelFromJson(json);

@override@JsonKey(name: 'pickup_date') final  String pickupDate;
@override@JsonKey(name: 'return_date') final  String returnDate;
@override@JsonKey(name: 'booked_date') final  String? bookedDate;
@override@JsonKey(name: 'client_id') final  int? clientId;
@override@JsonKey(name: 'client') final  BookingClientRequestModel? client;
@override@JsonKey(name: 'client_address') final  String? clientAddress;
@override@JsonKey(name: 'staff_id') final  int? staffId;
 final  List<BookingVariantRequestModel> _variants;
@override@JsonKey(name: 'variants') List<BookingVariantRequestModel> get variants {
  if (_variants is EqualUnmodifiableListView) return _variants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_variants);
}

@override@JsonKey(name: 'advance_amount') final  int advanceAmount;
@override@JsonKey(name: 'discount_amount') final  int? discountAmount;
@override@JsonKey(name: 'tax_amount') final  int? taxAmount;
@override@JsonKey(name: 'account_id') final  int accountId;
@override@JsonKey(name: 'delivery_status') final  String deliveryStatus;
@override@JsonKey(name: 'booking_status') final  String bookingStatus;
@override@JsonKey(name: 'description') final  String? description;
@override@JsonKey(name: 'send_invoice') final  bool sendInvoice;

/// Create a copy of OldBookingCreateRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OldBookingCreateRequestModelCopyWith<_OldBookingCreateRequestModel> get copyWith => __$OldBookingCreateRequestModelCopyWithImpl<_OldBookingCreateRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OldBookingCreateRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OldBookingCreateRequestModel&&(identical(other.pickupDate, pickupDate) || other.pickupDate == pickupDate)&&(identical(other.returnDate, returnDate) || other.returnDate == returnDate)&&(identical(other.bookedDate, bookedDate) || other.bookedDate == bookedDate)&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.client, client) || other.client == client)&&(identical(other.clientAddress, clientAddress) || other.clientAddress == clientAddress)&&(identical(other.staffId, staffId) || other.staffId == staffId)&&const DeepCollectionEquality().equals(other.variants, _variants)&&(identical(other.advanceAmount, advanceAmount) || other.advanceAmount == advanceAmount)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.taxAmount, taxAmount) || other.taxAmount == taxAmount)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.deliveryStatus, deliveryStatus) || other.deliveryStatus == deliveryStatus)&&(identical(other.bookingStatus, bookingStatus) || other.bookingStatus == bookingStatus)&&(identical(other.description, description) || other.description == description)&&(identical(other.sendInvoice, sendInvoice) || other.sendInvoice == sendInvoice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,pickupDate,returnDate,bookedDate,clientId,client,clientAddress,staffId,const DeepCollectionEquality().hash(_variants),advanceAmount,discountAmount,taxAmount,accountId,deliveryStatus,bookingStatus,description,sendInvoice);
}

@override
String toString() {
    return 'OldBookingCreateRequestModel(pickupDate: $pickupDate, returnDate: $returnDate, bookedDate: $bookedDate, clientId: $clientId, client: $client, clientAddress: $clientAddress, staffId: $staffId, variants: $variants, advanceAmount: $advanceAmount, discountAmount: $discountAmount, taxAmount: $taxAmount, accountId: $accountId, deliveryStatus: $deliveryStatus, bookingStatus: $bookingStatus, description: $description, sendInvoice: $sendInvoice)';
}


}

/// @nodoc
abstract mixin class _$OldBookingCreateRequestModelCopyWith<$Res> implements $OldBookingCreateRequestModelCopyWith<$Res> {
  factory _$OldBookingCreateRequestModelCopyWith(_OldBookingCreateRequestModel value, $Res Function(_OldBookingCreateRequestModel) _then) = __$OldBookingCreateRequestModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'pickup_date') String pickupDate,@JsonKey(name: 'return_date') String returnDate,@JsonKey(name: 'booked_date') String? bookedDate,@JsonKey(name: 'client_id') int? clientId,@JsonKey(name: 'client') BookingClientRequestModel? client,@JsonKey(name: 'client_address') String? clientAddress,@JsonKey(name: 'staff_id') int? staffId,@JsonKey(name: 'variants') List<BookingVariantRequestModel> variants,@JsonKey(name: 'advance_amount') int advanceAmount,@JsonKey(name: 'discount_amount') int? discountAmount,@JsonKey(name: 'tax_amount') int? taxAmount,@JsonKey(name: 'account_id') int accountId,@JsonKey(name: 'delivery_status') String deliveryStatus,@JsonKey(name: 'booking_status') String bookingStatus,@JsonKey(name: 'description') String? description,@JsonKey(name: 'send_invoice') bool sendInvoice
});


@override $BookingClientRequestModelCopyWith<$Res>? get client;

}
/// @nodoc
class __$OldBookingCreateRequestModelCopyWithImpl<$Res>
    implements _$OldBookingCreateRequestModelCopyWith<$Res> {
  __$OldBookingCreateRequestModelCopyWithImpl(this._self, this._then);

  final _OldBookingCreateRequestModel _self;
  final $Res Function(_OldBookingCreateRequestModel) _then;

/// Create a copy of OldBookingCreateRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pickupDate = null,Object? returnDate = null,Object? bookedDate = freezed,Object? clientId = freezed,Object? client = freezed,Object? clientAddress = freezed,Object? staffId = freezed,Object? variants = null,Object? advanceAmount = null,Object? discountAmount = freezed,Object? taxAmount = freezed,Object? accountId = null,Object? deliveryStatus = null,Object? bookingStatus = null,Object? description = freezed,Object? sendInvoice = null,}) {
  return _then(_OldBookingCreateRequestModel(
pickupDate: null == pickupDate ? _self.pickupDate : pickupDate // ignore: cast_nullable_to_non_nullable
as String,returnDate: null == returnDate ? _self.returnDate : returnDate // ignore: cast_nullable_to_non_nullable
as String,bookedDate: freezed == bookedDate ? _self.bookedDate : bookedDate // ignore: cast_nullable_to_non_nullable
as String?,clientId: freezed == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as int?,client: freezed == client ? _self.client : client // ignore: cast_nullable_to_non_nullable
as BookingClientRequestModel?,clientAddress: freezed == clientAddress ? _self.clientAddress : clientAddress // ignore: cast_nullable_to_non_nullable
as String?,staffId: freezed == staffId ? _self.staffId : staffId // ignore: cast_nullable_to_non_nullable
as int?,variants: null == variants ? _self._variants : variants // ignore: cast_nullable_to_non_nullable
as List<BookingVariantRequestModel>,advanceAmount: null == advanceAmount ? _self.advanceAmount : advanceAmount // ignore: cast_nullable_to_non_nullable
as int,discountAmount: freezed == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int?,taxAmount: freezed == taxAmount ? _self.taxAmount : taxAmount // ignore: cast_nullable_to_non_nullable
as int?,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as int,deliveryStatus: null == deliveryStatus ? _self.deliveryStatus : deliveryStatus // ignore: cast_nullable_to_non_nullable
as String,bookingStatus: null == bookingStatus ? _self.bookingStatus : bookingStatus // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,sendInvoice: null == sendInvoice ? _self.sendInvoice : sendInvoice // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of OldBookingCreateRequestModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingClientRequestModelCopyWith<$Res>? get client {
    if (_self.client == null) {
    return null;
  }

  return $BookingClientRequestModelCopyWith<$Res>(_self.client!, (value) {
    return _then(_self.copyWith(client: value));
  });
}
}

// dart format on
