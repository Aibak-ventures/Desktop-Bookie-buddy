// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_create_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BookingCreateRequestModel {

@JsonKey(name: 'pickup_date') String get pickupDate;@JsonKey(name: 'return_date') String get returnDate;@JsonKey(name: 'pickup_time') String? get pickupTime;@JsonKey(name: 'return_time') String? get returnTime;@JsonKey(name: 'cooling_period_end') String? get coolingPeriodEnd;@JsonKey(name: 'cooling_period_type') String? get coolingPeriodType;@JsonKey(name: 'booked_date') String? get bookedDate;@JsonKey(name: 'client_id') int? get clientId;@JsonKey(name: 'client') BookingClientRequestModel? get client;@JsonKey(name: 'client_address') String get clientAddress;@JsonKey(name: 'staff_id') int get staffId;@JsonKey(name: 'variants') List<BookingVariantRequestModel> get variants;@JsonKey(name: 'additional_charges') List<AdditionalChargeRequestModel>? get additionalCharges;@JsonKey(name: 'discount_amount') int get discountAmount;@JsonKey(name: 'advance_amount') int? get advanceAmount;@JsonKey(name: 'payments') List<BookingPaymentRequestModel>? get payments;@JsonKey(name: 'security_amount') int? get securityAmount;@JsonKey(name: 'security_amount_is_paid') bool? get isSecurityPaid;@JsonKey(name: 'security_paid_at') String? get securityPaidAt;@JsonKey(name: 'security_account_id') int? get securityAccountId;@JsonKey(name: 'purchase_mode') String? get purchaseMode;@JsonKey(name: 'delivery_status') String? get deliveryStatus;@JsonKey(name: 'details') BookingOtherDetailsModel? get otherDetails;@JsonKey(name: 'description') String? get description;@JsonKey(name: 'send_invoice') bool get sendInvoice;@JsonKey(name: 'apply_tax') bool? get isTaxApplied;
/// Create a copy of BookingCreateRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingCreateRequestModelCopyWith<BookingCreateRequestModel> get copyWith => _$BookingCreateRequestModelCopyWithImpl<BookingCreateRequestModel>(this as BookingCreateRequestModel, _$identity);

  /// Serializes this BookingCreateRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BookingCreateRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingCreateRequestModel&&(identical(other.pickupDate, _this.pickupDate) || other.pickupDate == _this.pickupDate)&&(identical(other.returnDate, _this.returnDate) || other.returnDate == _this.returnDate)&&(identical(other.pickupTime, _this.pickupTime) || other.pickupTime == _this.pickupTime)&&(identical(other.returnTime, _this.returnTime) || other.returnTime == _this.returnTime)&&(identical(other.coolingPeriodEnd, _this.coolingPeriodEnd) || other.coolingPeriodEnd == _this.coolingPeriodEnd)&&(identical(other.coolingPeriodType, _this.coolingPeriodType) || other.coolingPeriodType == _this.coolingPeriodType)&&(identical(other.bookedDate, _this.bookedDate) || other.bookedDate == _this.bookedDate)&&(identical(other.clientId, _this.clientId) || other.clientId == _this.clientId)&&(identical(other.client, _this.client) || other.client == _this.client)&&(identical(other.clientAddress, _this.clientAddress) || other.clientAddress == _this.clientAddress)&&(identical(other.staffId, _this.staffId) || other.staffId == _this.staffId)&&const DeepCollectionEquality().equals(other.variants, _this.variants)&&const DeepCollectionEquality().equals(other.additionalCharges, _this.additionalCharges)&&(identical(other.discountAmount, _this.discountAmount) || other.discountAmount == _this.discountAmount)&&(identical(other.advanceAmount, _this.advanceAmount) || other.advanceAmount == _this.advanceAmount)&&const DeepCollectionEquality().equals(other.payments, _this.payments)&&(identical(other.securityAmount, _this.securityAmount) || other.securityAmount == _this.securityAmount)&&(identical(other.isSecurityPaid, _this.isSecurityPaid) || other.isSecurityPaid == _this.isSecurityPaid)&&(identical(other.securityPaidAt, _this.securityPaidAt) || other.securityPaidAt == _this.securityPaidAt)&&(identical(other.securityAccountId, _this.securityAccountId) || other.securityAccountId == _this.securityAccountId)&&(identical(other.purchaseMode, _this.purchaseMode) || other.purchaseMode == _this.purchaseMode)&&(identical(other.deliveryStatus, _this.deliveryStatus) || other.deliveryStatus == _this.deliveryStatus)&&(identical(other.otherDetails, _this.otherDetails) || other.otherDetails == _this.otherDetails)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.sendInvoice, _this.sendInvoice) || other.sendInvoice == _this.sendInvoice)&&(identical(other.isTaxApplied, _this.isTaxApplied) || other.isTaxApplied == _this.isTaxApplied));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BookingCreateRequestModel;
  return Object.hashAll([runtimeType,_this.pickupDate,_this.returnDate,_this.pickupTime,_this.returnTime,_this.coolingPeriodEnd,_this.coolingPeriodType,_this.bookedDate,_this.clientId,_this.client,_this.clientAddress,_this.staffId,const DeepCollectionEquality().hash(_this.variants),const DeepCollectionEquality().hash(_this.additionalCharges),_this.discountAmount,_this.advanceAmount,const DeepCollectionEquality().hash(_this.payments),_this.securityAmount,_this.isSecurityPaid,_this.securityPaidAt,_this.securityAccountId,_this.purchaseMode,_this.deliveryStatus,_this.otherDetails,_this.description,_this.sendInvoice,_this.isTaxApplied]);
}

