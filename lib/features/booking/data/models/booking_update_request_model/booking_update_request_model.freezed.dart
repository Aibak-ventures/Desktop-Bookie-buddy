// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_update_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BookingUpdateRequestModel {

@JsonKey(name: 'pickup_date') String? get pickupDate;@JsonKey(name: 'return_date') String? get returnDate;@JsonKey(name: 'pickup_time') String? get pickupTime;@JsonKey(name: 'return_time') String? get returnTime;@JsonKey(name: 'cooling_period_end') String? get coolingPeriodEnd;@JsonKey(name: 'cooling_period_type') String? get coolingPeriodType;@JsonKey(name: 'client') BookingClientRequestModel? get client;@JsonKey(name: 'client_address') String? get clientAddress;@JsonKey(name: 'staff_id') int? get staffId;@JsonKey(name: 'security_amount') int? get securityAmount;@JsonKey(name: 'security_amount_is_paid') bool? get isSecurityPaid;@JsonKey(name: 'security_paid_at') String? get securityPaidAt;@JsonKey(name: 'discount_amount') int? get discountAmount;@JsonKey(name: 'security_account_id') int? get securityAccountId;@JsonKey(name: 'variants') List<BookingVariantRequestModel>? get variants;@JsonKey(name: 'additional_charges') List<AdditionalChargeRequestModel>? get additionalCharges;@JsonKey(name: 'purchase_mode') String? get purchaseMode;@JsonKey(name: 'delivery_status') String? get deliveryStatus;@JsonKey(name: 'description') String? get description;@JsonKey(name: 'send_invoice') bool? get sendInvoice;
/// Create a copy of BookingUpdateRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingUpdateRequestModelCopyWith<BookingUpdateRequestModel> get copyWith => _$BookingUpdateRequestModelCopyWithImpl<BookingUpdateRequestModel>(this as BookingUpdateRequestModel, _$identity);

  /// Serializes this BookingUpdateRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BookingUpdateRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingUpdateRequestModel&&(identical(other.pickupDate, _this.pickupDate) || other.pickupDate == _this.pickupDate)&&(identical(other.returnDate, _this.returnDate) || other.returnDate == _this.returnDate)&&(identical(other.pickupTime, _this.pickupTime) || other.pickupTime == _this.pickupTime)&&(identical(other.returnTime, _this.returnTime) || other.returnTime == _this.returnTime)&&(identical(other.coolingPeriodEnd, _this.coolingPeriodEnd) || other.coolingPeriodEnd == _this.coolingPeriodEnd)&&(identical(other.coolingPeriodType, _this.coolingPeriodType) || other.coolingPeriodType == _this.coolingPeriodType)&&(identical(other.client, _this.client) || other.client == _this.client)&&(identical(other.clientAddress, _this.clientAddress) || other.clientAddress == _this.clientAddress)&&(identical(other.staffId, _this.staffId) || other.staffId == _this.staffId)&&(identical(other.securityAmount, _this.securityAmount) || other.securityAmount == _this.securityAmount)&&(identical(other.isSecurityPaid, _this.isSecurityPaid) || other.isSecurityPaid == _this.isSecurityPaid)&&(identical(other.securityPaidAt, _this.securityPaidAt) || other.securityPaidAt == _this.securityPaidAt)&&(identical(other.discountAmount, _this.discountAmount) || other.discountAmount == _this.discountAmount)&&(identical(other.securityAccountId, _this.securityAccountId) || other.securityAccountId == _this.securityAccountId)&&const DeepCollectionEquality().equals(other.variants, _this.variants)&&const DeepCollectionEquality().equals(other.additionalCharges, _this.additionalCharges)&&(identical(other.purchaseMode, _this.purchaseMode) || other.purchaseMode == _this.purchaseMode)&&(identical(other.deliveryStatus, _this.deliveryStatus) || other.deliveryStatus == _this.deliveryStatus)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.sendInvoice, _this.sendInvoice) || other.sendInvoice == _this.sendInvoice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BookingUpdateRequestModel;
  return Object.hashAll([runtimeType,_this.pickupDate,_this.returnDate,_this.pickupTime,_this.returnTime,_this.coolingPeriodEnd,_this.coolingPeriodType,_this.client,_this.clientAddress,_this.staffId,_this.securityAmount,_this.isSecurityPaid,_this.securityPaidAt,_this.discountAmount,_this.securityAccountId,const DeepCollectionEquality().hash(_this.variants),const DeepCollectionEquality().hash(_this.additionalCharges),_this.purchaseMode,_this.deliveryStatus,_this.description,_this.sendInvoice]);
}

