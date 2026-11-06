// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_report_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BookingReportRequestModel {

@JsonKey(name: 'platform') String get platform;@JsonKey(name: 'status') String get status;@JsonKey(name: 'start_date') String? get startDate;@JsonKey(name: 'end_date') String? get endDate;@JsonKey(name: 'purchase_mode') String? get purchaseMode;
/// Create a copy of BookingReportRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingReportRequestModelCopyWith<BookingReportRequestModel> get copyWith => _$BookingReportRequestModelCopyWithImpl<BookingReportRequestModel>(this as BookingReportRequestModel, _$identity);

  /// Serializes this BookingReportRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BookingReportRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingReportRequestModel&&(identical(other.platform, _this.platform) || other.platform == _this.platform)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.endDate, _this.endDate) || other.endDate == _this.endDate)&&(identical(other.purchaseMode, _this.purchaseMode) || other.purchaseMode == _this.purchaseMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BookingReportRequestModel;
  return Object.hash(runtimeType,_this.platform,_this.status,_this.startDate,_this.endDate,_this.purchaseMode);
}

@override
String toString() {
  final _this = this as BookingReportRequestModel;
  return 'BookingReportRequestModel(platform: ${_this.platform}, status: ${_this.status}, startDate: ${_this.startDate}, endDate: ${_this.endDate}, purchaseMode: ${_this.purchaseMode})';
}


}

/// @nodoc
abstract mixin class $BookingReportRequestModelCopyWith<$Res>  {
  factory $BookingReportRequestModelCopyWith(BookingReportRequestModel value, $Res Function(BookingReportRequestModel) _then) = _$BookingReportRequestModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'platform') String platform,@JsonKey(name: 'status') String status,@JsonKey(name: 'start_date') String? startDate,@JsonKey(name: 'end_date') String? endDate,@JsonKey(name: 'purchase_mode') String? purchaseMode
});




}
/// @nodoc
class _$BookingReportRequestModelCopyWithImpl<$Res>
    implements $BookingReportRequestModelCopyWith<$Res> {
  _$BookingReportRequestModelCopyWithImpl(this._self, this._then);

  final BookingReportRequestModel _self;
  final $Res Function(BookingReportRequestModel) _then;

/// Create a copy of BookingReportRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? platform = null,Object? status = null,Object? startDate = freezed,Object? endDate = freezed,Object? purchaseMode = freezed,}) {
  return _then(BookingReportRequestModel(
platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String?,purchaseMode: freezed == purchaseMode ? _self.purchaseMode : purchaseMode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingReportRequestModel].
extension BookingReportRequestModelPatterns on BookingReportRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingReportRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingReportRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingReportRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _BookingReportRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingReportRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _BookingReportRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'platform')  String platform, @JsonKey(name: 'status')  String status, @JsonKey(name: 'start_date')  String? startDate, @JsonKey(name: 'end_date')  String? endDate, @JsonKey(name: 'purchase_mode')  String? purchaseMode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingReportRequestModel() when $default != null:
return $default(_that.platform,_that.status,_that.startDate,_that.endDate,_that.purchaseMode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'platform')  String platform, @JsonKey(name: 'status')  String status, @JsonKey(name: 'start_date')  String? startDate, @JsonKey(name: 'end_date')  String? endDate, @JsonKey(name: 'purchase_mode')  String? purchaseMode)  $default,) {final _that = this;
switch (_that) {
case _BookingReportRequestModel():
return $default(_that.platform,_that.status,_that.startDate,_that.endDate,_that.purchaseMode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'platform')  String platform, @JsonKey(name: 'status')  String status, @JsonKey(name: 'start_date')  String? startDate, @JsonKey(name: 'end_date')  String? endDate, @JsonKey(name: 'purchase_mode')  String? purchaseMode)?  $default,) {final _that = this;
switch (_that) {
case _BookingReportRequestModel() when $default != null:
return $default(_that.platform,_that.status,_that.startDate,_that.endDate,_that.purchaseMode);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _BookingReportRequestModel implements BookingReportRequestModel {
  const _BookingReportRequestModel({@JsonKey(name: 'platform') this.platform = 'desktop', @JsonKey(name: 'status') required this.status, @JsonKey(name: 'start_date') this.startDate, @JsonKey(name: 'end_date') this.endDate, @JsonKey(name: 'purchase_mode') this.purchaseMode});
  factory _BookingReportRequestModel.fromJson(Map<String, dynamic> json) => _$BookingReportRequestModelFromJson(json);

@override@JsonKey(name: 'platform') final  String platform;
@override@JsonKey(name: 'status') final  String status;
@override@JsonKey(name: 'start_date') final  String? startDate;
@override@JsonKey(name: 'end_date') final  String? endDate;
@override@JsonKey(name: 'purchase_mode') final  String? purchaseMode;

/// Create a copy of BookingReportRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingReportRequestModelCopyWith<_BookingReportRequestModel> get copyWith => __$BookingReportRequestModelCopyWithImpl<_BookingReportRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingReportRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingReportRequestModel&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.status, status) || other.status == status)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.purchaseMode, purchaseMode) || other.purchaseMode == purchaseMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,platform,status,startDate,endDate,purchaseMode);
}

@override
String toString() {
    return 'BookingReportRequestModel(platform: $platform, status: $status, startDate: $startDate, endDate: $endDate, purchaseMode: $purchaseMode)';
}


}

/// @nodoc
abstract mixin class _$BookingReportRequestModelCopyWith<$Res> implements $BookingReportRequestModelCopyWith<$Res> {
  factory _$BookingReportRequestModelCopyWith(_BookingReportRequestModel value, $Res Function(_BookingReportRequestModel) _then) = __$BookingReportRequestModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'platform') String platform,@JsonKey(name: 'status') String status,@JsonKey(name: 'start_date') String? startDate,@JsonKey(name: 'end_date') String? endDate,@JsonKey(name: 'purchase_mode') String? purchaseMode
});




}
/// @nodoc
class __$BookingReportRequestModelCopyWithImpl<$Res>
    implements _$BookingReportRequestModelCopyWith<$Res> {
  __$BookingReportRequestModelCopyWithImpl(this._self, this._then);

  final _BookingReportRequestModel _self;
  final $Res Function(_BookingReportRequestModel) _then;

/// Create a copy of BookingReportRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? platform = null,Object? status = null,Object? startDate = freezed,Object? endDate = freezed,Object? purchaseMode = freezed,}) {
  return _then(_BookingReportRequestModel(
platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String?,purchaseMode: freezed == purchaseMode ? _self.purchaseMode : purchaseMode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
