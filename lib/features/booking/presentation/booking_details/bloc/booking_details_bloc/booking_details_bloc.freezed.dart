// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_details_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BookingDetailsEvent {

 int get bookingId;
/// Create a copy of BookingDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingDetailsEventCopyWith<BookingDetailsEvent> get copyWith => _$BookingDetailsEventCopyWithImpl<BookingDetailsEvent>(this as BookingDetailsEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BookingDetailsEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingDetailsEvent&&(identical(other.bookingId, _this.bookingId) || other.bookingId == _this.bookingId));
}


@override
int get hashCode {
  final _this = this as BookingDetailsEvent;
  return Object.hash(runtimeType,_this.bookingId);
}

@override
String toString() {
  final _this = this as BookingDetailsEvent;
  return 'BookingDetailsEvent(bookingId: ${_this.bookingId})';
}


}

/// @nodoc
abstract mixin class $BookingDetailsEventCopyWith<$Res>  {
  factory $BookingDetailsEventCopyWith(BookingDetailsEvent value, $Res Function(BookingDetailsEvent) _then) = _$BookingDetailsEventCopyWithImpl;
@useResult
$Res call({
 int bookingId
});




}
/// @nodoc
class _$BookingDetailsEventCopyWithImpl<$Res>
    implements $BookingDetailsEventCopyWith<$Res> {
  _$BookingDetailsEventCopyWithImpl(this._self, this._then);

  final BookingDetailsEvent _self;
  final $Res Function(BookingDetailsEvent) _then;

/// Create a copy of BookingDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bookingId = null,}) {
  return _then(_self.copyWith(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingDetailsEvent].
extension BookingDetailsEventPatterns on BookingDetailsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _FetchBookingDetails value)?  fetchBookingDetails,TResult Function( _UpdateDeliveryStatus value)?  updateDeliveryStatus,TResult Function( _UpdateBookingStatus value)?  updateBookingStatus,TResult Function( _UpdatePayment value)?  updatePayment,TResult Function( _DeletePayment value)?  deletePayment,TResult Function( _CancelBooking value)?  cancelBooking,TResult Function( _DeleteBooking value)?  deleteBooking,TResult Function( _AddRefund value)?  addRefund,TResult Function( _DeleteRefund value)?  deleteRefund,TResult Function( _UpdateSecurityPaidStatus value)?  updateSecurityPaidStatus,TResult Function( _UpdateSecurityRefund value)?  updateSecurityRefund,TResult Function( _DeleteSecurityRefundedPayment value)?  deleteSecurityRefundedPayment,TResult Function( _UpdatePartialReturn value)?  updatePartialReturn,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FetchBookingDetails() when fetchBookingDetails != null:
return fetchBookingDetails(_that);case _UpdateDeliveryStatus() when updateDeliveryStatus != null:
return updateDeliveryStatus(_that);case _UpdateBookingStatus() when updateBookingStatus != null:
return updateBookingStatus(_that);case _UpdatePayment() when updatePayment != null:
return updatePayment(_that);case _DeletePayment() when deletePayment != null:
return deletePayment(_that);case _CancelBooking() when cancelBooking != null:
return cancelBooking(_that);case _DeleteBooking() when deleteBooking != null:
return deleteBooking(_that);case _AddRefund() when addRefund != null:
return addRefund(_that);case _DeleteRefund() when deleteRefund != null:
return deleteRefund(_that);case _UpdateSecurityPaidStatus() when updateSecurityPaidStatus != null:
return updateSecurityPaidStatus(_that);case _UpdateSecurityRefund() when updateSecurityRefund != null:
return updateSecurityRefund(_that);case _DeleteSecurityRefundedPayment() when deleteSecurityRefundedPayment != null:
return deleteSecurityRefundedPayment(_that);case _UpdatePartialReturn() when updatePartialReturn != null:
return updatePartialReturn(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _FetchBookingDetails value)  fetchBookingDetails,required TResult Function( _UpdateDeliveryStatus value)  updateDeliveryStatus,required TResult Function( _UpdateBookingStatus value)  updateBookingStatus,required TResult Function( _UpdatePayment value)  updatePayment,required TResult Function( _DeletePayment value)  deletePayment,required TResult Function( _CancelBooking value)  cancelBooking,required TResult Function( _DeleteBooking value)  deleteBooking,required TResult Function( _AddRefund value)  addRefund,required TResult Function( _DeleteRefund value)  deleteRefund,required TResult Function( _UpdateSecurityPaidStatus value)  updateSecurityPaidStatus,required TResult Function( _UpdateSecurityRefund value)  updateSecurityRefund,required TResult Function( _DeleteSecurityRefundedPayment value)  deleteSecurityRefundedPayment,required TResult Function( _UpdatePartialReturn value)  updatePartialReturn,}){
final _that = this;
switch (_that) {
case _FetchBookingDetails():
return fetchBookingDetails(_that);case _UpdateDeliveryStatus():
return updateDeliveryStatus(_that);case _UpdateBookingStatus():
return updateBookingStatus(_that);case _UpdatePayment():
return updatePayment(_that);case _DeletePayment():
return deletePayment(_that);case _CancelBooking():
return cancelBooking(_that);case _DeleteBooking():
return deleteBooking(_that);case _AddRefund():
return addRefund(_that);case _DeleteRefund():
return deleteRefund(_that);case _UpdateSecurityPaidStatus():
return updateSecurityPaidStatus(_that);case _UpdateSecurityRefund():
return updateSecurityRefund(_that);case _DeleteSecurityRefundedPayment():
return deleteSecurityRefundedPayment(_that);case _UpdatePartialReturn():
return updatePartialReturn(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _FetchBookingDetails value)?  fetchBookingDetails,TResult? Function( _UpdateDeliveryStatus value)?  updateDeliveryStatus,TResult? Function( _UpdateBookingStatus value)?  updateBookingStatus,TResult? Function( _UpdatePayment value)?  updatePayment,TResult? Function( _DeletePayment value)?  deletePayment,TResult? Function( _CancelBooking value)?  cancelBooking,TResult? Function( _DeleteBooking value)?  deleteBooking,TResult? Function( _AddRefund value)?  addRefund,TResult? Function( _DeleteRefund value)?  deleteRefund,TResult? Function( _UpdateSecurityPaidStatus value)?  updateSecurityPaidStatus,TResult? Function( _UpdateSecurityRefund value)?  updateSecurityRefund,TResult? Function( _DeleteSecurityRefundedPayment value)?  deleteSecurityRefundedPayment,TResult? Function( _UpdatePartialReturn value)?  updatePartialReturn,}){
final _that = this;
switch (_that) {
case _FetchBookingDetails() when fetchBookingDetails != null:
return fetchBookingDetails(_that);case _UpdateDeliveryStatus() when updateDeliveryStatus != null:
return updateDeliveryStatus(_that);case _UpdateBookingStatus() when updateBookingStatus != null:
return updateBookingStatus(_that);case _UpdatePayment() when updatePayment != null:
return updatePayment(_that);case _DeletePayment() when deletePayment != null:
return deletePayment(_that);case _CancelBooking() when cancelBooking != null:
return cancelBooking(_that);case _DeleteBooking() when deleteBooking != null:
return deleteBooking(_that);case _AddRefund() when addRefund != null:
return addRefund(_that);case _DeleteRefund() when deleteRefund != null:
return deleteRefund(_that);case _UpdateSecurityPaidStatus() when updateSecurityPaidStatus != null:
return updateSecurityPaidStatus(_that);case _UpdateSecurityRefund() when updateSecurityRefund != null:
return updateSecurityRefund(_that);case _DeleteSecurityRefundedPayment() when deleteSecurityRefundedPayment != null:
return deleteSecurityRefundedPayment(_that);case _UpdatePartialReturn() when updatePartialReturn != null:
return updatePartialReturn(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int bookingId)?  fetchBookingDetails,TResult Function( int bookingId,  DeliveryStatus deliveryStatus)?  updateDeliveryStatus,TResult Function( int bookingId,  BookingStatus bookingStatus)?  updateBookingStatus,TResult Function( int bookingId,  int amount,  int accountId,  String? paymentDate,  bool useSecurityRefund,  String? note)?  updatePayment,TResult Function( int bookingId,  int paymentId)?  deletePayment,TResult Function( int bookingId,  int? refundAmount,  int? accountId,  String? paymentDate)?  cancelBooking,TResult Function( int bookingId)?  deleteBooking,TResult Function( int bookingId,  int amount,  int accountId,  String? refundReason,  String? paymentDate)?  addRefund,TResult Function( int bookingId,  int refundId)?  deleteRefund,TResult Function( int bookingId,  bool isPaid,  int? accountId,  DateTime? paidDate,  DeliveryStatus? deliveryStatus)?  updateSecurityPaidStatus,TResult Function( int bookingId,  int? refundAmount,  int? deductionAmount,  int accountId,  String? note,  String? paymentDate)?  updateSecurityRefund,TResult Function( int bookingId,  int paymentId,  SecurityPaymentHistoryType securityPaymentType)?  deleteSecurityRefundedPayment,TResult Function( int bookingId,  List<int> returnedProductIds,  List<int> notReturnedProductIds,  String? newReturnDate)?  updatePartialReturn,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FetchBookingDetails() when fetchBookingDetails != null:
return fetchBookingDetails(_that.bookingId);case _UpdateDeliveryStatus() when updateDeliveryStatus != null:
return updateDeliveryStatus(_that.bookingId,_that.deliveryStatus);case _UpdateBookingStatus() when updateBookingStatus != null:
return updateBookingStatus(_that.bookingId,_that.bookingStatus);case _UpdatePayment() when updatePayment != null:
return updatePayment(_that.bookingId,_that.amount,_that.accountId,_that.paymentDate,_that.useSecurityRefund,_that.note);case _DeletePayment() when deletePayment != null:
return deletePayment(_that.bookingId,_that.paymentId);case _CancelBooking() when cancelBooking != null:
return cancelBooking(_that.bookingId,_that.refundAmount,_that.accountId,_that.paymentDate);case _DeleteBooking() when deleteBooking != null:
return deleteBooking(_that.bookingId);case _AddRefund() when addRefund != null:
return addRefund(_that.bookingId,_that.amount,_that.accountId,_that.refundReason,_that.paymentDate);case _DeleteRefund() when deleteRefund != null:
return deleteRefund(_that.bookingId,_that.refundId);case _UpdateSecurityPaidStatus() when updateSecurityPaidStatus != null:
return updateSecurityPaidStatus(_that.bookingId,_that.isPaid,_that.accountId,_that.paidDate,_that.deliveryStatus);case _UpdateSecurityRefund() when updateSecurityRefund != null:
return updateSecurityRefund(_that.bookingId,_that.refundAmount,_that.deductionAmount,_that.accountId,_that.note,_that.paymentDate);case _DeleteSecurityRefundedPayment() when deleteSecurityRefundedPayment != null:
return deleteSecurityRefundedPayment(_that.bookingId,_that.paymentId,_that.securityPaymentType);case _UpdatePartialReturn() when updatePartialReturn != null:
return updatePartialReturn(_that.bookingId,_that.returnedProductIds,_that.notReturnedProductIds,_that.newReturnDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int bookingId)  fetchBookingDetails,required TResult Function( int bookingId,  DeliveryStatus deliveryStatus)  updateDeliveryStatus,required TResult Function( int bookingId,  BookingStatus bookingStatus)  updateBookingStatus,required TResult Function( int bookingId,  int amount,  int accountId,  String? paymentDate,  bool useSecurityRefund,  String? note)  updatePayment,required TResult Function( int bookingId,  int paymentId)  deletePayment,required TResult Function( int bookingId,  int? refundAmount,  int? accountId,  String? paymentDate)  cancelBooking,required TResult Function( int bookingId)  deleteBooking,required TResult Function( int bookingId,  int amount,  int accountId,  String? refundReason,  String? paymentDate)  addRefund,required TResult Function( int bookingId,  int refundId)  deleteRefund,required TResult Function( int bookingId,  bool isPaid,  int? accountId,  DateTime? paidDate,  DeliveryStatus? deliveryStatus)  updateSecurityPaidStatus,required TResult Function( int bookingId,  int? refundAmount,  int? deductionAmount,  int accountId,  String? note,  String? paymentDate)  updateSecurityRefund,required TResult Function( int bookingId,  int paymentId,  SecurityPaymentHistoryType securityPaymentType)  deleteSecurityRefundedPayment,required TResult Function( int bookingId,  List<int> returnedProductIds,  List<int> notReturnedProductIds,  String? newReturnDate)  updatePartialReturn,}) {final _that = this;
switch (_that) {
case _FetchBookingDetails():
return fetchBookingDetails(_that.bookingId);case _UpdateDeliveryStatus():
return updateDeliveryStatus(_that.bookingId,_that.deliveryStatus);case _UpdateBookingStatus():
return updateBookingStatus(_that.bookingId,_that.bookingStatus);case _UpdatePayment():
return updatePayment(_that.bookingId,_that.amount,_that.accountId,_that.paymentDate,_that.useSecurityRefund,_that.note);case _DeletePayment():
return deletePayment(_that.bookingId,_that.paymentId);case _CancelBooking():
return cancelBooking(_that.bookingId,_that.refundAmount,_that.accountId,_that.paymentDate);case _DeleteBooking():
return deleteBooking(_that.bookingId);case _AddRefund():
return addRefund(_that.bookingId,_that.amount,_that.accountId,_that.refundReason,_that.paymentDate);case _DeleteRefund():
return deleteRefund(_that.bookingId,_that.refundId);case _UpdateSecurityPaidStatus():
return updateSecurityPaidStatus(_that.bookingId,_that.isPaid,_that.accountId,_that.paidDate,_that.deliveryStatus);case _UpdateSecurityRefund():
return updateSecurityRefund(_that.bookingId,_that.refundAmount,_that.deductionAmount,_that.accountId,_that.note,_that.paymentDate);case _DeleteSecurityRefundedPayment():
return deleteSecurityRefundedPayment(_that.bookingId,_that.paymentId,_that.securityPaymentType);case _UpdatePartialReturn():
return updatePartialReturn(_that.bookingId,_that.returnedProductIds,_that.notReturnedProductIds,_that.newReturnDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int bookingId)?  fetchBookingDetails,TResult? Function( int bookingId,  DeliveryStatus deliveryStatus)?  updateDeliveryStatus,TResult? Function( int bookingId,  BookingStatus bookingStatus)?  updateBookingStatus,TResult? Function( int bookingId,  int amount,  int accountId,  String? paymentDate,  bool useSecurityRefund,  String? note)?  updatePayment,TResult? Function( int bookingId,  int paymentId)?  deletePayment,TResult? Function( int bookingId,  int? refundAmount,  int? accountId,  String? paymentDate)?  cancelBooking,TResult? Function( int bookingId)?  deleteBooking,TResult? Function( int bookingId,  int amount,  int accountId,  String? refundReason,  String? paymentDate)?  addRefund,TResult? Function( int bookingId,  int refundId)?  deleteRefund,TResult? Function( int bookingId,  bool isPaid,  int? accountId,  DateTime? paidDate,  DeliveryStatus? deliveryStatus)?  updateSecurityPaidStatus,TResult? Function( int bookingId,  int? refundAmount,  int? deductionAmount,  int accountId,  String? note,  String? paymentDate)?  updateSecurityRefund,TResult? Function( int bookingId,  int paymentId,  SecurityPaymentHistoryType securityPaymentType)?  deleteSecurityRefundedPayment,TResult? Function( int bookingId,  List<int> returnedProductIds,  List<int> notReturnedProductIds,  String? newReturnDate)?  updatePartialReturn,}) {final _that = this;
switch (_that) {
case _FetchBookingDetails() when fetchBookingDetails != null:
return fetchBookingDetails(_that.bookingId);case _UpdateDeliveryStatus() when updateDeliveryStatus != null:
return updateDeliveryStatus(_that.bookingId,_that.deliveryStatus);case _UpdateBookingStatus() when updateBookingStatus != null:
return updateBookingStatus(_that.bookingId,_that.bookingStatus);case _UpdatePayment() when updatePayment != null:
return updatePayment(_that.bookingId,_that.amount,_that.accountId,_that.paymentDate,_that.useSecurityRefund,_that.note);case _DeletePayment() when deletePayment != null:
return deletePayment(_that.bookingId,_that.paymentId);case _CancelBooking() when cancelBooking != null:
return cancelBooking(_that.bookingId,_that.refundAmount,_that.accountId,_that.paymentDate);case _DeleteBooking() when deleteBooking != null:
return deleteBooking(_that.bookingId);case _AddRefund() when addRefund != null:
return addRefund(_that.bookingId,_that.amount,_that.accountId,_that.refundReason,_that.paymentDate);case _DeleteRefund() when deleteRefund != null:
return deleteRefund(_that.bookingId,_that.refundId);case _UpdateSecurityPaidStatus() when updateSecurityPaidStatus != null:
return updateSecurityPaidStatus(_that.bookingId,_that.isPaid,_that.accountId,_that.paidDate,_that.deliveryStatus);case _UpdateSecurityRefund() when updateSecurityRefund != null:
return updateSecurityRefund(_that.bookingId,_that.refundAmount,_that.deductionAmount,_that.accountId,_that.note,_that.paymentDate);case _DeleteSecurityRefundedPayment() when deleteSecurityRefundedPayment != null:
return deleteSecurityRefundedPayment(_that.bookingId,_that.paymentId,_that.securityPaymentType);case _UpdatePartialReturn() when updatePartialReturn != null:
return updatePartialReturn(_that.bookingId,_that.returnedProductIds,_that.notReturnedProductIds,_that.newReturnDate);case _:
  return null;

}
}

}