@override
String toString() {
  final _this = this as BookingUpdateRequestModel;
  return 'BookingUpdateRequestModel(pickupDate: ${_this.pickupDate}, returnDate: ${_this.returnDate}, pickupTime: ${_this.pickupTime}, returnTime: ${_this.returnTime}, coolingPeriodEnd: ${_this.coolingPeriodEnd}, coolingPeriodType: ${_this.coolingPeriodType}, client: ${_this.client}, clientAddress: ${_this.clientAddress}, staffId: ${_this.staffId}, securityAmount: ${_this.securityAmount}, isSecurityPaid: ${_this.isSecurityPaid}, securityPaidAt: ${_this.securityPaidAt}, discountAmount: ${_this.discountAmount}, securityAccountId: ${_this.securityAccountId}, variants: ${_this.variants}, additionalCharges: ${_this.additionalCharges}, purchaseMode: ${_this.purchaseMode}, deliveryStatus: ${_this.deliveryStatus}, description: ${_this.description}, sendInvoice: ${_this.sendInvoice})';
}


}

/// @nodoc
abstract mixin class $BookingUpdateRequestModelCopyWith<$Res>  {
  factory $BookingUpdateRequestModelCopyWith(BookingUpdateRequestModel value, $Res Function(BookingUpdateRequestModel) _then) = _$BookingUpdateRequestModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'pickup_date') String? pickupDate,@JsonKey(name: 'return_date') String? returnDate,@JsonKey(name: 'pickup_time') String? pickupTime,@JsonKey(name: 'return_time') String? returnTime,@JsonKey(name: 'cooling_period_end') String? coolingPeriodEnd,@JsonKey(name: 'cooling_period_type') String? coolingPeriodType,@JsonKey(name: 'client') BookingClientRequestModel? client,@JsonKey(name: 'client_address') String? clientAddress,@JsonKey(name: 'staff_id') int? staffId,@JsonKey(name: 'security_amount') int? securityAmount,@JsonKey(name: 'security_amount_is_paid') bool? isSecurityPaid,@JsonKey(name: 'security_paid_at') String? securityPaidAt,@JsonKey(name: 'discount_amount') int? discountAmount,@JsonKey(name: 'security_account_id') int? securityAccountId,@JsonKey(name: 'variants') List<BookingVariantRequestModel>? variants,@JsonKey(name: 'additional_charges') List<AdditionalChargeRequestModel>? additionalCharges,@JsonKey(name: 'purchase_mode') String? purchaseMode,@JsonKey(name: 'delivery_status') String? deliveryStatus,@JsonKey(name: 'description') String? description,@JsonKey(name: 'send_invoice') bool? sendInvoice
});


