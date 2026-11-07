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

@JsonKey(name: 'pickup_date') String? get pickupDate;@JsonKey(name: 'return_date') String? get returnDate;@JsonKey(name: 'pickup_time') String? get pickupTime;@JsonKey(name: 'return_time') String? get returnTime;@JsonKey(name: 'cooling_period_end') String? get coolingPeriodEnd;@JsonKey(name: 'cooling_period_type') String? get coolingPeriodType; BookingClientUpdateModel? get client;@JsonKey(name: 'client_address') String? get clientAddress;@JsonKey(name: 'staff_id') int? get staffId;@JsonKey(name: 'security_amount') int? get securityAmount;@JsonKey(name: 'security_amount_is_paid') bool? get isSecurityPaid;@JsonKey(name: 'security_paid_at') String? get securityPaidAt;@JsonKey(name: 'discount_amount') int? get discountAmount;@JsonKey(name: 'security_account_id') int? get securityAccountId; List<BookingVariantUpdateModel>? get variants;@JsonKey(name: 'additional_charges') List<BookingChargeUpdateModel>? get additionalCharges;@JsonKey(name: 'purchase_mode') String? get purchaseMode;@JsonKey(name: 'delivery_status') String? get deliveryStatus; String? get description;@JsonKey(name: 'send_invoice') bool? get sendInvoice;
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
@JsonKey(name: 'pickup_date') String? pickupDate,@JsonKey(name: 'return_date') String? returnDate,@JsonKey(name: 'pickup_time') String? pickupTime,@JsonKey(name: 'return_time') String? returnTime,@JsonKey(name: 'cooling_period_end') String? coolingPeriodEnd,@JsonKey(name: 'cooling_period_type') String? coolingPeriodType, BookingClientUpdateModel? client,@JsonKey(name: 'client_address') String? clientAddress,@JsonKey(name: 'staff_id') int? staffId,@JsonKey(name: 'security_amount') int? securityAmount,@JsonKey(name: 'security_amount_is_paid') bool? isSecurityPaid,@JsonKey(name: 'security_paid_at') String? securityPaidAt,@JsonKey(name: 'discount_amount') int? discountAmount,@JsonKey(name: 'security_account_id') int? securityAccountId, List<BookingVariantUpdateModel>? variants,@JsonKey(name: 'additional_charges') List<BookingChargeUpdateModel>? additionalCharges,@JsonKey(name: 'purchase_mode') String? purchaseMode,@JsonKey(name: 'delivery_status') String? deliveryStatus, String? description,@JsonKey(name: 'send_invoice') bool? sendInvoice
});