/// @nodoc


class _FetchBookingDetails implements BookingDetailsEvent {
  const _FetchBookingDetails(this.bookingId);
  

@override final  int bookingId;

/// Create a copy of BookingDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FetchBookingDetailsCopyWith<_FetchBookingDetails> get copyWith => __$FetchBookingDetailsCopyWithImpl<_FetchBookingDetails>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchBookingDetails&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,bookingId);
}

@override
String toString() {
    return 'BookingDetailsEvent.fetchBookingDetails(bookingId: $bookingId)';
}


}

/// @nodoc
abstract mixin class _$FetchBookingDetailsCopyWith<$Res> implements $BookingDetailsEventCopyWith<$Res> {
  factory _$FetchBookingDetailsCopyWith(_FetchBookingDetails value, $Res Function(_FetchBookingDetails) _then) = __$FetchBookingDetailsCopyWithImpl;
@override @useResult
$Res call({
 int bookingId
});




}
/// @nodoc
class __$FetchBookingDetailsCopyWithImpl<$Res>
    implements _$FetchBookingDetailsCopyWith<$Res> {
  __$FetchBookingDetailsCopyWithImpl(this._self, this._then);

  final _FetchBookingDetails _self;
  final $Res Function(_FetchBookingDetails) _then;

/// Create a copy of BookingDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookingId = null,}) {
  return _then(_FetchBookingDetails(
null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _UpdateDeliveryStatus implements BookingDetailsEvent {
  const _UpdateDeliveryStatus({required this.bookingId, required this.deliveryStatus});
  

@override final  int bookingId;
 final  DeliveryStatus deliveryStatus;

/// Create a copy of BookingDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateDeliveryStatusCopyWith<_UpdateDeliveryStatus> get copyWith => __$UpdateDeliveryStatusCopyWithImpl<_UpdateDeliveryStatus>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateDeliveryStatus&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.deliveryStatus, deliveryStatus) || other.deliveryStatus == deliveryStatus));
}


@override
int get hashCode {
    return Object.hash(runtimeType,bookingId,deliveryStatus);
}

@override
String toString() {
    return 'BookingDetailsEvent.updateDeliveryStatus(bookingId: $bookingId, deliveryStatus: $deliveryStatus)';
}


}

/// @nodoc
abstract mixin class _$UpdateDeliveryStatusCopyWith<$Res> implements $BookingDetailsEventCopyWith<$Res> {
  factory _$UpdateDeliveryStatusCopyWith(_UpdateDeliveryStatus value, $Res Function(_UpdateDeliveryStatus) _then) = __$UpdateDeliveryStatusCopyWithImpl;
@override @useResult
$Res call({
 int bookingId, DeliveryStatus deliveryStatus
});




}
/// @nodoc
class __$UpdateDeliveryStatusCopyWithImpl<$Res>
    implements _$UpdateDeliveryStatusCopyWith<$Res> {
  __$UpdateDeliveryStatusCopyWithImpl(this._self, this._then);

  final _UpdateDeliveryStatus _self;
  final $Res Function(_UpdateDeliveryStatus) _then;

/// Create a copy of BookingDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookingId = null,Object? deliveryStatus = null,}) {
  return _then(_UpdateDeliveryStatus(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,deliveryStatus: null == deliveryStatus ? _self.deliveryStatus : deliveryStatus // ignore: cast_nullable_to_non_nullable
as DeliveryStatus,
  ));
}


}

/// @nodoc


class _UpdateBookingStatus implements BookingDetailsEvent {
  const _UpdateBookingStatus({required this.bookingId, required this.bookingStatus});
  

@override final  int bookingId;
 final  BookingStatus bookingStatus;

/// Create a copy of BookingDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateBookingStatusCopyWith<_UpdateBookingStatus> get copyWith => __$UpdateBookingStatusCopyWithImpl<_UpdateBookingStatus>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateBookingStatus&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.bookingStatus, bookingStatus) || other.bookingStatus == bookingStatus));
}


@override
int get hashCode {
    return Object.hash(runtimeType,bookingId,bookingStatus);
}

@override
String toString() {
    return 'BookingDetailsEvent.updateBookingStatus(bookingId: $bookingId, bookingStatus: $bookingStatus)';
}


}