@override
String toString() {
  final _this = this as BookingCreateRequestModel;
  return 'BookingCreateRequestModel(pickupDate: ${_this.pickupDate}, returnDate: ${_this.returnDate}, pickupTime: ${_this.pickupTime}, returnTime: ${_this.returnTime}, coolingPeriodEnd: ${_this.coolingPeriodEnd}, coolingPeriodType: ${_this.coolingPeriodType}, bookedDate: ${_this.bookedDate}, clientId: ${_this.clientId}, client: ${_this.client}, clientAddress: ${_this.clientAddress}, staffId: ${_this.staffId}, variants: ${_this.variants}, additionalCharges: ${_this.additionalCharges}, discountAmount: ${_this.discountAmount}, advanceAmount: ${_this.advanceAmount}, payments: ${_this.payments}, securityAmount: ${_this.securityAmount}, isSecurityPaid: ${_this.isSecurityPaid}, securityPaidAt: ${_this.securityPaidAt}, securityAccountId: ${_this.securityAccountId}, purchaseMode: ${_this.purchaseMode}, deliveryStatus: ${_this.deliveryStatus}, otherDetails: ${_this.otherDetails}, description: ${_this.description}, sendInvoice: ${_this.sendInvoice}, isTaxApplied: ${_this.isTaxApplied})';
}


}

/// @nodoc
abstract mixin class $BookingCreateRequestModelCopyWith<$Res>  {
  factory $BookingCreateRequestModelCopyWith(BookingCreateRequestModel value, $Res Function(BookingCreateRequestModel) _then) = _$BookingCreateRequestModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'pickup_date') String pickupDate,@JsonKey(name: 'return_date') String returnDate,@JsonKey(name: 'pickup_time') String? pickupTime,@JsonKey(name: 'return_time') String? returnTime,@JsonKey(name: 'cooling_period_end') String? coolingPeriodEnd,@JsonKey(name: 'cooling_period_type') String? coolingPeriodType,@JsonKey(name: 'booked_date') String? bookedDate,@JsonKey(name: 'client_id') int? clientId,@JsonKey(name: 'client') BookingClientRequestModel? client,@JsonKey(name: 'client_address') String clientAddress,@JsonKey(name: 'staff_id') int staffId,@JsonKey(name: 'variants') List<BookingVariantRequestModel> variants,@JsonKey(name: 'additional_charges') List<AdditionalChargeRequestModel>? additionalCharges,@JsonKey(name: 'discount_amount') int discountAmount,@JsonKey(name: 'advance_amount') int? advanceAmount,@JsonKey(name: 'payments') List<BookingPaymentRequestModel>? payments,@JsonKey(name: 'security_amount') int? securityAmount,@JsonKey(name: 'security_amount_is_paid') bool? isSecurityPaid,@JsonKey(name: 'security_paid_at') String? securityPaidAt,@JsonKey(name: 'security_account_id') int? securityAccountId,@JsonKey(name: 'purchase_mode') String? purchaseMode,@JsonKey(name: 'delivery_status') String? deliveryStatus,@JsonKey(name: 'details') BookingOtherDetailsModel? otherDetails,@JsonKey(name: 'description') String? description,@JsonKey(name: 'send_invoice') bool sendInvoice,@JsonKey(name: 'apply_tax') bool? isTaxApplied
});