$BookingClientUpdateModelCopyWith<$Res>? get client;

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
as BookingClientUpdateModel?,clientAddress: freezed == clientAddress ? _self.clientAddress : clientAddress // ignore: cast_nullable_to_non_nullable
as String?,staffId: freezed == staffId ? _self.staffId : staffId // ignore: cast_nullable_to_non_nullable
as int?,securityAmount: freezed == securityAmount ? _self.securityAmount : securityAmount // ignore: cast_nullable_to_non_nullable
as int?,isSecurityPaid: freezed == isSecurityPaid ? _self.isSecurityPaid : isSecurityPaid // ignore: cast_nullable_to_non_nullable
as bool?,securityPaidAt: freezed == securityPaidAt ? _self.securityPaidAt : securityPaidAt // ignore: cast_nullable_to_non_nullable
as String?,discountAmount: freezed == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int?,securityAccountId: freezed == securityAccountId ? _self.securityAccountId : securityAccountId // ignore: cast_nullable_to_non_nullable
as int?,variants: freezed == variants ? _self.variants : variants // ignore: cast_nullable_to_non_nullable
as List<BookingVariantUpdateModel>?,additionalCharges: freezed == additionalCharges ? _self.additionalCharges : additionalCharges // ignore: cast_nullable_to_non_nullable
as List<BookingChargeUpdateModel>?,purchaseMode: freezed == purchaseMode ? _self.purchaseMode : purchaseMode // ignore: cast_nullable_to_non_nullable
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
$BookingClientUpdateModelCopyWith<$Res>? get client {
    if (_self.client == null) {
    return null;
  }

  return $BookingClientUpdateModelCopyWith<$Res>(_self.client!, (value) {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'pickup_date')  String? pickupDate, @JsonKey(name: 'return_date')  String? returnDate, @JsonKey(name: 'pickup_time')  String? pickupTime, @JsonKey(name: 'return_time')  String? returnTime, @JsonKey(name: 'cooling_period_end')  String? coolingPeriodEnd, @JsonKey(name: 'cooling_period_type')  String? coolingPeriodType,  BookingClientUpdateModel? client, @JsonKey(name: 'client_address')  String? clientAddress, @JsonKey(name: 'staff_id')  int? staffId, @JsonKey(name: 'security_amount')  int? securityAmount, @JsonKey(name: 'security_amount_is_paid')  bool? isSecurityPaid, @JsonKey(name: 'security_paid_at')  String? securityPaidAt, @JsonKey(name: 'discount_amount')  int? discountAmount, @JsonKey(name: 'security_account_id')  int? securityAccountId,  List<BookingVariantUpdateModel>? variants, @JsonKey(name: 'additional_charges')  List<BookingChargeUpdateModel>? additionalCharges, @JsonKey(name: 'purchase_mode')  String? purchaseMode, @JsonKey(name: 'delivery_status')  String? deliveryStatus,  String? description, @JsonKey(name: 'send_invoice')  bool? sendInvoice)?  $default,{required TResult orElse(),}) {final _that = this;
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'pickup_date')  String? pickupDate, @JsonKey(name: 'return_date')  String? returnDate, @JsonKey(name: 'pickup_time')  String? pickupTime, @JsonKey(name: 'return_time')  String? returnTime, @JsonKey(name: 'cooling_period_end')  String? coolingPeriodEnd, @JsonKey(name: 'cooling_period_type')  String? coolingPeriodType,  BookingClientUpdateModel? client, @JsonKey(name: 'client_address')  String? clientAddress, @JsonKey(name: 'staff_id')  int? staffId, @JsonKey(name: 'security_amount')  int? securityAmount, @JsonKey(name: 'security_amount_is_paid')  bool? isSecurityPaid, @JsonKey(name: 'security_paid_at')  String? securityPaidAt, @JsonKey(name: 'discount_amount')  int? discountAmount, @JsonKey(name: 'security_account_id')  int? securityAccountId,  List<BookingVariantUpdateModel>? variants, @JsonKey(name: 'additional_charges')  List<BookingChargeUpdateModel>? additionalCharges, @JsonKey(name: 'purchase_mode')  String? purchaseMode, @JsonKey(name: 'delivery_status')  String? deliveryStatus,  String? description, @JsonKey(name: 'send_invoice')  bool? sendInvoice)  $default,) {final _that = this;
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'pickup_date')  String? pickupDate, @JsonKey(name: 'return_date')  String? returnDate, @JsonKey(name: 'pickup_time')  String? pickupTime, @JsonKey(name: 'return_time')  String? returnTime, @JsonKey(name: 'cooling_period_end')  String? coolingPeriodEnd, @JsonKey(name: 'cooling_period_type')  String? coolingPeriodType,  BookingClientUpdateModel? client, @JsonKey(name: 'client_address')  String? clientAddress, @JsonKey(name: 'staff_id')  int? staffId, @JsonKey(name: 'security_amount')  int? securityAmount, @JsonKey(name: 'security_amount_is_paid')  bool? isSecurityPaid, @JsonKey(name: 'security_paid_at')  String? securityPaidAt, @JsonKey(name: 'discount_amount')  int? discountAmount, @JsonKey(name: 'security_account_id')  int? securityAccountId,  List<BookingVariantUpdateModel>? variants, @JsonKey(name: 'additional_charges')  List<BookingChargeUpdateModel>? additionalCharges, @JsonKey(name: 'purchase_mode')  String? purchaseMode, @JsonKey(name: 'delivery_status')  String? deliveryStatus,  String? description, @JsonKey(name: 'send_invoice')  bool? sendInvoice)?  $default,) {final _that = this;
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
  const _BookingUpdateRequestModel({@JsonKey(name: 'pickup_date') this.pickupDate, @JsonKey(name: 'return_date') this.returnDate, @JsonKey(name: 'pickup_time') this.pickupTime, @JsonKey(name: 'return_time') this.returnTime, @JsonKey(name: 'cooling_period_end') this.coolingPeriodEnd, @JsonKey(name: 'cooling_period_type') this.coolingPeriodType, this.client, @JsonKey(name: 'client_address') this.clientAddress, @JsonKey(name: 'staff_id') this.staffId, @JsonKey(name: 'security_amount') this.securityAmount, @JsonKey(name: 'security_amount_is_paid') this.isSecurityPaid, @JsonKey(name: 'security_paid_at') this.securityPaidAt, @JsonKey(name: 'discount_amount') this.discountAmount, @JsonKey(name: 'security_account_id') this.securityAccountId,  List<BookingVariantUpdateModel>? variants, @JsonKey(name: 'additional_charges')  List<BookingChargeUpdateModel>? additionalCharges, @JsonKey(name: 'purchase_mode') this.purchaseMode, @JsonKey(name: 'delivery_status') this.deliveryStatus, this.description, @JsonKey(name: 'send_invoice') this.sendInvoice}): _variants = variants,_additionalCharges = additionalCharges;
  factory _BookingUpdateRequestModel.fromJson(Map<String, dynamic> json) => _$BookingUpdateRequestModelFromJson(json);

@override@JsonKey(name: 'pickup_date') final  String? pickupDate;
@override@JsonKey(name: 'return_date') final  String? returnDate;
@override@JsonKey(name: 'pickup_time') final  String? pickupTime;
@override@JsonKey(name: 'return_time') final  String? returnTime;
@override@JsonKey(name: 'cooling_period_end') final  String? coolingPeriodEnd;
@override@JsonKey(name: 'cooling_period_type') final  String? coolingPeriodType;
@override final  BookingClientUpdateModel? client;
@override@JsonKey(name: 'client_address') final  String? clientAddress;
@override@JsonKey(name: 'staff_id') final  int? staffId;
@override@JsonKey(name: 'security_amount') final  int? securityAmount;
@override@JsonKey(name: 'security_amount_is_paid') final  bool? isSecurityPaid;
@override@JsonKey(name: 'security_paid_at') final  String? securityPaidAt;
@override@JsonKey(name: 'discount_amount') final  int? discountAmount;
@override@JsonKey(name: 'security_account_id') final  int? securityAccountId;
 final  List<BookingVariantUpdateModel>? _variants;
@override List<BookingVariantUpdateModel>? get variants {
  final value = _variants;
  if (value == null) return null;
  if (_variants is EqualUnmodifiableListView) return _variants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<BookingChargeUpdateModel>? _additionalCharges;
@override@JsonKey(name: 'additional_charges') List<BookingChargeUpdateModel>? get additionalCharges {
  final value = _additionalCharges;
  if (value == null) return null;
  if (_additionalCharges is EqualUnmodifiableListView) return _additionalCharges;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'purchase_mode') final  String? purchaseMode;
@override@JsonKey(name: 'delivery_status') final  String? deliveryStatus;
@override final  String? description;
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
@JsonKey(name: 'pickup_date') String? pickupDate,@JsonKey(name: 'return_date') String? returnDate,@JsonKey(name: 'pickup_time') String? pickupTime,@JsonKey(name: 'return_time') String? returnTime,@JsonKey(name: 'cooling_period_end') String? coolingPeriodEnd,@JsonKey(name: 'cooling_period_type') String? coolingPeriodType, BookingClientUpdateModel? client,@JsonKey(name: 'client_address') String? clientAddress,@JsonKey(name: 'staff_id') int? staffId,@JsonKey(name: 'security_amount') int? securityAmount,@JsonKey(name: 'security_amount_is_paid') bool? isSecurityPaid,@JsonKey(name: 'security_paid_at') String? securityPaidAt,@JsonKey(name: 'discount_amount') int? discountAmount,@JsonKey(name: 'security_account_id') int? securityAccountId, List<BookingVariantUpdateModel>? variants,@JsonKey(name: 'additional_charges') List<BookingChargeUpdateModel>? additionalCharges,@JsonKey(name: 'purchase_mode') String? purchaseMode,@JsonKey(name: 'delivery_status') String? deliveryStatus, String? description,@JsonKey(name: 'send_invoice') bool? sendInvoice
});