$BookingClientRequestModelCopyWith<$Res>? get client;

}
/// @nodoc
class _$BookingUpdateRequestModelCopyWithImpl<$Res>
    implements $BookingUpdateRequestModelCopyWith<$Res> {
  _$BookingUpdateRequestModelCopyWithImpl(this._self, this._then);

  final BookingUpdateRequestModel _self;
  final $Res Function(BookingUpdateRequestModel) _then;

/// Create a copy of BookingUpdateRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pickupDate = freezed,Object? returnDate = freezed,Object? pickupTime = freezed,Object? returnTime = freezed,Object? coolingPeriodEnd = freezed,Object? coolingPeriodType = freezed,Object? client = freezed,Object? clientAddress = freezed,Object? staffId = freezed,Object? securityAmount = freezed,Object? isSecurityPaid = freezed,Object? securityPaidAt = freezed,Object? discountAmount = freezed,Object? securityAccountId = freezed,Object? variants = freezed,Object? additionalCharges = freezed,Object? purchaseMode = freezed,Object? deliveryStatus = freezed,Object? description = freezed,Object? sendInvoice = freezed,}) {
  return _then(BookingUpdateRequestModel(
pickupDate: freezed == pickupDate ? _self.pickupDate : pickupDate // ignore: cast_nullable_to_non_nullable
as String?,returnDate: freezed == returnDate ? _self.returnDate : returnDate // ignore: cast_nullable_to_non_nullable
as String?,pickupTime: freezed == pickupTime ? _self.pickupTime : pickupTime // ignore: cast_nullable_to_non_nullable
as String?,returnTime: freezed == returnTime ? _self.returnTime : returnTime // ignore: cast_nullable_to_non_nullable
as String?,coolingPeriodEnd: freezed == coolingPeriodEnd ? _self.coolingPeriodEnd : coolingPeriodEnd // ignore: cast_nullable_to_non_nullable
as String?,coolingPeriodType: freezed == coolingPeriodType ? _self.coolingPeriodType : coolingPeriodType // ignore: cast_nullable_to_non_nullable
as String?,client: freezed == client ? _self.client : client // ignore: cast_nullable_to_non_nullable
as BookingClientRequestModel?,clientAddress: freezed == clientAddress ? _self.clientAddress : clientAddress // ignore: cast_nullable_to_non_nullable
as String?,staffId: freezed == staffId ? _self.staffId : staffId // ignore: cast_nullable_to_non_nullable
as int?,securityAmount: freezed == securityAmount ? _self.securityAmount : securityAmount // ignore: cast_nullable_to_non_nullable
as int?,isSecurityPaid: freezed == isSecurityPaid ? _self.isSecurityPaid : isSecurityPaid // ignore: cast_nullable_to_non_nullable
as bool?,securityPaidAt: freezed == securityPaidAt ? _self.securityPaidAt : securityPaidAt // ignore: cast_nullable_to_non_nullable
as String?,discountAmount: freezed == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int?,securityAccountId: freezed == securityAccountId ? _self.securityAccountId : securityAccountId // ignore: cast_nullable_to_non_nullable
as int?,variants: freezed == variants ? _self.variants : variants // ignore: cast_nullable_to_non_nullable
as List<BookingVariantRequestModel>?,additionalCharges: freezed == additionalCharges ? _self.additionalCharges : additionalCharges // ignore: cast_nullable_to_non_nullable
as List<AdditionalChargeRequestModel>?,purchaseMode: freezed == purchaseMode ? _self.purchaseMode : purchaseMode // ignore: cast_nullable_to_non_nullable
as String?,deliveryStatus: freezed == deliveryStatus ? _self.deliveryStatus : deliveryStatus // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,sendInvoice: freezed == sendInvoice ? _self.sendInvoice : sendInvoice // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}
/// Create a copy of BookingUpdateRequestModel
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


/// Adds pattern-matching-related methods to [BookingUpdateRequestModel].
extension BookingUpdateRequestModelPatterns on BookingUpdateRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingUpdateRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingUpdateRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingUpdateRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _BookingUpdateRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingUpdateRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _BookingUpdateRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'pickup_date')  String? pickupDate, @JsonKey(name: 'return_date')  String? returnDate, @JsonKey(name: 'pickup_time')  String? pickupTime, @JsonKey(name: 'return_time')  String? returnTime, @JsonKey(name: 'cooling_period_end')  String? coolingPeriodEnd, @JsonKey(name: 'cooling_period_type')  String? coolingPeriodType, @JsonKey(name: 'client')  BookingClientRequestModel? client, @JsonKey(name: 'client_address')  String? clientAddress, @JsonKey(name: 'staff_id')  int? staffId, @JsonKey(name: 'security_amount')  int? securityAmount, @JsonKey(name: 'security_amount_is_paid')  bool? isSecurityPaid, @JsonKey(name: 'security_paid_at')  String? securityPaidAt, @JsonKey(name: 'discount_amount')  int? discountAmount, @JsonKey(name: 'security_account_id')  int? securityAccountId, @JsonKey(name: 'variants')  List<BookingVariantRequestModel>? variants, @JsonKey(name: 'additional_charges')  List<AdditionalChargeRequestModel>? additionalCharges, @JsonKey(name: 'purchase_mode')  String? purchaseMode, @JsonKey(name: 'delivery_status')  String? deliveryStatus, @JsonKey(name: 'description')  String? description, @JsonKey(name: 'send_invoice')  bool? sendInvoice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingUpdateRequestModel() when $default != null:
return $default(_that.pickupDate,_that.returnDate,_that.pickupTime,_that.returnTime,_that.coolingPeriodEnd,_that.coolingPeriodType,_that.client,_that.clientAddress,_that.staffId,_that.securityAmount,_that.isSecurityPaid,_that.securityPaidAt,_that.discountAmount,_that.securityAccountId,_that.variants,_that.additionalCharges,_that.purchaseMode,_that.deliveryStatus,_that.description,_that.sendInvoice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'pickup_date')  String? pickupDate, @JsonKey(name: 'return_date')  String? returnDate, @JsonKey(name: 'pickup_time')  String? pickupTime, @JsonKey(name: 'return_time')  String? returnTime, @JsonKey(name: 'cooling_period_end')  String? coolingPeriodEnd, @JsonKey(name: 'cooling_period_type')  String? coolingPeriodType, @JsonKey(name: 'client')  BookingClientRequestModel? client, @JsonKey(name: 'client_address')  String? clientAddress, @JsonKey(name: 'staff_id')  int? staffId, @JsonKey(name: 'security_amount')  int? securityAmount, @JsonKey(name: 'security_amount_is_paid')  bool? isSecurityPaid, @JsonKey(name: 'security_paid_at')  String? securityPaidAt, @JsonKey(name: 'discount_amount')  int? discountAmount, @JsonKey(name: 'security_account_id')  int? securityAccountId, @JsonKey(name: 'variants')  List<BookingVariantRequestModel>? variants, @JsonKey(name: 'additional_charges')  List<AdditionalChargeRequestModel>? additionalCharges, @JsonKey(name: 'purchase_mode')  String? purchaseMode, @JsonKey(name: 'delivery_status')  String? deliveryStatus, @JsonKey(name: 'description')  String? description, @JsonKey(name: 'send_invoice')  bool? sendInvoice)  $default,) {final _that = this;
switch (_that) {
case _BookingUpdateRequestModel():
return $default(_that.pickupDate,_that.returnDate,_that.pickupTime,_that.returnTime,_that.coolingPeriodEnd,_that.coolingPeriodType,_that.client,_that.clientAddress,_that.staffId,_that.securityAmount,_that.isSecurityPaid,_that.securityPaidAt,_that.discountAmount,_that.securityAccountId,_that.variants,_that.additionalCharges,_that.purchaseMode,_that.deliveryStatus,_that.description,_that.sendInvoice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'pickup_date')  String? pickupDate, @JsonKey(name: 'return_date')  String? returnDate, @JsonKey(name: 'pickup_time')  String? pickupTime, @JsonKey(name: 'return_time')  String? returnTime, @JsonKey(name: 'cooling_period_end')  String? coolingPeriodEnd, @JsonKey(name: 'cooling_period_type')  String? coolingPeriodType, @JsonKey(name: 'client')  BookingClientRequestModel? client, @JsonKey(name: 'client_address')  String? clientAddress, @JsonKey(name: 'staff_id')  int? staffId, @JsonKey(name: 'security_amount')  int? securityAmount, @JsonKey(name: 'security_amount_is_paid')  bool? isSecurityPaid, @JsonKey(name: 'security_paid_at')  String? securityPaidAt, @JsonKey(name: 'discount_amount')  int? discountAmount, @JsonKey(name: 'security_account_id')  int? securityAccountId, @JsonKey(name: 'variants')  List<BookingVariantRequestModel>? variants, @JsonKey(name: 'additional_charges')  List<AdditionalChargeRequestModel>? additionalCharges, @JsonKey(name: 'purchase_mode')  String? purchaseMode, @JsonKey(name: 'delivery_status')  String? deliveryStatus, @JsonKey(name: 'description')  String? description, @JsonKey(name: 'send_invoice')  bool? sendInvoice)?  $default,) {final _that = this;
switch (_that) {
case _BookingUpdateRequestModel() when $default != null:
return $default(_that.pickupDate,_that.returnDate,_that.pickupTime,_that.returnTime,_that.coolingPeriodEnd,_that.coolingPeriodType,_that.client,_that.clientAddress,_that.staffId,_that.securityAmount,_that.isSecurityPaid,_that.securityPaidAt,_that.discountAmount,_that.securityAccountId,_that.variants,_that.additionalCharges,_that.purchaseMode,_that.deliveryStatus,_that.description,_that.sendInvoice);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(includeIfNull: false, explicitToJson: true)
class _BookingUpdateRequestModel implements BookingUpdateRequestModel {
  const _BookingUpdateRequestModel({@JsonKey(name: 'pickup_date') this.pickupDate, @JsonKey(name: 'return_date') this.returnDate, @JsonKey(name: 'pickup_time') this.pickupTime, @JsonKey(name: 'return_time') this.returnTime, @JsonKey(name: 'cooling_period_end') this.coolingPeriodEnd, @JsonKey(name: 'cooling_period_type') this.coolingPeriodType, @JsonKey(name: 'client') this.client, @JsonKey(name: 'client_address') this.clientAddress, @JsonKey(name: 'staff_id') this.staffId, @JsonKey(name: 'security_amount') this.securityAmount, @JsonKey(name: 'security_amount_is_paid') this.isSecurityPaid, @JsonKey(name: 'security_paid_at') this.securityPaidAt, @JsonKey(name: 'discount_amount') this.discountAmount, @JsonKey(name: 'security_account_id') this.securityAccountId, @JsonKey(name: 'variants')  List<BookingVariantRequestModel>? variants, @JsonKey(name: 'additional_charges')  List<AdditionalChargeRequestModel>? additionalCharges, @JsonKey(name: 'purchase_mode') this.purchaseMode, @JsonKey(name: 'delivery_status') this.deliveryStatus, @JsonKey(name: 'description') this.description, @JsonKey(name: 'send_invoice') this.sendInvoice}): _variants = variants,_additionalCharges = additionalCharges;
  factory _BookingUpdateRequestModel.fromJson(Map<String, dynamic> json) => _$BookingUpdateRequestModelFromJson(json);

@override@JsonKey(name: 'pickup_date') final  String? pickupDate;
@override@JsonKey(name: 'return_date') final  String? returnDate;
@override@JsonKey(name: 'pickup_time') final  String? pickupTime;
@override@JsonKey(name: 'return_time') final  String? returnTime;
@override@JsonKey(name: 'cooling_period_end') final  String? coolingPeriodEnd;
@override@JsonKey(name: 'cooling_period_type') final  String? coolingPeriodType;
@override@JsonKey(name: 'client') final  BookingClientRequestModel? client;
@override@JsonKey(name: 'client_address') final  String? clientAddress;
@override@JsonKey(name: 'staff_id') final  int? staffId;
@override@JsonKey(name: 'security_amount') final  int? securityAmount;
@override@JsonKey(name: 'security_amount_is_paid') final  bool? isSecurityPaid;
@override@JsonKey(name: 'security_paid_at') final  String? securityPaidAt;
@override@JsonKey(name: 'discount_amount') final  int? discountAmount;
@override@JsonKey(name: 'security_account_id') final  int? securityAccountId;
 final  List<BookingVariantRequestModel>? _variants;
@override@JsonKey(name: 'variants') List<BookingVariantRequestModel>? get variants {
  final value = _variants;
  if (value == null) return null;
  if (_variants is EqualUnmodifiableListView) return _variants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<AdditionalChargeRequestModel>? _additionalCharges;
@override@JsonKey(name: 'additional_charges') List<AdditionalChargeRequestModel>? get additionalCharges {
  final value = _additionalCharges;
  if (value == null) return null;
  if (_additionalCharges is EqualUnmodifiableListView) return _additionalCharges;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'purchase_mode') final  String? purchaseMode;
@override@JsonKey(name: 'delivery_status') final  String? deliveryStatus;
@override@JsonKey(name: 'description') final  String? description;
@override@JsonKey(name: 'send_invoice') final  bool? sendInvoice;

/// Create a copy of BookingUpdateRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingUpdateRequestModelCopyWith<_BookingUpdateRequestModel> get copyWith => __$BookingUpdateRequestModelCopyWithImpl<_BookingUpdateRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingUpdateRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingUpdateRequestModel&&(identical(other.pickupDate, pickupDate) || other.pickupDate == pickupDate)&&(identical(other.returnDate, returnDate) || other.returnDate == returnDate)&&(identical(other.pickupTime, pickupTime) || other.pickupTime == pickupTime)&&(identical(other.returnTime, returnTime) || other.returnTime == returnTime)&&(identical(other.coolingPeriodEnd, coolingPeriodEnd) || other.coolingPeriodEnd == coolingPeriodEnd)&&(identical(other.coolingPeriodType, coolingPeriodType) || other.coolingPeriodType == coolingPeriodType)&&(identical(other.client, client) || other.client == client)&&(identical(other.clientAddress, clientAddress) || other.clientAddress == clientAddress)&&(identical(other.staffId, staffId) || other.staffId == staffId)&&(identical(other.securityAmount, securityAmount) || other.securityAmount == securityAmount)&&(identical(other.isSecurityPaid, isSecurityPaid) || other.isSecurityPaid == isSecurityPaid)&&(identical(other.securityPaidAt, securityPaidAt) || other.securityPaidAt == securityPaidAt)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.securityAccountId, securityAccountId) || other.securityAccountId == securityAccountId)&&const DeepCollectionEquality().equals(other.variants, _variants)&&const DeepCollectionEquality().equals(other.additionalCharges, _additionalCharges)&&(identical(other.purchaseMode, purchaseMode) || other.purchaseMode == purchaseMode)&&(identical(other.deliveryStatus, deliveryStatus) || other.deliveryStatus == deliveryStatus)&&(identical(other.description, description) || other.description == description)&&(identical(other.sendInvoice, sendInvoice) || other.sendInvoice == sendInvoice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,pickupDate,returnDate,pickupTime,returnTime,coolingPeriodEnd,coolingPeriodType,client,clientAddress,staffId,securityAmount,isSecurityPaid,securityPaidAt,discountAmount,securityAccountId,const DeepCollectionEquality().hash(_variants),const DeepCollectionEquality().hash(_additionalCharges),purchaseMode,deliveryStatus,description,sendInvoice]);
}

@override
String toString() {
    return 'BookingUpdateRequestModel(pickupDate: $pickupDate, returnDate: $returnDate, pickupTime: $pickupTime, returnTime: $returnTime, coolingPeriodEnd: $coolingPeriodEnd, coolingPeriodType: $coolingPeriodType, client: $client, clientAddress: $clientAddress, staffId: $staffId, securityAmount: $securityAmount, isSecurityPaid: $isSecurityPaid, securityPaidAt: $securityPaidAt, discountAmount: $discountAmount, securityAccountId: $securityAccountId, variants: $variants, additionalCharges: $additionalCharges, purchaseMode: $purchaseMode, deliveryStatus: $deliveryStatus, description: $description, sendInvoice: $sendInvoice)';
}


}

/// @nodoc
abstract mixin class _$BookingUpdateRequestModelCopyWith<$Res> implements $BookingUpdateRequestModelCopyWith<$Res> {
  factory _$BookingUpdateRequestModelCopyWith(_BookingUpdateRequestModel value, $Res Function(_BookingUpdateRequestModel) _then) = __$BookingUpdateRequestModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'pickup_date') String? pickupDate,@JsonKey(name: 'return_date') String? returnDate,@JsonKey(name: 'pickup_time') String? pickupTime,@JsonKey(name: 'return_time') String? returnTime,@JsonKey(name: 'cooling_period_end') String? coolingPeriodEnd,@JsonKey(name: 'cooling_period_type') String? coolingPeriodType,@JsonKey(name: 'client') BookingClientRequestModel? client,@JsonKey(name: 'client_address') String? clientAddress,@JsonKey(name: 'staff_id') int? staffId,@JsonKey(name: 'security_amount') int? securityAmount,@JsonKey(name: 'security_amount_is_paid') bool? isSecurityPaid,@JsonKey(name: 'security_paid_at') String? securityPaidAt,@JsonKey(name: 'discount_amount') int? discountAmount,@JsonKey(name: 'security_account_id') int? securityAccountId,@JsonKey(name: 'variants') List<BookingVariantRequestModel>? variants,@JsonKey(name: 'additional_charges') List<AdditionalChargeRequestModel>? additionalCharges,@JsonKey(name: 'purchase_mode') String? purchaseMode,@JsonKey(name: 'delivery_status') String? deliveryStatus,@JsonKey(name: 'description') String? description,@JsonKey(name: 'send_invoice') bool? sendInvoice
});