$BookingClientRequestModelCopyWith<$Res>? get client;$BookingOtherDetailsModelCopyWith<$Res>? get otherDetails;

}
/// @nodoc
class _$BookingCreateRequestModelCopyWithImpl<$Res>
    implements $BookingCreateRequestModelCopyWith<$Res> {
  _$BookingCreateRequestModelCopyWithImpl(this._self, this._then);

  final BookingCreateRequestModel _self;
  final $Res Function(BookingCreateRequestModel) _then;

/// Create a copy of BookingCreateRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pickupDate = null,Object? returnDate = null,Object? pickupTime = freezed,Object? returnTime = freezed,Object? coolingPeriodEnd = freezed,Object? coolingPeriodType = freezed,Object? bookedDate = freezed,Object? clientId = freezed,Object? client = freezed,Object? clientAddress = null,Object? staffId = null,Object? variants = null,Object? additionalCharges = freezed,Object? discountAmount = null,Object? advanceAmount = freezed,Object? payments = freezed,Object? securityAmount = freezed,Object? isSecurityPaid = freezed,Object? securityPaidAt = freezed,Object? securityAccountId = freezed,Object? purchaseMode = freezed,Object? deliveryStatus = freezed,Object? otherDetails = freezed,Object? description = freezed,Object? sendInvoice = null,Object? isTaxApplied = freezed,}) {
  return _then(BookingCreateRequestModel(
pickupDate: null == pickupDate ? _self.pickupDate : pickupDate // ignore: cast_nullable_to_non_nullable
as String,returnDate: null == returnDate ? _self.returnDate : returnDate // ignore: cast_nullable_to_non_nullable
as String,pickupTime: freezed == pickupTime ? _self.pickupTime : pickupTime // ignore: cast_nullable_to_non_nullable
as String?,returnTime: freezed == returnTime ? _self.returnTime : returnTime // ignore: cast_nullable_to_non_nullable
as String?,coolingPeriodEnd: freezed == coolingPeriodEnd ? _self.coolingPeriodEnd : coolingPeriodEnd // ignore: cast_nullable_to_non_nullable
as String?,coolingPeriodType: freezed == coolingPeriodType ? _self.coolingPeriodType : coolingPeriodType // ignore: cast_nullable_to_non_nullable
as String?,bookedDate: freezed == bookedDate ? _self.bookedDate : bookedDate // ignore: cast_nullable_to_non_nullable
as String?,clientId: freezed == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as int?,client: freezed == client ? _self.client : client // ignore: cast_nullable_to_non_nullable
as BookingClientRequestModel?,clientAddress: null == clientAddress ? _self.clientAddress : clientAddress // ignore: cast_nullable_to_non_nullable
as String,staffId: null == staffId ? _self.staffId : staffId // ignore: cast_nullable_to_non_nullable
as int,variants: null == variants ? _self.variants : variants // ignore: cast_nullable_to_non_nullable
as List<BookingVariantRequestModel>,additionalCharges: freezed == additionalCharges ? _self.additionalCharges : additionalCharges // ignore: cast_nullable_to_non_nullable
as List<AdditionalChargeRequestModel>?,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int,advanceAmount: freezed == advanceAmount ? _self.advanceAmount : advanceAmount // ignore: cast_nullable_to_non_nullable
as int?,payments: freezed == payments ? _self.payments : payments // ignore: cast_nullable_to_non_nullable
as List<BookingPaymentRequestModel>?,securityAmount: freezed == securityAmount ? _self.securityAmount : securityAmount // ignore: cast_nullable_to_non_nullable
as int?,isSecurityPaid: freezed == isSecurityPaid ? _self.isSecurityPaid : isSecurityPaid // ignore: cast_nullable_to_non_nullable
as bool?,securityPaidAt: freezed == securityPaidAt ? _self.securityPaidAt : securityPaidAt // ignore: cast_nullable_to_non_nullable
as String?,securityAccountId: freezed == securityAccountId ? _self.securityAccountId : securityAccountId // ignore: cast_nullable_to_non_nullable
as int?,purchaseMode: freezed == purchaseMode ? _self.purchaseMode : purchaseMode // ignore: cast_nullable_to_non_nullable
as String?,deliveryStatus: freezed == deliveryStatus ? _self.deliveryStatus : deliveryStatus // ignore: cast_nullable_to_non_nullable
as String?,otherDetails: freezed == otherDetails ? _self.otherDetails : otherDetails // ignore: cast_nullable_to_non_nullable
as BookingOtherDetailsModel?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,sendInvoice: null == sendInvoice ? _self.sendInvoice : sendInvoice // ignore: cast_nullable_to_non_nullable
as bool,isTaxApplied: freezed == isTaxApplied ? _self.isTaxApplied : isTaxApplied // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}
/// Create a copy of BookingCreateRequestModel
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
}/// Create a copy of BookingCreateRequestModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingOtherDetailsModelCopyWith<$Res>? get otherDetails {
    if (_self.otherDetails == null) {
    return null;
  }

  return $BookingOtherDetailsModelCopyWith<$Res>(_self.otherDetails!, (value) {
    return _then(_self.copyWith(otherDetails: value));
  });
}
}