@override $BookingClientUpdateModelCopyWith<$Res>? get client;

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
as BookingClientUpdateModel?,clientAddress: freezed == clientAddress ? _self.clientAddress : clientAddress // ignore: cast_nullable_to_non_nullable
as String?,staffId: freezed == staffId ? _self.staffId : staffId // ignore: cast_nullable_to_non_nullable
as int?,securityAmount: freezed == securityAmount ? _self.securityAmount : securityAmount // ignore: cast_nullable_to_non_nullable
as int?,isSecurityPaid: freezed == isSecurityPaid ? _self.isSecurityPaid : isSecurityPaid // ignore: cast_nullable_to_non_nullable
as bool?,securityPaidAt: freezed == securityPaidAt ? _self.securityPaidAt : securityPaidAt // ignore: cast_nullable_to_non_nullable
as String?,discountAmount: freezed == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int?,securityAccountId: freezed == securityAccountId ? _self.securityAccountId : securityAccountId // ignore: cast_nullable_to_non_nullable
as int?,variants: freezed == variants ? _self._variants : variants // ignore: cast_nullable_to_non_nullable
as List<BookingVariantUpdateModel>?,additionalCharges: freezed == additionalCharges ? _self._additionalCharges : additionalCharges // ignore: cast_nullable_to_non_nullable
as List<BookingChargeUpdateModel>?,purchaseMode: freezed == purchaseMode ? _self.purchaseMode : purchaseMode // ignore: cast_nullable_to_non_nullable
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
$BookingClientUpdateModelCopyWith<$Res>? get client {
    if (_self.client == null) {
    return null;
  }

  return $BookingClientUpdateModelCopyWith<$Res>(_self.client!, (value) {
    return _then(_self.copyWith(client: value));
  });
}
}