/// @nodoc
abstract mixin class _$UpdateBookingStatusCopyWith<$Res> implements $BookingDetailsEventCopyWith<$Res> {
  factory _$UpdateBookingStatusCopyWith(_UpdateBookingStatus value, $Res Function(_UpdateBookingStatus) _then) = __$UpdateBookingStatusCopyWithImpl;
@override @useResult
$Res call({
 int bookingId, BookingStatus bookingStatus
});




}
/// @nodoc
class __$UpdateBookingStatusCopyWithImpl<$Res>
    implements _$UpdateBookingStatusCopyWith<$Res> {
  __$UpdateBookingStatusCopyWithImpl(this._self, this._then);

  final _UpdateBookingStatus _self;
  final $Res Function(_UpdateBookingStatus) _then;

/// Create a copy of BookingDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookingId = null,Object? bookingStatus = null,}) {
  return _then(_UpdateBookingStatus(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,bookingStatus: null == bookingStatus ? _self.bookingStatus : bookingStatus // ignore: cast_nullable_to_non_nullable
as BookingStatus,
  ));
}


}

/// @nodoc


class _UpdatePayment implements BookingDetailsEvent {
  const _UpdatePayment({required this.bookingId, required this.amount, required this.accountId, this.paymentDate, this.useSecurityRefund = false, this.note});
  

@override final  int bookingId;
 final  int amount;
 final  int accountId;
 final  String? paymentDate;
@JsonKey() final  bool useSecurityRefund;
 final  String? note;

/// Create a copy of BookingDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdatePaymentCopyWith<_UpdatePayment> get copyWith => __$UpdatePaymentCopyWithImpl<_UpdatePayment>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdatePayment&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.paymentDate, paymentDate) || other.paymentDate == paymentDate)&&(identical(other.useSecurityRefund, useSecurityRefund) || other.useSecurityRefund == useSecurityRefund)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode {
    return Object.hash(runtimeType,bookingId,amount,accountId,paymentDate,useSecurityRefund,note);
}