/// Adds pattern-matching-related methods to [BookingCreateRequestModel].
extension BookingCreateRequestModelPatterns on BookingCreateRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingCreateRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingCreateRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingCreateRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _BookingCreateRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingCreateRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _BookingCreateRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'pickup_date')  String pickupDate, @JsonKey(name: 'return_date')  String returnDate, @JsonKey(name: 'pickup_time')  String? pickupTime, @JsonKey(name: 'return_time')  String? returnTime, @JsonKey(name: 'cooling_period_end')  String? coolingPeriodEnd, @JsonKey(name: 'cooling_period_type')  String? coolingPeriodType, @JsonKey(name: 'booked_date')  String? bookedDate, @JsonKey(name: 'client_id')  int? clientId, @JsonKey(name: 'client')  BookingClientRequestModel? client, @JsonKey(name: 'client_address')  String clientAddress, @JsonKey(name: 'staff_id')  int staffId, @JsonKey(name: 'variants')  List<BookingVariantRequestModel> variants, @JsonKey(name: 'additional_charges')  List<AdditionalChargeRequestModel>? additionalCharges, @JsonKey(name: 'discount_amount')  int discountAmount, @JsonKey(name: 'advance_amount')  int? advanceAmount, @JsonKey(name: 'payments')  List<BookingPaymentRequestModel>? payments, @JsonKey(name: 'security_amount')  int? securityAmount, @JsonKey(name: 'security_amount_is_paid')  bool? isSecurityPaid, @JsonKey(name: 'security_paid_at')  String? securityPaidAt, @JsonKey(name: 'security_account_id')  int? securityAccountId, @JsonKey(name: 'purchase_mode')  String? purchaseMode, @JsonKey(name: 'delivery_status')  String? deliveryStatus, @JsonKey(name: 'details')  BookingOtherDetailsModel? otherDetails, @JsonKey(name: 'description')  String? description, @JsonKey(name: 'send_invoice')  bool sendInvoice, @JsonKey(name: 'apply_tax')  bool? isTaxApplied)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingCreateRequestModel() when $default != null:
return $default(_that.pickupDate,_that.returnDate,_that.pickupTime,_that.returnTime,_that.coolingPeriodEnd,_that.coolingPeriodType,_that.bookedDate,_that.clientId,_that.client,_that.clientAddress,_that.staffId,_that.variants,_that.additionalCharges,_that.discountAmount,_that.advanceAmount,_that.payments,_that.securityAmount,_that.isSecurityPaid,_that.securityPaidAt,_that.securityAccountId,_that.purchaseMode,_that.deliveryStatus,_that.otherDetails,_that.description,_that.sendInvoice,_that.isTaxApplied);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'pickup_date')  String pickupDate, @JsonKey(name: 'return_date')  String returnDate, @JsonKey(name: 'pickup_time')  String? pickupTime, @JsonKey(name: 'return_time')  String? returnTime, @JsonKey(name: 'cooling_period_end')  String? coolingPeriodEnd, @JsonKey(name: 'cooling_period_type')  String? coolingPeriodType, @JsonKey(name: 'booked_date')  String? bookedDate, @JsonKey(name: 'client_id')  int? clientId, @JsonKey(name: 'client')  BookingClientRequestModel? client, @JsonKey(name: 'client_address')  String clientAddress, @JsonKey(name: 'staff_id')  int staffId, @JsonKey(name: 'variants')  List<BookingVariantRequestModel> variants, @JsonKey(name: 'additional_charges')  List<AdditionalChargeRequestModel>? additionalCharges, @JsonKey(name: 'discount_amount')  int discountAmount, @JsonKey(name: 'advance_amount')  int? advanceAmount, @JsonKey(name: 'payments')  List<BookingPaymentRequestModel>? payments, @JsonKey(name: 'security_amount')  int? securityAmount, @JsonKey(name: 'security_amount_is_paid')  bool? isSecurityPaid, @JsonKey(name: 'security_paid_at')  String? securityPaidAt, @JsonKey(name: 'security_account_id')  int? securityAccountId, @JsonKey(name: 'purchase_mode')  String? purchaseMode, @JsonKey(name: 'delivery_status')  String? deliveryStatus, @JsonKey(name: 'details')  BookingOtherDetailsModel? otherDetails, @JsonKey(name: 'description')  String? description, @JsonKey(name: 'send_invoice')  bool sendInvoice, @JsonKey(name: 'apply_tax')  bool? isTaxApplied)  $default,) {final _that = this;
switch (_that) {
case _BookingCreateRequestModel():
return $default(_that.pickupDate,_that.returnDate,_that.pickupTime,_that.returnTime,_that.coolingPeriodEnd,_that.coolingPeriodType,_that.bookedDate,_that.clientId,_that.client,_that.clientAddress,_that.staffId,_that.variants,_that.additionalCharges,_that.discountAmount,_that.advanceAmount,_that.payments,_that.securityAmount,_that.isSecurityPaid,_that.securityPaidAt,_that.securityAccountId,_that.purchaseMode,_that.deliveryStatus,_that.otherDetails,_that.description,_that.sendInvoice,_that.isTaxApplied);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'pickup_date')  String pickupDate, @JsonKey(name: 'return_date')  String returnDate, @JsonKey(name: 'pickup_time')  String? pickupTime, @JsonKey(name: 'return_time')  String? returnTime, @JsonKey(name: 'cooling_period_end')  String? coolingPeriodEnd, @JsonKey(name: 'cooling_period_type')  String? coolingPeriodType, @JsonKey(name: 'booked_date')  String? bookedDate, @JsonKey(name: 'client_id')  int? clientId, @JsonKey(name: 'client')  BookingClientRequestModel? client, @JsonKey(name: 'client_address')  String clientAddress, @JsonKey(name: 'staff_id')  int staffId, @JsonKey(name: 'variants')  List<BookingVariantRequestModel> variants, @JsonKey(name: 'additional_charges')  List<AdditionalChargeRequestModel>? additionalCharges, @JsonKey(name: 'discount_amount')  int discountAmount, @JsonKey(name: 'advance_amount')  int? advanceAmount, @JsonKey(name: 'payments')  List<BookingPaymentRequestModel>? payments, @JsonKey(name: 'security_amount')  int? securityAmount, @JsonKey(name: 'security_amount_is_paid')  bool? isSecurityPaid, @JsonKey(name: 'security_paid_at')  String? securityPaidAt, @JsonKey(name: 'security_account_id')  int? securityAccountId, @JsonKey(name: 'purchase_mode')  String? purchaseMode, @JsonKey(name: 'delivery_status')  String? deliveryStatus, @JsonKey(name: 'details')  BookingOtherDetailsModel? otherDetails, @JsonKey(name: 'description')  String? description, @JsonKey(name: 'send_invoice')  bool sendInvoice, @JsonKey(name: 'apply_tax')  bool? isTaxApplied)?  $default,) {final _that = this;
switch (_that) {
case _BookingCreateRequestModel() when $default != null:
return $default(_that.pickupDate,_that.returnDate,_that.pickupTime,_that.returnTime,_that.coolingPeriodEnd,_that.coolingPeriodType,_that.bookedDate,_that.clientId,_that.client,_that.clientAddress,_that.staffId,_that.variants,_that.additionalCharges,_that.discountAmount,_that.advanceAmount,_that.payments,_that.securityAmount,_that.isSecurityPaid,_that.securityPaidAt,_that.securityAccountId,_that.purchaseMode,_that.deliveryStatus,_that.otherDetails,_that.description,_that.sendInvoice,_that.isTaxApplied);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(includeIfNull: false, explicitToJson: true)
class _BookingCreateRequestModel implements BookingCreateRequestModel {
  const _BookingCreateRequestModel({@JsonKey(name: 'pickup_date') required this.pickupDate, @JsonKey(name: 'return_date') required this.returnDate, @JsonKey(name: 'pickup_time') this.pickupTime, @JsonKey(name: 'return_time') this.returnTime, @JsonKey(name: 'cooling_period_end') this.coolingPeriodEnd, @JsonKey(name: 'cooling_period_type') this.coolingPeriodType, @JsonKey(name: 'booked_date') this.bookedDate, @JsonKey(name: 'client_id') this.clientId, @JsonKey(name: 'client') this.client, @JsonKey(name: 'client_address') this.clientAddress = '', @JsonKey(name: 'staff_id') required this.staffId, @JsonKey(name: 'variants') required  List<BookingVariantRequestModel> variants, @JsonKey(name: 'additional_charges')  List<AdditionalChargeRequestModel>? additionalCharges, @JsonKey(name: 'discount_amount') required this.discountAmount, @JsonKey(name: 'advance_amount') this.advanceAmount, @JsonKey(name: 'payments')  List<BookingPaymentRequestModel>? payments, @JsonKey(name: 'security_amount') this.securityAmount, @JsonKey(name: 'security_amount_is_paid') this.isSecurityPaid, @JsonKey(name: 'security_paid_at') this.securityPaidAt, @JsonKey(name: 'security_account_id') this.securityAccountId, @JsonKey(name: 'purchase_mode') this.purchaseMode, @JsonKey(name: 'delivery_status') this.deliveryStatus, @JsonKey(name: 'details') this.otherDetails, @JsonKey(name: 'description') this.description, @JsonKey(name: 'send_invoice') this.sendInvoice = false, @JsonKey(name: 'apply_tax') this.isTaxApplied}): _variants = variants,_additionalCharges = additionalCharges,_payments = payments;
  factory _BookingCreateRequestModel.fromJson(Map<String, dynamic> json) => _$BookingCreateRequestModelFromJson(json);

@override@JsonKey(name: 'pickup_date') final  String pickupDate;
@override@JsonKey(name: 'return_date') final  String returnDate;
@override@JsonKey(name: 'pickup_time') final  String? pickupTime;
@override@JsonKey(name: 'return_time') final  String? returnTime;
@override@JsonKey(name: 'cooling_period_end') final  String? coolingPeriodEnd;
@override@JsonKey(name: 'cooling_period_type') final  String? coolingPeriodType;
@override@JsonKey(name: 'booked_date') final  String? bookedDate;
@override@JsonKey(name: 'client_id') final  int? clientId;
@override@JsonKey(name: 'client') final  BookingClientRequestModel? client;
@override@JsonKey(name: 'client_address') final  String clientAddress;
@override@JsonKey(name: 'staff_id') final  int staffId;
 final  List<BookingVariantRequestModel> _variants;
@override@JsonKey(name: 'variants') List<BookingVariantRequestModel> get variants {
  if (_variants is EqualUnmodifiableListView) return _variants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_variants);
}

 final  List<AdditionalChargeRequestModel>? _additionalCharges;
@override@JsonKey(name: 'additional_charges') List<AdditionalChargeRequestModel>? get additionalCharges {
  final value = _additionalCharges;
  if (value == null) return null;
  if (_additionalCharges is EqualUnmodifiableListView) return _additionalCharges;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'discount_amount') final  int discountAmount;
@override@JsonKey(name: 'advance_amount') final  int? advanceAmount;
 final  List<BookingPaymentRequestModel>? _payments;
@override@JsonKey(name: 'payments') List<BookingPaymentRequestModel>? get payments {
  final value = _payments;
  if (value == null) return null;
  if (_payments is EqualUnmodifiableListView) return _payments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'security_amount') final  int? securityAmount;
@override@JsonKey(name: 'security_amount_is_paid') final  bool? isSecurityPaid;
@override@JsonKey(name: 'security_paid_at') final  String? securityPaidAt;
@override@JsonKey(name: 'security_account_id') final  int? securityAccountId;
@override@JsonKey(name: 'purchase_mode') final  String? purchaseMode;
@override@JsonKey(name: 'delivery_status') final  String? deliveryStatus;
@override@JsonKey(name: 'details') final  BookingOtherDetailsModel? otherDetails;
@override@JsonKey(name: 'description') final  String? description;
@override@JsonKey(name: 'send_invoice') final  bool sendInvoice;
@override@JsonKey(name: 'apply_tax') final  bool? isTaxApplied;

/// Create a copy of BookingCreateRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingCreateRequestModelCopyWith<_BookingCreateRequestModel> get copyWith => __$BookingCreateRequestModelCopyWithImpl<_BookingCreateRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingCreateRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingCreateRequestModel&&(identical(other.pickupDate, pickupDate) || other.pickupDate == pickupDate)&&(identical(other.returnDate, returnDate) || other.returnDate == returnDate)&&(identical(other.pickupTime, pickupTime) || other.pickupTime == pickupTime)&&(identical(other.returnTime, returnTime) || other.returnTime == returnTime)&&(identical(other.coolingPeriodEnd, coolingPeriodEnd) || other.coolingPeriodEnd == coolingPeriodEnd)&&(identical(other.coolingPeriodType, coolingPeriodType) || other.coolingPeriodType == coolingPeriodType)&&(identical(other.bookedDate, bookedDate) || other.bookedDate == bookedDate)&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.client, client) || other.client == client)&&(identical(other.clientAddress, clientAddress) || other.clientAddress == clientAddress)&&(identical(other.staffId, staffId) || other.staffId == staffId)&&const DeepCollectionEquality().equals(other.variants, _variants)&&const DeepCollectionEquality().equals(other.additionalCharges, _additionalCharges)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.advanceAmount, advanceAmount) || other.advanceAmount == advanceAmount)&&const DeepCollectionEquality().equals(other.payments, _payments)&&(identical(other.securityAmount, securityAmount) || other.securityAmount == securityAmount)&&(identical(other.isSecurityPaid, isSecurityPaid) || other.isSecurityPaid == isSecurityPaid)&&(identical(other.securityPaidAt, securityPaidAt) || other.securityPaidAt == securityPaidAt)&&(identical(other.securityAccountId, securityAccountId) || other.securityAccountId == securityAccountId)&&(identical(other.purchaseMode, purchaseMode) || other.purchaseMode == purchaseMode)&&(identical(other.deliveryStatus, deliveryStatus) || other.deliveryStatus == deliveryStatus)&&(identical(other.otherDetails, otherDetails) || other.otherDetails == otherDetails)&&(identical(other.description, description) || other.description == description)&&(identical(other.sendInvoice, sendInvoice) || other.sendInvoice == sendInvoice)&&(identical(other.isTaxApplied, isTaxApplied) || other.isTaxApplied == isTaxApplied));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,pickupDate,returnDate,pickupTime,returnTime,coolingPeriodEnd,coolingPeriodType,bookedDate,clientId,client,clientAddress,staffId,const DeepCollectionEquality().hash(_variants),const DeepCollectionEquality().hash(_additionalCharges),discountAmount,advanceAmount,const DeepCollectionEquality().hash(_payments),securityAmount,isSecurityPaid,securityPaidAt,securityAccountId,purchaseMode,deliveryStatus,otherDetails,description,sendInvoice,isTaxApplied]);
}

@override
String toString() {
    return 'BookingCreateRequestModel(pickupDate: $pickupDate, returnDate: $returnDate, pickupTime: $pickupTime, returnTime: $returnTime, coolingPeriodEnd: $coolingPeriodEnd, coolingPeriodType: $coolingPeriodType, bookedDate: $bookedDate, clientId: $clientId, client: $client, clientAddress: $clientAddress, staffId: $staffId, variants: $variants, additionalCharges: $additionalCharges, discountAmount: $discountAmount, advanceAmount: $advanceAmount, payments: $payments, securityAmount: $securityAmount, isSecurityPaid: $isSecurityPaid, securityPaidAt: $securityPaidAt, securityAccountId: $securityAccountId, purchaseMode: $purchaseMode, deliveryStatus: $deliveryStatus, otherDetails: $otherDetails, description: $description, sendInvoice: $sendInvoice, isTaxApplied: $isTaxApplied)';
}


}