/// @nodoc
mixin _$BookingClientUpdateModel {

 int? get id;@JsonKey(name: 'client_name') String? get name;@JsonKey(name: 'phone_1_e164') String? get phone1E164;@JsonKey(name: 'phone_2_e164') String? get phone2E164;
/// Create a copy of BookingClientUpdateModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingClientUpdateModelCopyWith<BookingClientUpdateModel> get copyWith => _$BookingClientUpdateModelCopyWithImpl<BookingClientUpdateModel>(this as BookingClientUpdateModel, _$identity);

  /// Serializes this BookingClientUpdateModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BookingClientUpdateModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingClientUpdateModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.phone1E164, _this.phone1E164) || other.phone1E164 == _this.phone1E164)&&(identical(other.phone2E164, _this.phone2E164) || other.phone2E164 == _this.phone2E164));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BookingClientUpdateModel;
  return Object.hash(runtimeType,_this.id,_this.name,_this.phone1E164,_this.phone2E164);
}

@override
String toString() {
  final _this = this as BookingClientUpdateModel;
  return 'BookingClientUpdateModel(id: ${_this.id}, name: ${_this.name}, phone1E164: ${_this.phone1E164}, phone2E164: ${_this.phone2E164})';
}


}

/// @nodoc
abstract mixin class $BookingClientUpdateModelCopyWith<$Res>  {
  factory $BookingClientUpdateModelCopyWith(BookingClientUpdateModel value, $Res Function(BookingClientUpdateModel) _then) = _$BookingClientUpdateModelCopyWithImpl;
@useResult
$Res call({
 int? id,@JsonKey(name: 'client_name') String? name,@JsonKey(name: 'phone_1_e164') String? phone1E164,@JsonKey(name: 'phone_2_e164') String? phone2E164
});




}
/// @nodoc
class _$BookingClientUpdateModelCopyWithImpl<$Res>
    implements $BookingClientUpdateModelCopyWith<$Res> {
  _$BookingClientUpdateModelCopyWithImpl(this._self, this._then);

  final BookingClientUpdateModel _self;
  final $Res Function(BookingClientUpdateModel) _then;

/// Create a copy of BookingClientUpdateModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? phone1E164 = freezed,Object? phone2E164 = freezed,}) {
  return _then(BookingClientUpdateModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,phone1E164: freezed == phone1E164 ? _self.phone1E164 : phone1E164 // ignore: cast_nullable_to_non_nullable
as String?,phone2E164: freezed == phone2E164 ? _self.phone2E164 : phone2E164 // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingClientUpdateModel].
extension BookingClientUpdateModelPatterns on BookingClientUpdateModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingClientUpdateModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingClientUpdateModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingClientUpdateModel value)  $default,){
final _that = this;
switch (_that) {
case _BookingClientUpdateModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingClientUpdateModel value)?  $default,){
final _that = this;
switch (_that) {
case _BookingClientUpdateModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id, @JsonKey(name: 'client_name')  String? name, @JsonKey(name: 'phone_1_e164')  String? phone1E164, @JsonKey(name: 'phone_2_e164')  String? phone2E164)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingClientUpdateModel() when $default != null:
return $default(_that.id,_that.name,_that.phone1E164,_that.phone2E164);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id, @JsonKey(name: 'client_name')  String? name, @JsonKey(name: 'phone_1_e164')  String? phone1E164, @JsonKey(name: 'phone_2_e164')  String? phone2E164)  $default,) {final _that = this;
switch (_that) {
case _BookingClientUpdateModel():
return $default(_that.id,_that.name,_that.phone1E164,_that.phone2E164);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id, @JsonKey(name: 'client_name')  String? name, @JsonKey(name: 'phone_1_e164')  String? phone1E164, @JsonKey(name: 'phone_2_e164')  String? phone2E164)?  $default,) {final _that = this;
switch (_that) {
case _BookingClientUpdateModel() when $default != null:
return $default(_that.id,_that.name,_that.phone1E164,_that.phone2E164);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _BookingClientUpdateModel implements BookingClientUpdateModel {
  const _BookingClientUpdateModel({this.id, @JsonKey(name: 'client_name') this.name, @JsonKey(name: 'phone_1_e164') this.phone1E164, @JsonKey(name: 'phone_2_e164') this.phone2E164});
  factory _BookingClientUpdateModel.fromJson(Map<String, dynamic> json) => _$BookingClientUpdateModelFromJson(json);

@override final  int? id;
@override@JsonKey(name: 'client_name') final  String? name;
@override@JsonKey(name: 'phone_1_e164') final  String? phone1E164;
@override@JsonKey(name: 'phone_2_e164') final  String? phone2E164;

/// Create a copy of BookingClientUpdateModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingClientUpdateModelCopyWith<_BookingClientUpdateModel> get copyWith => __$BookingClientUpdateModelCopyWithImpl<_BookingClientUpdateModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingClientUpdateModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingClientUpdateModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.phone1E164, phone1E164) || other.phone1E164 == phone1E164)&&(identical(other.phone2E164, phone2E164) || other.phone2E164 == phone2E164));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,phone1E164,phone2E164);
}

@override
String toString() {
    return 'BookingClientUpdateModel(id: $id, name: $name, phone1E164: $phone1E164, phone2E164: $phone2E164)';
}


}

/// @nodoc
abstract mixin class _$BookingClientUpdateModelCopyWith<$Res> implements $BookingClientUpdateModelCopyWith<$Res> {
  factory _$BookingClientUpdateModelCopyWith(_BookingClientUpdateModel value, $Res Function(_BookingClientUpdateModel) _then) = __$BookingClientUpdateModelCopyWithImpl;
@override @useResult
$Res call({
 int? id,@JsonKey(name: 'client_name') String? name,@JsonKey(name: 'phone_1_e164') String? phone1E164,@JsonKey(name: 'phone_2_e164') String? phone2E164
});




}
/// @nodoc
class __$BookingClientUpdateModelCopyWithImpl<$Res>
    implements _$BookingClientUpdateModelCopyWith<$Res> {
  __$BookingClientUpdateModelCopyWithImpl(this._self, this._then);

  final _BookingClientUpdateModel _self;
  final $Res Function(_BookingClientUpdateModel) _then;

/// Create a copy of BookingClientUpdateModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? phone1E164 = freezed,Object? phone2E164 = freezed,}) {
  return _then(_BookingClientUpdateModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,phone1E164: freezed == phone1E164 ? _self.phone1E164 : phone1E164 // ignore: cast_nullable_to_non_nullable
as String?,phone2E164: freezed == phone2E164 ? _self.phone2E164 : phone2E164 // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BookingVariantUpdateModel {

 int get id; int get quantity; int get amount;@JsonKey(name: MeasurementConstants.jsonKey) Map<String, dynamic>? get measurements;
/// Create a copy of BookingVariantUpdateModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingVariantUpdateModelCopyWith<BookingVariantUpdateModel> get copyWith => _$BookingVariantUpdateModelCopyWithImpl<BookingVariantUpdateModel>(this as BookingVariantUpdateModel, _$identity);

  /// Serializes this BookingVariantUpdateModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BookingVariantUpdateModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingVariantUpdateModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&const DeepCollectionEquality().equals(other.measurements, _this.measurements));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BookingVariantUpdateModel;
  return Object.hash(runtimeType,_this.id,_this.quantity,_this.amount,const DeepCollectionEquality().hash(_this.measurements));
}

@override
String toString() {
  final _this = this as BookingVariantUpdateModel;
  return 'BookingVariantUpdateModel(id: ${_this.id}, quantity: ${_this.quantity}, amount: ${_this.amount}, measurements: ${_this.measurements})';
}


}

/// @nodoc
abstract mixin class $BookingVariantUpdateModelCopyWith<$Res>  {
  factory $BookingVariantUpdateModelCopyWith(BookingVariantUpdateModel value, $Res Function(BookingVariantUpdateModel) _then) = _$BookingVariantUpdateModelCopyWithImpl;
@useResult
$Res call({
 int id, int quantity, int amount,@JsonKey(name: MeasurementConstants.jsonKey) Map<String, dynamic>? measurements
});




}
/// @nodoc
class _$BookingVariantUpdateModelCopyWithImpl<$Res>
    implements $BookingVariantUpdateModelCopyWith<$Res> {
  _$BookingVariantUpdateModelCopyWithImpl(this._self, this._then);

  final BookingVariantUpdateModel _self;
  final $Res Function(BookingVariantUpdateModel) _then;

/// Create a copy of BookingVariantUpdateModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? quantity = null,Object? amount = null,Object? measurements = freezed,}) {
  return _then(BookingVariantUpdateModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,measurements: freezed == measurements ? _self.measurements : measurements // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingVariantUpdateModel].
extension BookingVariantUpdateModelPatterns on BookingVariantUpdateModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingVariantUpdateModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingVariantUpdateModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingVariantUpdateModel value)  $default,){
final _that = this;
switch (_that) {
case _BookingVariantUpdateModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingVariantUpdateModel value)?  $default,){
final _that = this;
switch (_that) {
case _BookingVariantUpdateModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int quantity,  int amount, @JsonKey(name: MeasurementConstants.jsonKey)  Map<String, dynamic>? measurements)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingVariantUpdateModel() when $default != null:
return $default(_that.id,_that.quantity,_that.amount,_that.measurements);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int quantity,  int amount, @JsonKey(name: MeasurementConstants.jsonKey)  Map<String, dynamic>? measurements)  $default,) {final _that = this;
switch (_that) {
case _BookingVariantUpdateModel():
return $default(_that.id,_that.quantity,_that.amount,_that.measurements);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int quantity,  int amount, @JsonKey(name: MeasurementConstants.jsonKey)  Map<String, dynamic>? measurements)?  $default,) {final _that = this;
switch (_that) {
case _BookingVariantUpdateModel() when $default != null:
return $default(_that.id,_that.quantity,_that.amount,_that.measurements);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _BookingVariantUpdateModel implements BookingVariantUpdateModel {
  const _BookingVariantUpdateModel({required this.id, required this.quantity, required this.amount, @JsonKey(name: MeasurementConstants.jsonKey)  Map<String, dynamic>? measurements}): _measurements = measurements;
  factory _BookingVariantUpdateModel.fromJson(Map<String, dynamic> json) => _$BookingVariantUpdateModelFromJson(json);

@override final  int id;
@override final  int quantity;
@override final  int amount;
 final  Map<String, dynamic>? _measurements;
@override@JsonKey(name: MeasurementConstants.jsonKey) Map<String, dynamic>? get measurements {
  final value = _measurements;
  if (value == null) return null;
  if (_measurements is EqualUnmodifiableMapView) return _measurements;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of BookingVariantUpdateModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingVariantUpdateModelCopyWith<_BookingVariantUpdateModel> get copyWith => __$BookingVariantUpdateModelCopyWithImpl<_BookingVariantUpdateModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingVariantUpdateModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingVariantUpdateModel&&(identical(other.id, id) || other.id == id)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.amount, amount) || other.amount == amount)&&const DeepCollectionEquality().equals(other.measurements, _measurements));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,quantity,amount,const DeepCollectionEquality().hash(_measurements));
}