@override
String toString() {
    return 'BookingDetailsEvent.updatePayment(bookingId: $bookingId, amount: $amount, accountId: $accountId, paymentDate: $paymentDate, useSecurityRefund: $useSecurityRefund, note: $note)';
}


}

/// @nodoc
abstract mixin class _$UpdatePaymentCopyWith<$Res> implements $BookingDetailsEventCopyWith<$Res> {
  factory _$UpdatePaymentCopyWith(_UpdatePayment value, $Res Function(_UpdatePayment) _then) = __$UpdatePaymentCopyWithImpl;
@override @useResult
$Res call({
 int bookingId, int amount, int accountId, String? paymentDate, bool useSecurityRefund, String? note
});




}
/// @nodoc
class __$UpdatePaymentCopyWithImpl<$Res>
    implements _$UpdatePaymentCopyWith<$Res> {
  __$UpdatePaymentCopyWithImpl(this._self, this._then);

  final _UpdatePayment _self;
  final $Res Function(_UpdatePayment) _then;

/// Create a copy of BookingDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookingId = null,Object? amount = null,Object? accountId = null,Object? paymentDate = freezed,Object? useSecurityRefund = null,Object? note = freezed,}) {
  return _then(_UpdatePayment(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as int,paymentDate: freezed == paymentDate ? _self.paymentDate : paymentDate // ignore: cast_nullable_to_non_nullable
as String?,useSecurityRefund: null == useSecurityRefund ? _self.useSecurityRefund : useSecurityRefund // ignore: cast_nullable_to_non_nullable
as bool,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _DeletePayment implements BookingDetailsEvent {
  const _DeletePayment({required this.bookingId, required this.paymentId});
  

@override final  int bookingId;
 final  int paymentId;

/// Create a copy of BookingDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeletePaymentCopyWith<_DeletePayment> get copyWith => __$DeletePaymentCopyWithImpl<_DeletePayment>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeletePayment&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,bookingId,paymentId);
}

@override
String toString() {
    return 'BookingDetailsEvent.deletePayment(bookingId: $bookingId, paymentId: $paymentId)';
}


}

/// @nodoc
abstract mixin class _$DeletePaymentCopyWith<$Res> implements $BookingDetailsEventCopyWith<$Res> {
  factory _$DeletePaymentCopyWith(_DeletePayment value, $Res Function(_DeletePayment) _then) = __$DeletePaymentCopyWithImpl;
@override @useResult
$Res call({
 int bookingId, int paymentId
});




}
/// @nodoc
class __$DeletePaymentCopyWithImpl<$Res>
    implements _$DeletePaymentCopyWith<$Res> {
  __$DeletePaymentCopyWithImpl(this._self, this._then);

  final _DeletePayment _self;
  final $Res Function(_DeletePayment) _then;

/// Create a copy of BookingDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookingId = null,Object? paymentId = null,}) {
  return _then(_DeletePayment(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,paymentId: null == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _CancelBooking implements BookingDetailsEvent {
  const _CancelBooking({required this.bookingId, this.refundAmount, this.accountId, this.paymentDate});
  

@override final  int bookingId;
 final  int? refundAmount;
 final  int? accountId;
 final  String? paymentDate;

/// Create a copy of BookingDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CancelBookingCopyWith<_CancelBooking> get copyWith => __$CancelBookingCopyWithImpl<_CancelBooking>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CancelBooking&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.refundAmount, refundAmount) || other.refundAmount == refundAmount)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.paymentDate, paymentDate) || other.paymentDate == paymentDate));
}


@override
int get hashCode {
    return Object.hash(runtimeType,bookingId,refundAmount,accountId,paymentDate);
}

@override
String toString() {
    return 'BookingDetailsEvent.cancelBooking(bookingId: $bookingId, refundAmount: $refundAmount, accountId: $accountId, paymentDate: $paymentDate)';
}


}

/// @nodoc
abstract mixin class _$CancelBookingCopyWith<$Res> implements $BookingDetailsEventCopyWith<$Res> {
  factory _$CancelBookingCopyWith(_CancelBooking value, $Res Function(_CancelBooking) _then) = __$CancelBookingCopyWithImpl;
@override @useResult
$Res call({
 int bookingId, int? refundAmount, int? accountId, String? paymentDate
});




}
/// @nodoc
class __$CancelBookingCopyWithImpl<$Res>
    implements _$CancelBookingCopyWith<$Res> {
  __$CancelBookingCopyWithImpl(this._self, this._then);

  final _CancelBooking _self;
  final $Res Function(_CancelBooking) _then;

/// Create a copy of BookingDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookingId = null,Object? refundAmount = freezed,Object? accountId = freezed,Object? paymentDate = freezed,}) {
  return _then(_CancelBooking(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,refundAmount: freezed == refundAmount ? _self.refundAmount : refundAmount // ignore: cast_nullable_to_non_nullable
as int?,accountId: freezed == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as int?,paymentDate: freezed == paymentDate ? _self.paymentDate : paymentDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _DeleteBooking implements BookingDetailsEvent {
  const _DeleteBooking(this.bookingId);
  

@override final  int bookingId;

/// Create a copy of BookingDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteBookingCopyWith<_DeleteBooking> get copyWith => __$DeleteBookingCopyWithImpl<_DeleteBooking>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteBooking&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,bookingId);
}

@override
String toString() {
    return 'BookingDetailsEvent.deleteBooking(bookingId: $bookingId)';
}


}

/// @nodoc
abstract mixin class _$DeleteBookingCopyWith<$Res> implements $BookingDetailsEventCopyWith<$Res> {
  factory _$DeleteBookingCopyWith(_DeleteBooking value, $Res Function(_DeleteBooking) _then) = __$DeleteBookingCopyWithImpl;
@override @useResult
$Res call({
 int bookingId
});




}
/// @nodoc
class __$DeleteBookingCopyWithImpl<$Res>
    implements _$DeleteBookingCopyWith<$Res> {
  __$DeleteBookingCopyWithImpl(this._self, this._then);

  final _DeleteBooking _self;
  final $Res Function(_DeleteBooking) _then;

/// Create a copy of BookingDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookingId = null,}) {
  return _then(_DeleteBooking(
null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _AddRefund implements BookingDetailsEvent {
  const _AddRefund({required this.bookingId, required this.amount, required this.accountId, this.refundReason, this.paymentDate});
  

@override final  int bookingId;
 final  int amount;
 final  int accountId;
 final  String? refundReason;
 final  String? paymentDate;

/// Create a copy of BookingDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddRefundCopyWith<_AddRefund> get copyWith => __$AddRefundCopyWithImpl<_AddRefund>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddRefund&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.refundReason, refundReason) || other.refundReason == refundReason)&&(identical(other.paymentDate, paymentDate) || other.paymentDate == paymentDate));
}


@override
int get hashCode {
    return Object.hash(runtimeType,bookingId,amount,accountId,refundReason,paymentDate);
}

@override
String toString() {
    return 'BookingDetailsEvent.addRefund(bookingId: $bookingId, amount: $amount, accountId: $accountId, refundReason: $refundReason, paymentDate: $paymentDate)';
}


}

/// @nodoc
abstract mixin class _$AddRefundCopyWith<$Res> implements $BookingDetailsEventCopyWith<$Res> {
  factory _$AddRefundCopyWith(_AddRefund value, $Res Function(_AddRefund) _then) = __$AddRefundCopyWithImpl;
@override @useResult
$Res call({
 int bookingId, int amount, int accountId, String? refundReason, String? paymentDate
});




}
/// @nodoc
class __$AddRefundCopyWithImpl<$Res>
    implements _$AddRefundCopyWith<$Res> {
  __$AddRefundCopyWithImpl(this._self, this._then);

  final _AddRefund _self;
  final $Res Function(_AddRefund) _then;

/// Create a copy of BookingDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookingId = null,Object? amount = null,Object? accountId = null,Object? refundReason = freezed,Object? paymentDate = freezed,}) {
  return _then(_AddRefund(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as int,refundReason: freezed == refundReason ? _self.refundReason : refundReason // ignore: cast_nullable_to_non_nullable
as String?,paymentDate: freezed == paymentDate ? _self.paymentDate : paymentDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _DeleteRefund implements BookingDetailsEvent {
  const _DeleteRefund({required this.bookingId, required this.refundId});
  

@override final  int bookingId;
 final  int refundId;

/// Create a copy of BookingDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteRefundCopyWith<_DeleteRefund> get copyWith => __$DeleteRefundCopyWithImpl<_DeleteRefund>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteRefund&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.refundId, refundId) || other.refundId == refundId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,bookingId,refundId);
}

@override
String toString() {
    return 'BookingDetailsEvent.deleteRefund(bookingId: $bookingId, refundId: $refundId)';
}


}

/// @nodoc
abstract mixin class _$DeleteRefundCopyWith<$Res> implements $BookingDetailsEventCopyWith<$Res> {
  factory _$DeleteRefundCopyWith(_DeleteRefund value, $Res Function(_DeleteRefund) _then) = __$DeleteRefundCopyWithImpl;
@override @useResult
$Res call({
 int bookingId, int refundId
});




}
/// @nodoc
class __$DeleteRefundCopyWithImpl<$Res>
    implements _$DeleteRefundCopyWith<$Res> {
  __$DeleteRefundCopyWithImpl(this._self, this._then);

  final _DeleteRefund _self;
  final $Res Function(_DeleteRefund) _then;

/// Create a copy of BookingDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookingId = null,Object? refundId = null,}) {
  return _then(_DeleteRefund(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,refundId: null == refundId ? _self.refundId : refundId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _UpdateSecurityPaidStatus implements BookingDetailsEvent {
  const _UpdateSecurityPaidStatus({required this.bookingId, required this.isPaid, this.accountId, this.paidDate, this.deliveryStatus});
  

@override final  int bookingId;
 final  bool isPaid;
 final  int? accountId;
 final  DateTime? paidDate;
 final  DeliveryStatus? deliveryStatus;

/// Create a copy of BookingDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateSecurityPaidStatusCopyWith<_UpdateSecurityPaidStatus> get copyWith => __$UpdateSecurityPaidStatusCopyWithImpl<_UpdateSecurityPaidStatus>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateSecurityPaidStatus&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.isPaid, isPaid) || other.isPaid == isPaid)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.paidDate, paidDate) || other.paidDate == paidDate)&&(identical(other.deliveryStatus, deliveryStatus) || other.deliveryStatus == deliveryStatus));
}


@override
int get hashCode {
    return Object.hash(runtimeType,bookingId,isPaid,accountId,paidDate,deliveryStatus);
}

@override
String toString() {
    return 'BookingDetailsEvent.updateSecurityPaidStatus(bookingId: $bookingId, isPaid: $isPaid, accountId: $accountId, paidDate: $paidDate, deliveryStatus: $deliveryStatus)';
}


}

/// @nodoc
abstract mixin class _$UpdateSecurityPaidStatusCopyWith<$Res> implements $BookingDetailsEventCopyWith<$Res> {
  factory _$UpdateSecurityPaidStatusCopyWith(_UpdateSecurityPaidStatus value, $Res Function(_UpdateSecurityPaidStatus) _then) = __$UpdateSecurityPaidStatusCopyWithImpl;
@override @useResult
$Res call({
 int bookingId, bool isPaid, int? accountId, DateTime? paidDate, DeliveryStatus? deliveryStatus
});




}
/// @nodoc
class __$UpdateSecurityPaidStatusCopyWithImpl<$Res>
    implements _$UpdateSecurityPaidStatusCopyWith<$Res> {
  __$UpdateSecurityPaidStatusCopyWithImpl(this._self, this._then);

  final _UpdateSecurityPaidStatus _self;
  final $Res Function(_UpdateSecurityPaidStatus) _then;

/// Create a copy of BookingDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookingId = null,Object? isPaid = null,Object? accountId = freezed,Object? paidDate = freezed,Object? deliveryStatus = freezed,}) {
  return _then(_UpdateSecurityPaidStatus(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,isPaid: null == isPaid ? _self.isPaid : isPaid // ignore: cast_nullable_to_non_nullable
as bool,accountId: freezed == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as int?,paidDate: freezed == paidDate ? _self.paidDate : paidDate // ignore: cast_nullable_to_non_nullable
as DateTime?,deliveryStatus: freezed == deliveryStatus ? _self.deliveryStatus : deliveryStatus // ignore: cast_nullable_to_non_nullable
as DeliveryStatus?,
  ));
}


}

/// @nodoc


class _UpdateSecurityRefund implements BookingDetailsEvent {
  const _UpdateSecurityRefund({required this.bookingId, this.refundAmount, this.deductionAmount, required this.accountId, this.note, this.paymentDate});
  

@override final  int bookingId;
 final  int? refundAmount;
 final  int? deductionAmount;
 final  int accountId;
 final  String? note;
 final  String? paymentDate;

/// Create a copy of BookingDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateSecurityRefundCopyWith<_UpdateSecurityRefund> get copyWith => __$UpdateSecurityRefundCopyWithImpl<_UpdateSecurityRefund>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateSecurityRefund&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.refundAmount, refundAmount) || other.refundAmount == refundAmount)&&(identical(other.deductionAmount, deductionAmount) || other.deductionAmount == deductionAmount)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.note, note) || other.note == note)&&(identical(other.paymentDate, paymentDate) || other.paymentDate == paymentDate));
}


@override
int get hashCode {
    return Object.hash(runtimeType,bookingId,refundAmount,deductionAmount,accountId,note,paymentDate);
}

@override
String toString() {
    return 'BookingDetailsEvent.updateSecurityRefund(bookingId: $bookingId, refundAmount: $refundAmount, deductionAmount: $deductionAmount, accountId: $accountId, note: $note, paymentDate: $paymentDate)';
}


}

/// @nodoc
abstract mixin class _$UpdateSecurityRefundCopyWith<$Res> implements $BookingDetailsEventCopyWith<$Res> {
  factory _$UpdateSecurityRefundCopyWith(_UpdateSecurityRefund value, $Res Function(_UpdateSecurityRefund) _then) = __$UpdateSecurityRefundCopyWithImpl;
@override @useResult
$Res call({
 int bookingId, int? refundAmount, int? deductionAmount, int accountId, String? note, String? paymentDate
});




}
/// @nodoc
class __$UpdateSecurityRefundCopyWithImpl<$Res>
    implements _$UpdateSecurityRefundCopyWith<$Res> {
  __$UpdateSecurityRefundCopyWithImpl(this._self, this._then);

  final _UpdateSecurityRefund _self;
  final $Res Function(_UpdateSecurityRefund) _then;

/// Create a copy of BookingDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookingId = null,Object? refundAmount = freezed,Object? deductionAmount = freezed,Object? accountId = null,Object? note = freezed,Object? paymentDate = freezed,}) {
  return _then(_UpdateSecurityRefund(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,refundAmount: freezed == refundAmount ? _self.refundAmount : refundAmount // ignore: cast_nullable_to_non_nullable
as int?,deductionAmount: freezed == deductionAmount ? _self.deductionAmount : deductionAmount // ignore: cast_nullable_to_non_nullable
as int?,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as int,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,paymentDate: freezed == paymentDate ? _self.paymentDate : paymentDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _DeleteSecurityRefundedPayment implements BookingDetailsEvent {
  const _DeleteSecurityRefundedPayment({required this.bookingId, required this.paymentId, required this.securityPaymentType});
  

@override final  int bookingId;
 final  int paymentId;
 final  SecurityPaymentHistoryType securityPaymentType;

/// Create a copy of BookingDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteSecurityRefundedPaymentCopyWith<_DeleteSecurityRefundedPayment> get copyWith => __$DeleteSecurityRefundedPaymentCopyWithImpl<_DeleteSecurityRefundedPayment>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteSecurityRefundedPayment&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.securityPaymentType, securityPaymentType) || other.securityPaymentType == securityPaymentType));
}


@override
int get hashCode {
    return Object.hash(runtimeType,bookingId,paymentId,securityPaymentType);
}

@override
String toString() {
    return 'BookingDetailsEvent.deleteSecurityRefundedPayment(bookingId: $bookingId, paymentId: $paymentId, securityPaymentType: $securityPaymentType)';
}


}

/// @nodoc
abstract mixin class _$DeleteSecurityRefundedPaymentCopyWith<$Res> implements $BookingDetailsEventCopyWith<$Res> {
  factory _$DeleteSecurityRefundedPaymentCopyWith(_DeleteSecurityRefundedPayment value, $Res Function(_DeleteSecurityRefundedPayment) _then) = __$DeleteSecurityRefundedPaymentCopyWithImpl;
@override @useResult
$Res call({
 int bookingId, int paymentId, SecurityPaymentHistoryType securityPaymentType
});




}
/// @nodoc
class __$DeleteSecurityRefundedPaymentCopyWithImpl<$Res>
    implements _$DeleteSecurityRefundedPaymentCopyWith<$Res> {
  __$DeleteSecurityRefundedPaymentCopyWithImpl(this._self, this._then);

  final _DeleteSecurityRefundedPayment _self;
  final $Res Function(_DeleteSecurityRefundedPayment) _then;

/// Create a copy of BookingDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookingId = null,Object? paymentId = null,Object? securityPaymentType = null,}) {
  return _then(_DeleteSecurityRefundedPayment(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,paymentId: null == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as int,securityPaymentType: null == securityPaymentType ? _self.securityPaymentType : securityPaymentType // ignore: cast_nullable_to_non_nullable
as SecurityPaymentHistoryType,
  ));
}


}

/// @nodoc


class _UpdatePartialReturn implements BookingDetailsEvent {
  const _UpdatePartialReturn({required this.bookingId, required  List<int> returnedProductIds, required  List<int> notReturnedProductIds, required this.newReturnDate}): _returnedProductIds = returnedProductIds,_notReturnedProductIds = notReturnedProductIds;
  

@override final  int bookingId;
 final  List<int> _returnedProductIds;
 List<int> get returnedProductIds {
  if (_returnedProductIds is EqualUnmodifiableListView) return _returnedProductIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_returnedProductIds);
}

 final  List<int> _notReturnedProductIds;
 List<int> get notReturnedProductIds {
  if (_notReturnedProductIds is EqualUnmodifiableListView) return _notReturnedProductIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notReturnedProductIds);
}

 final  String? newReturnDate;

/// Create a copy of BookingDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdatePartialReturnCopyWith<_UpdatePartialReturn> get copyWith => __$UpdatePartialReturnCopyWithImpl<_UpdatePartialReturn>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdatePartialReturn&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&const DeepCollectionEquality().equals(other.returnedProductIds, _returnedProductIds)&&const DeepCollectionEquality().equals(other.notReturnedProductIds, _notReturnedProductIds)&&(identical(other.newReturnDate, newReturnDate) || other.newReturnDate == newReturnDate));
}


@override
int get hashCode {
    return Object.hash(runtimeType,bookingId,const DeepCollectionEquality().hash(_returnedProductIds),const DeepCollectionEquality().hash(_notReturnedProductIds),newReturnDate);
}

@override
String toString() {
    return 'BookingDetailsEvent.updatePartialReturn(bookingId: $bookingId, returnedProductIds: $returnedProductIds, notReturnedProductIds: $notReturnedProductIds, newReturnDate: $newReturnDate)';
}


}

/// @nodoc
abstract mixin class _$UpdatePartialReturnCopyWith<$Res> implements $BookingDetailsEventCopyWith<$Res> {
  factory _$UpdatePartialReturnCopyWith(_UpdatePartialReturn value, $Res Function(_UpdatePartialReturn) _then) = __$UpdatePartialReturnCopyWithImpl;
@override @useResult
$Res call({
 int bookingId, List<int> returnedProductIds, List<int> notReturnedProductIds, String? newReturnDate
});




}
/// @nodoc
class __$UpdatePartialReturnCopyWithImpl<$Res>
    implements _$UpdatePartialReturnCopyWith<$Res> {
  __$UpdatePartialReturnCopyWithImpl(this._self, this._then);

  final _UpdatePartialReturn _self;
  final $Res Function(_UpdatePartialReturn) _then;

/// Create a copy of BookingDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookingId = null,Object? returnedProductIds = null,Object? notReturnedProductIds = null,Object? newReturnDate = freezed,}) {
  return _then(_UpdatePartialReturn(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,returnedProductIds: null == returnedProductIds ? _self._returnedProductIds : returnedProductIds // ignore: cast_nullable_to_non_nullable
as List<int>,notReturnedProductIds: null == notReturnedProductIds ? _self._notReturnedProductIds : notReturnedProductIds // ignore: cast_nullable_to_non_nullable
as List<int>,newReturnDate: freezed == newReturnDate ? _self.newReturnDate : newReturnDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$BookingDetailsState {

/// The booking being shown, set as soon as its load starts.
 int? get bookingId;/// Its details; `null` until loaded.
 BookingDetailsEntity? get booking; bool get isLoading;/// Why the details couldn't be loaded.
 String? get loadError;/// An action (payment, status, delete…) is running on this booking.
 bool get isUpdating;/// How the last action ended. It may belong to a booking that is no
/// longer the one shown, so check its `bookingId`.
 BookingDetailsOutcome? get outcome;
/// Create a copy of BookingDetailsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingDetailsStateCopyWith<BookingDetailsState> get copyWith => _$BookingDetailsStateCopyWithImpl<BookingDetailsState>(this as BookingDetailsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BookingDetailsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingDetailsState&&(identical(other.bookingId, _this.bookingId) || other.bookingId == _this.bookingId)&&(identical(other.booking, _this.booking) || other.booking == _this.booking)&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.loadError, _this.loadError) || other.loadError == _this.loadError)&&(identical(other.isUpdating, _this.isUpdating) || other.isUpdating == _this.isUpdating)&&(identical(other.outcome, _this.outcome) || other.outcome == _this.outcome));
}


@override
int get hashCode {
  final _this = this as BookingDetailsState;
  return Object.hash(runtimeType,_this.bookingId,_this.booking,_this.isLoading,_this.loadError,_this.isUpdating,_this.outcome);
}

@override
String toString() {
  final _this = this as BookingDetailsState;
  return 'BookingDetailsState(bookingId: ${_this.bookingId}, booking: ${_this.booking}, isLoading: ${_this.isLoading}, loadError: ${_this.loadError}, isUpdating: ${_this.isUpdating}, outcome: ${_this.outcome})';
}


}

/// @nodoc
abstract mixin class $BookingDetailsStateCopyWith<$Res>  {
  factory $BookingDetailsStateCopyWith(BookingDetailsState value, $Res Function(BookingDetailsState) _then) = _$BookingDetailsStateCopyWithImpl;
@useResult
$Res call({
 int? bookingId, BookingDetailsEntity? booking, bool isLoading, String? loadError, bool isUpdating, BookingDetailsOutcome? outcome
});


$BookingDetailsEntityCopyWith<$Res>? get booking;$BookingDetailsOutcomeCopyWith<$Res>? get outcome;

}
/// @nodoc
class _$BookingDetailsStateCopyWithImpl<$Res>
    implements $BookingDetailsStateCopyWith<$Res> {
  _$BookingDetailsStateCopyWithImpl(this._self, this._then);

  final BookingDetailsState _self;
  final $Res Function(BookingDetailsState) _then;

/// Create a copy of BookingDetailsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bookingId = freezed,Object? booking = freezed,Object? isLoading = null,Object? loadError = freezed,Object? isUpdating = null,Object? outcome = freezed,}) {
  return _then(BookingDetailsState(
bookingId: freezed == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int?,booking: freezed == booking ? _self.booking : booking // ignore: cast_nullable_to_non_nullable
as BookingDetailsEntity?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,loadError: freezed == loadError ? _self.loadError : loadError // ignore: cast_nullable_to_non_nullable
as String?,isUpdating: null == isUpdating ? _self.isUpdating : isUpdating // ignore: cast_nullable_to_non_nullable
as bool,outcome: freezed == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as BookingDetailsOutcome?,
  ));
}
/// Create a copy of BookingDetailsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingDetailsEntityCopyWith<$Res>? get booking {
    if (_self.booking == null) {
    return null;
  }

  return $BookingDetailsEntityCopyWith<$Res>(_self.booking!, (value) {
    return _then(_self.copyWith(booking: value));
  });
}/// Create a copy of BookingDetailsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingDetailsOutcomeCopyWith<$Res>? get outcome {
    if (_self.outcome == null) {
    return null;
  }

  return $BookingDetailsOutcomeCopyWith<$Res>(_self.outcome!, (value) {
    return _then(_self.copyWith(outcome: value));
  });
}
}


/// Adds pattern-matching-related methods to [BookingDetailsState].
extension BookingDetailsStatePatterns on BookingDetailsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingDetailsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingDetailsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingDetailsState value)  $default,){
final _that = this;
switch (_that) {
case _BookingDetailsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingDetailsState value)?  $default,){
final _that = this;
switch (_that) {
case _BookingDetailsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? bookingId,  BookingDetailsEntity? booking,  bool isLoading,  String? loadError,  bool isUpdating,  BookingDetailsOutcome? outcome)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingDetailsState() when $default != null:
return $default(_that.bookingId,_that.booking,_that.isLoading,_that.loadError,_that.isUpdating,_that.outcome);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? bookingId,  BookingDetailsEntity? booking,  bool isLoading,  String? loadError,  bool isUpdating,  BookingDetailsOutcome? outcome)  $default,) {final _that = this;
switch (_that) {
case _BookingDetailsState():
return $default(_that.bookingId,_that.booking,_that.isLoading,_that.loadError,_that.isUpdating,_that.outcome);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? bookingId,  BookingDetailsEntity? booking,  bool isLoading,  String? loadError,  bool isUpdating,  BookingDetailsOutcome? outcome)?  $default,) {final _that = this;
switch (_that) {
case _BookingDetailsState() when $default != null:
return $default(_that.bookingId,_that.booking,_that.isLoading,_that.loadError,_that.isUpdating,_that.outcome);case _:
  return null;

}
}

}

/// @nodoc


class _BookingDetailsState implements BookingDetailsState {
  const _BookingDetailsState({this.bookingId, this.booking, this.isLoading = false, this.loadError, this.isUpdating = false, this.outcome});
  

/// The booking being shown, set as soon as its load starts.
@override final  int? bookingId;
/// Its details; `null` until loaded.
@override final  BookingDetailsEntity? booking;
@override@JsonKey() final  bool isLoading;
/// Why the details couldn't be loaded.
@override final  String? loadError;
/// An action (payment, status, delete…) is running on this booking.
@override@JsonKey() final  bool isUpdating;
/// How the last action ended. It may belong to a booking that is no
/// longer the one shown, so check its `bookingId`.
@override final  BookingDetailsOutcome? outcome;

/// Create a copy of BookingDetailsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingDetailsStateCopyWith<_BookingDetailsState> get copyWith => __$BookingDetailsStateCopyWithImpl<_BookingDetailsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingDetailsState&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.booking, booking) || other.booking == booking)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.loadError, loadError) || other.loadError == loadError)&&(identical(other.isUpdating, isUpdating) || other.isUpdating == isUpdating)&&(identical(other.outcome, outcome) || other.outcome == outcome));
}


@override
int get hashCode {
    return Object.hash(runtimeType,bookingId,booking,isLoading,loadError,isUpdating,outcome);
}

@override
String toString() {
    return 'BookingDetailsState(bookingId: $bookingId, booking: $booking, isLoading: $isLoading, loadError: $loadError, isUpdating: $isUpdating, outcome: $outcome)';
}


}

/// @nodoc
abstract mixin class _$BookingDetailsStateCopyWith<$Res> implements $BookingDetailsStateCopyWith<$Res> {
  factory _$BookingDetailsStateCopyWith(_BookingDetailsState value, $Res Function(_BookingDetailsState) _then) = __$BookingDetailsStateCopyWithImpl;
@override @useResult
$Res call({
 int? bookingId, BookingDetailsEntity? booking, bool isLoading, String? loadError, bool isUpdating, BookingDetailsOutcome? outcome
});


@override $BookingDetailsEntityCopyWith<$Res>? get booking;@override $BookingDetailsOutcomeCopyWith<$Res>? get outcome;

}
/// @nodoc
class __$BookingDetailsStateCopyWithImpl<$Res>
    implements _$BookingDetailsStateCopyWith<$Res> {
  __$BookingDetailsStateCopyWithImpl(this._self, this._then);

  final _BookingDetailsState _self;
  final $Res Function(_BookingDetailsState) _then;

/// Create a copy of BookingDetailsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookingId = freezed,Object? booking = freezed,Object? isLoading = null,Object? loadError = freezed,Object? isUpdating = null,Object? outcome = freezed,}) {
  return _then(_BookingDetailsState(
bookingId: freezed == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int?,booking: freezed == booking ? _self.booking : booking // ignore: cast_nullable_to_non_nullable
as BookingDetailsEntity?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,loadError: freezed == loadError ? _self.loadError : loadError // ignore: cast_nullable_to_non_nullable
as String?,isUpdating: null == isUpdating ? _self.isUpdating : isUpdating // ignore: cast_nullable_to_non_nullable
as bool,outcome: freezed == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as BookingDetailsOutcome?,
  ));
}

/// Create a copy of BookingDetailsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingDetailsEntityCopyWith<$Res>? get booking {
    if (_self.booking == null) {
    return null;
  }

  return $BookingDetailsEntityCopyWith<$Res>(_self.booking!, (value) {
    return _then(_self.copyWith(booking: value));
  });
}/// Create a copy of BookingDetailsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingDetailsOutcomeCopyWith<$Res>? get outcome {
    if (_self.outcome == null) {
    return null;
  }

  return $BookingDetailsOutcomeCopyWith<$Res>(_self.outcome!, (value) {
    return _then(_self.copyWith(outcome: value));
  });
}
}