/// @nodoc
abstract mixin class _$BookingCreateRequestModelCopyWith<$Res> implements $BookingCreateRequestModelCopyWith<$Res> {
  factory _$BookingCreateRequestModelCopyWith(_BookingCreateRequestModel value, $Res Function(_BookingCreateRequestModel) _then) = __$BookingCreateRequestModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'pickup_date') String pickupDate,@JsonKey(name: 'return_date') String returnDate,@JsonKey(name: 'pickup_time') String? pickupTime,@JsonKey(name: 'return_time') String? returnTime,@JsonKey(name: 'cooling_period_end') String? coolingPeriodEnd,@JsonKey(name: 'cooling_period_type') String? coolingPeriodType,@JsonKey(name: 'booked_date') String? bookedDate,@JsonKey(name: 'client_id') int? clientId,@JsonKey(name: 'client') BookingClientRequestModel? client,@JsonKey(name: 'client_address') String clientAddress,@JsonKey(name: 'staff_id') int staffId,@JsonKey(name: 'variants') List<BookingVariantRequestModel> variants,@JsonKey(name: 'additional_charges') List<AdditionalChargeRequestModel>? additionalCharges,@JsonKey(name: 'discount_amount') int discountAmount,@JsonKey(name: 'advance_amount') int? advanceAmount,@JsonKey(name: 'payments') List<BookingPaymentRequestModel>? payments,@JsonKey(name: 'security_amount') int? securityAmount,@JsonKey(name: 'security_amount_is_paid') bool? isSecurityPaid,@JsonKey(name: 'security_paid_at') String? securityPaidAt,@JsonKey(name: 'security_account_id') int? securityAccountId,@JsonKey(name: 'purchase_mode') String? purchaseMode,@JsonKey(name: 'delivery_status') String? deliveryStatus,@JsonKey(name: 'details') BookingOtherDetailsModel? otherDetails,@JsonKey(name: 'description') String? description,@JsonKey(name: 'send_invoice') bool sendInvoice,@JsonKey(name: 'apply_tax') bool? isTaxApplied
});