@override $BookingClientRequestModelCopyWith<$Res>? get client;

}
/// @nodoc
class __$BookingUpdateRequestModelCopyWithImpl<$Res>
    implements _$BookingUpdateRequestModelCopyWith<$Res> {
  __$BookingUpdateRequestModelCopyWithImpl(this._self, this._then);

  final _BookingUpdateRequestModel _self;
  final $Res Function(_BookingUpdateRequestModel) _then;

/// Create a copy of BookingUpdateRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pickupDate = freezed,Object? returnDate = freezed,Object? pickupTime = freezed,Object? returnTime = freezed,Object? coolingPeriodEnd = freezed,Object? coolingPeriodType = freezed,Object? client = freezed,Object? clientAddress = freezed,Object? staffId = freezed,Object? securityAmount = freezed,Object? isSecurityPaid = freezed,Object? securityPaidAt = freezed,Object? discountAmount = freezed,Object? securityAccountId = freezed,Object? variants = freezed,Object? additionalCharges = freezed,Object? purchaseMode = freezed,Object? deliveryStatus = freezed,Object? description = freezed,Object? sendInvoice = freezed,}) {
  return _then(_BookingUpdateRequestModel(
pickupDate: freezed == pickupDate ? _self.pickupDate : pickupDate // ignore: cast_nullable_to_non_nullable
as String?,returnDate: freezed == returnDate ? _self.returnDate : returnDate // ignore: cast_nullable_to_non_nullable
as String?,pickupTime: freezed == pickupTime ? _self.pickupTime : pickupTime // ignore: cast_nullable_to_non_nullable
as String?,returnTime: freezed == returnTime ? _self.returnTime : returnTime // ignore: cast_nullable_to_non_nullable
as String?,coolingPeriodEnd: freezed == coolingPeriodEnd ? _self.coolingPeriodEnd : coolingPeriodEnd // ignore: cast_nullable_to_non_nullable
as String?,coolingPeriodType: freezed == coolingPeriodType ? _self.coolingPeriodType : coolingPeriodType // ignore: cast_nullable_to_non_nullable
as String?,client: freezed == client ? _self.client : client // ignore: cast_nullable_to_non_nullable
as BookingClientRequestModel?,clientAddress: freezed == clientAddress ? _self.clientAddress : clientAddress // ignore: cast_nullable_to_non_nullable
as String?,staffId: freezed == staffId ? _self.staffId : staffId // ignore: cast_nullable_to_non_nullable
as int?,securityAmount: freezed == securityAmount ? _self.securityAmount : securityAmount // ignore: cast_nullable_to_non_nullable
as int?,isSecurityPaid: freezed == isSecurityPaid ? _self.isSecurityPaid : isSecurityPaid // ignore: cast_nullable_to_non_nullable
as bool?,securityPaidAt: freezed == securityPaidAt ? _self.securityPaidAt : securityPaidAt // ignore: cast_nullable_to_non_nullable
as String?,discountAmount: freezed == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int?,securityAccountId: freezed == securityAccountId ? _self.securityAccountId : securityAccountId // ignore: cast_nullable_to_non_nullable
as int?,variants: freezed == variants ? _self._variants : variants // ignore: cast_nullable_to_non_nullable
as List<BookingVariantRequestModel>?,additionalCharges: freezed == additionalCharges ? _self._additionalCharges : additionalCharges // ignore: cast_nullable_to_non_nullable
as List<AdditionalChargeRequestModel>?,purchaseMode: freezed == purchaseMode ? _self.purchaseMode : purchaseMode // ignore: cast_nullable_to_non_nullable
as String?,deliveryStatus: freezed == deliveryStatus ? _self.deliveryStatus : deliveryStatus // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,sendInvoice: freezed == sendInvoice ? _self.sendInvoice : sendInvoice // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

/// Create a copy of BookingUpdateRequestModel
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