/// @nodoc
mixin _$BookingDetailsOutcome {

 int get bookingId; String? get message;
/// Create a copy of BookingDetailsOutcome
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingDetailsOutcomeCopyWith<BookingDetailsOutcome> get copyWith => _$BookingDetailsOutcomeCopyWithImpl<BookingDetailsOutcome>(this as BookingDetailsOutcome, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BookingDetailsOutcome;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingDetailsOutcome&&(identical(other.bookingId, _this.bookingId) || other.bookingId == _this.bookingId)&&(identical(other.message, _this.message) || other.message == _this.message));
}


@override
int get hashCode {
  final _this = this as BookingDetailsOutcome;
  return Object.hash(runtimeType,_this.bookingId,_this.message);
}

@override
String toString() {
  final _this = this as BookingDetailsOutcome;
  return 'BookingDetailsOutcome(bookingId: ${_this.bookingId}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $BookingDetailsOutcomeCopyWith<$Res>  {
  factory $BookingDetailsOutcomeCopyWith(BookingDetailsOutcome value, $Res Function(BookingDetailsOutcome) _then) = _$BookingDetailsOutcomeCopyWithImpl;
@useResult
$Res call({
 int bookingId, String message
});




}
/// @nodoc
class _$BookingDetailsOutcomeCopyWithImpl<$Res>
    implements $BookingDetailsOutcomeCopyWith<$Res> {
  _$BookingDetailsOutcomeCopyWithImpl(this._self, this._then);

  final BookingDetailsOutcome _self;
  final $Res Function(BookingDetailsOutcome) _then;

/// Create a copy of BookingDetailsOutcome
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bookingId = null,Object? message = null,}) {
  return _then(_self.copyWith(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message! : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingDetailsOutcome].
extension BookingDetailsOutcomePatterns on BookingDetailsOutcome {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( BookingDetailsSuccess value)?  success,TResult Function( BookingDetailsFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case BookingDetailsSuccess() when success != null:
return success(_that);case BookingDetailsFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( BookingDetailsSuccess value)  success,required TResult Function( BookingDetailsFailure value)  failure,}){
final _that = this;
switch (_that) {
case BookingDetailsSuccess():
return success(_that);case BookingDetailsFailure():
return failure(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( BookingDetailsSuccess value)?  success,TResult? Function( BookingDetailsFailure value)?  failure,}){
final _that = this;
switch (_that) {
case BookingDetailsSuccess() when success != null:
return success(_that);case BookingDetailsFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int bookingId,  String? message,  bool closesDetails)?  success,TResult Function( int bookingId,  String message,  bool mayHaveChanged,  dynamic error,  List<ProductInfoEntity>? products)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case BookingDetailsSuccess() when success != null:
return success(_that.bookingId,_that.message,_that.closesDetails);case BookingDetailsFailure() when failure != null:
return failure(_that.bookingId,_that.message,_that.mayHaveChanged,_that.error,_that.products);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int bookingId,  String? message,  bool closesDetails)  success,required TResult Function( int bookingId,  String message,  bool mayHaveChanged,  dynamic error,  List<ProductInfoEntity>? products)  failure,}) {final _that = this;
switch (_that) {
case BookingDetailsSuccess():
return success(_that.bookingId,_that.message,_that.closesDetails);case BookingDetailsFailure():
return failure(_that.bookingId,_that.message,_that.mayHaveChanged,_that.error,_that.products);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int bookingId,  String? message,  bool closesDetails)?  success,TResult? Function( int bookingId,  String message,  bool mayHaveChanged,  dynamic error,  List<ProductInfoEntity>? products)?  failure,}) {final _that = this;
switch (_that) {
case BookingDetailsSuccess() when success != null:
return success(_that.bookingId,_that.message,_that.closesDetails);case BookingDetailsFailure() when failure != null:
return failure(_that.bookingId,_that.message,_that.mayHaveChanged,_that.error,_that.products);case _:
  return null;

}
}

}