@override $BookingClientRequestModelCopyWith<$Res>? get client;@override $BookingOtherDetailsModelCopyWith<$Res>? get otherDetails;

}
/// @nodoc
class __$BookingCreateRequestModelCopyWithImpl<$Res>
    implements _$BookingCreateRequestModelCopyWith<$Res> {
  __$BookingCreateRequestModelCopyWithImpl(this._self, this._then);

  final _BookingCreateRequestModel _self;
  final $Res Function(_BookingCreateRequestModel) _then;

/// Create a copy of BookingCreateRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pickupDate = null,Object? returnDate = null,Object? pickupTime = freezed,Object? returnTime = freezed,Object? coolingPeriodEnd = freezed,Object? coolingPeriodType = freezed,Object? bookedDate = freezed,Object? clientId = freezed,Object? client = freezed,Object? clientAddress = null,Object? staffId = null,Object? variants = null,Object? additionalCharges = freezed,Object? discountAmount = null,Object? advanceAmount = freezed,Object? payments = freezed,Object? securityAmount = freezed,Object? isSecurityPaid = freezed,Object? securityPaidAt = freezed,Object? securityAccountId = freezed,Object? purchaseMode = freezed,Object? deliveryStatus = freezed,Object? otherDetails = freezed,Object? description = freezed,Object? sendInvoice = null,Object? isTaxApplied = freezed,}) {
  return _then(_BookingCreateRequestModel(
pickupDate: null == pickupDate ? _self.pickupDate : pickupDate // ignore: cast_nullable_to_non_nullable
as String,returnDate: null == returnDate ? _self.returnDate : returnDate // ignore: cast_nullable_to_non_nullable
as String,pickupTime: freezed == pickupTime ? _self.pickupTime : pickupTime // ignore: cast_nullable_to_non_nullable
as String?,returnTime: freezed == returnTime ? _self.returnTime : returnTime // ignore: cast_nullable_to_non_nullable
as String?,coolingPeriodEnd: freezed == coolingPeriodEnd ? _self.coolingPeriodEnd : coolingPeriodEnd // ignore: cast_nullable_to_non_nullable
as String?,coolingPeriodType: freezed == coolingPeriodType ? _self.coolingPeriodType : coolingPeriodType // ignore: cast_nullable_to_non_nullable
as String?,bookedDate: freezed == bookedDate ? _self.bookedDate : bookedDate // ignore: cast_nullable_to_non_nullable
as String?,clientId: freezed == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as int?,client: freezed == client ? _self.client : client // ignore: cast_nullable_to_non_nullable
as BookingClientRequestModel?,clientAddress: null == clientAddress ? _self.clientAddress : clientAddress // ignore: cast_nullable_to_non_nullable
as String,staffId: null == staffId ? _self.staffId : staffId // ignore: cast_nullable_to_non_nullable
as int,variants: null == variants ? _self._variants : variants // ignore: cast_nullable_to_non_nullable
as List<BookingVariantRequestModel>,additionalCharges: freezed == additionalCharges ? _self._additionalCharges : additionalCharges // ignore: cast_nullable_to_non_nullable
as List<AdditionalChargeRequestModel>?,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int,advanceAmount: freezed == advanceAmount ? _self.advanceAmount : advanceAmount // ignore: cast_nullable_to_non_nullable
as int?,payments: freezed == payments ? _self._payments : payments // ignore: cast_nullable_to_non_nullable
as List<BookingPaymentRequestModel>?,securityAmount: freezed == securityAmount ? _self.securityAmount : securityAmount // ignore: cast_nullable_to_non_nullable
as int?,isSecurityPaid: freezed == isSecurityPaid ? _self.isSecurityPaid : isSecurityPaid // ignore: cast_nullable_to_non_nullable
as bool?,securityPaidAt: freezed == securityPaidAt ? _self.securityPaidAt : securityPaidAt // ignore: cast_nullable_to_non_nullable
as String?,securityAccountId: freezed == securityAccountId ? _self.securityAccountId : securityAccountId // ignore: cast_nullable_to_non_nullable
as int?,purchaseMode: freezed == purchaseMode ? _self.purchaseMode : purchaseMode // ignore: cast_nullable_to_non_nullable
as String?,deliveryStatus: freezed == deliveryStatus ? _self.deliveryStatus : deliveryStatus // ignore: cast_nullable_to_non_nullable
as String?,otherDetails: freezed == otherDetails ? _self.otherDetails : otherDetails // ignore: cast_nullable_to_non_nullable
as BookingOtherDetailsModel?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,sendInvoice: null == sendInvoice ? _self.sendInvoice : sendInvoice // ignore: cast_nullable_to_non_nullable
as bool,isTaxApplied: freezed == isTaxApplied ? _self.isTaxApplied : isTaxApplied // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

/// Create a copy of BookingCreateRequestModel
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
}/// Create a copy of BookingCreateRequestModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingOtherDetailsModelCopyWith<$Res>? get otherDetails {
    if (_self.otherDetails == null) {
    return null;
  }

  return $BookingOtherDetailsModelCopyWith<$Res>(_self.otherDetails!, (value) {
    return _then(_self.copyWith(otherDetails: value));
  });
}
}

// dart format on