@override
String toString() {
    return 'BookingVariantUpdateModel(id: $id, quantity: $quantity, amount: $amount, measurements: $measurements)';
}


}

/// @nodoc
abstract mixin class _$BookingVariantUpdateModelCopyWith<$Res> implements $BookingVariantUpdateModelCopyWith<$Res> {
  factory _$BookingVariantUpdateModelCopyWith(_BookingVariantUpdateModel value, $Res Function(_BookingVariantUpdateModel) _then) = __$BookingVariantUpdateModelCopyWithImpl;
@override @useResult
$Res call({
 int id, int quantity, int amount,@JsonKey(name: MeasurementConstants.jsonKey) Map<String, dynamic>? measurements
});




}
/// @nodoc
class __$BookingVariantUpdateModelCopyWithImpl<$Res>
    implements _$BookingVariantUpdateModelCopyWith<$Res> {
  __$BookingVariantUpdateModelCopyWithImpl(this._self, this._then);

  final _BookingVariantUpdateModel _self;
  final $Res Function(_BookingVariantUpdateModel) _then;

/// Create a copy of BookingVariantUpdateModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? quantity = null,Object? amount = null,Object? measurements = freezed,}) {
  return _then(_BookingVariantUpdateModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,measurements: freezed == measurements ? _self._measurements : measurements // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}


/// @nodoc
mixin _$BookingChargeUpdateModel {

 int? get id; String? get name; int? get amount;
/// Create a copy of BookingChargeUpdateModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingChargeUpdateModelCopyWith<BookingChargeUpdateModel> get copyWith => _$BookingChargeUpdateModelCopyWithImpl<BookingChargeUpdateModel>(this as BookingChargeUpdateModel, _$identity);

  /// Serializes this BookingChargeUpdateModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BookingChargeUpdateModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingChargeUpdateModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.amount, _this.amount) || other.amount == _this.amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BookingChargeUpdateModel;
  return Object.hash(runtimeType,_this.id,_this.name,_this.amount);
}

@override
String toString() {
  final _this = this as BookingChargeUpdateModel;
  return 'BookingChargeUpdateModel(id: ${_this.id}, name: ${_this.name}, amount: ${_this.amount})';
}


}

/// @nodoc
abstract mixin class $BookingChargeUpdateModelCopyWith<$Res>  {
  factory $BookingChargeUpdateModelCopyWith(BookingChargeUpdateModel value, $Res Function(BookingChargeUpdateModel) _then) = _$BookingChargeUpdateModelCopyWithImpl;
@useResult
$Res call({
 int? id, String? name, int? amount
});




}
/// @nodoc
class _$BookingChargeUpdateModelCopyWithImpl<$Res>
    implements $BookingChargeUpdateModelCopyWith<$Res> {
  _$BookingChargeUpdateModelCopyWithImpl(this._self, this._then);

  final BookingChargeUpdateModel _self;
  final $Res Function(BookingChargeUpdateModel) _then;

/// Create a copy of BookingChargeUpdateModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? amount = freezed,}) {
  return _then(BookingChargeUpdateModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingChargeUpdateModel].
extension BookingChargeUpdateModelPatterns on BookingChargeUpdateModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingChargeUpdateModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingChargeUpdateModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingChargeUpdateModel value)  $default,){
final _that = this;
switch (_that) {
case _BookingChargeUpdateModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingChargeUpdateModel value)?  $default,){
final _that = this;
switch (_that) {
case _BookingChargeUpdateModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String? name,  int? amount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingChargeUpdateModel() when $default != null:
return $default(_that.id,_that.name,_that.amount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String? name,  int? amount)  $default,) {final _that = this;
switch (_that) {
case _BookingChargeUpdateModel():
return $default(_that.id,_that.name,_that.amount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String? name,  int? amount)?  $default,) {final _that = this;
switch (_that) {
case _BookingChargeUpdateModel() when $default != null:
return $default(_that.id,_that.name,_that.amount);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _BookingChargeUpdateModel implements BookingChargeUpdateModel {
  const _BookingChargeUpdateModel({this.id, this.name, this.amount});
  factory _BookingChargeUpdateModel.fromJson(Map<String, dynamic> json) => _$BookingChargeUpdateModelFromJson(json);

@override final  int? id;
@override final  String? name;
@override final  int? amount;

/// Create a copy of BookingChargeUpdateModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingChargeUpdateModelCopyWith<_BookingChargeUpdateModel> get copyWith => __$BookingChargeUpdateModelCopyWithImpl<_BookingChargeUpdateModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingChargeUpdateModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingChargeUpdateModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.amount, amount) || other.amount == amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,amount);
}

@override
String toString() {
    return 'BookingChargeUpdateModel(id: $id, name: $name, amount: $amount)';
}


}

/// @nodoc
abstract mixin class _$BookingChargeUpdateModelCopyWith<$Res> implements $BookingChargeUpdateModelCopyWith<$Res> {
  factory _$BookingChargeUpdateModelCopyWith(_BookingChargeUpdateModel value, $Res Function(_BookingChargeUpdateModel) _then) = __$BookingChargeUpdateModelCopyWithImpl;
@override @useResult
$Res call({
 int? id, String? name, int? amount
});




}
/// @nodoc
class __$BookingChargeUpdateModelCopyWithImpl<$Res>
    implements _$BookingChargeUpdateModelCopyWith<$Res> {
  __$BookingChargeUpdateModelCopyWithImpl(this._self, this._then);

  final _BookingChargeUpdateModel _self;
  final $Res Function(_BookingChargeUpdateModel) _then;

/// Create a copy of BookingChargeUpdateModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? amount = freezed,}) {
  return _then(_BookingChargeUpdateModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