/// @nodoc


class BookingDetailsSuccess implements BookingDetailsOutcome {
  const BookingDetailsSuccess(this.bookingId, {this.message, this.closesDetails = false});
  

@override final  int bookingId;
@override final  String? message;
@JsonKey() final  bool closesDetails;

/// Create a copy of BookingDetailsOutcome
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingDetailsSuccessCopyWith<BookingDetailsSuccess> get copyWith => _$BookingDetailsSuccessCopyWithImpl<BookingDetailsSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingDetailsSuccess&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.message, message) || other.message == message)&&(identical(other.closesDetails, closesDetails) || other.closesDetails == closesDetails));
}


@override
int get hashCode {
    return Object.hash(runtimeType,bookingId,message,closesDetails);
}

@override
String toString() {
    return 'BookingDetailsOutcome.success(bookingId: $bookingId, message: $message, closesDetails: $closesDetails)';
}


}

/// @nodoc
abstract mixin class $BookingDetailsSuccessCopyWith<$Res> implements $BookingDetailsOutcomeCopyWith<$Res> {
  factory $BookingDetailsSuccessCopyWith(BookingDetailsSuccess value, $Res Function(BookingDetailsSuccess) _then) = _$BookingDetailsSuccessCopyWithImpl;
@override @useResult
$Res call({
 int bookingId, String? message, bool closesDetails
});




}
/// @nodoc
class _$BookingDetailsSuccessCopyWithImpl<$Res>
    implements $BookingDetailsSuccessCopyWith<$Res> {
  _$BookingDetailsSuccessCopyWithImpl(this._self, this._then);

  final BookingDetailsSuccess _self;
  final $Res Function(BookingDetailsSuccess) _then;

/// Create a copy of BookingDetailsOutcome
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookingId = null,Object? message = freezed,Object? closesDetails = null,}) {
  return _then(BookingDetailsSuccess(
null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,closesDetails: null == closesDetails ? _self.closesDetails : closesDetails // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class BookingDetailsFailure implements BookingDetailsOutcome {
  const BookingDetailsFailure(this.bookingId, this.message, {this.mayHaveChanged = false, this.error,  List<ProductInfoEntity>? products}): _products = products;
  

@override final  int bookingId;
@override final  String message;
@JsonKey() final  bool mayHaveChanged;
 final  dynamic error;
 final  List<ProductInfoEntity>? _products;
 List<ProductInfoEntity>? get products {
  final value = _products;
  if (value == null) return null;
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of BookingDetailsOutcome
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingDetailsFailureCopyWith<BookingDetailsFailure> get copyWith => _$BookingDetailsFailureCopyWithImpl<BookingDetailsFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingDetailsFailure&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.message, message) || other.message == message)&&(identical(other.mayHaveChanged, mayHaveChanged) || other.mayHaveChanged == mayHaveChanged)&&const DeepCollectionEquality().equals(other.error, error)&&const DeepCollectionEquality().equals(other.products, _products));
}


@override
int get hashCode {
    return Object.hash(runtimeType,bookingId,message,mayHaveChanged,const DeepCollectionEquality().hash(error),const DeepCollectionEquality().hash(_products));
}

@override
String toString() {
    return 'BookingDetailsOutcome.failure(bookingId: $bookingId, message: $message, mayHaveChanged: $mayHaveChanged, error: $error, products: $products)';
}


}

/// @nodoc
abstract mixin class $BookingDetailsFailureCopyWith<$Res> implements $BookingDetailsOutcomeCopyWith<$Res> {
  factory $BookingDetailsFailureCopyWith(BookingDetailsFailure value, $Res Function(BookingDetailsFailure) _then) = _$BookingDetailsFailureCopyWithImpl;
@override @useResult
$Res call({
 int bookingId, String message, bool mayHaveChanged, dynamic error, List<ProductInfoEntity>? products
});




}
/// @nodoc
class _$BookingDetailsFailureCopyWithImpl<$Res>
    implements $BookingDetailsFailureCopyWith<$Res> {
  _$BookingDetailsFailureCopyWithImpl(this._self, this._then);

  final BookingDetailsFailure _self;
  final $Res Function(BookingDetailsFailure) _then;

/// Create a copy of BookingDetailsOutcome
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookingId = null,Object? message = null,Object? mayHaveChanged = null,Object? error = freezed,Object? products = freezed,}) {
  return _then(BookingDetailsFailure(
null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,mayHaveChanged: null == mayHaveChanged ? _self.mayHaveChanged : mayHaveChanged // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as dynamic,products: freezed == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<ProductInfoEntity>?,
  ));
}


}

// dart format on
