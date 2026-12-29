// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_request_parts_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BookingClientRequestModel {

@JsonKey(name: 'id') int? get id;@JsonKey(name: 'client_name') String? get name;@JsonKey(name: 'phone_1_e164') String? get phone1E164;@JsonKey(name: 'phone_2_e164') String? get phone2E164;@JsonKey(name: 'gst_number') String? get gstNumber;
/// Create a copy of BookingClientRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingClientRequestModelCopyWith<BookingClientRequestModel> get copyWith => _$BookingClientRequestModelCopyWithImpl<BookingClientRequestModel>(this as BookingClientRequestModel, _$identity);

  /// Serializes this BookingClientRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BookingClientRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingClientRequestModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.phone1E164, _this.phone1E164) || other.phone1E164 == _this.phone1E164)&&(identical(other.phone2E164, _this.phone2E164) || other.phone2E164 == _this.phone2E164)&&(identical(other.gstNumber, _this.gstNumber) || other.gstNumber == _this.gstNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BookingClientRequestModel;
  return Object.hash(runtimeType,_this.id,_this.name,_this.phone1E164,_this.phone2E164,_this.gstNumber);
}

@override
String toString() {
  final _this = this as BookingClientRequestModel;
  return 'BookingClientRequestModel(id: ${_this.id}, name: ${_this.name}, phone1E164: ${_this.phone1E164}, phone2E164: ${_this.phone2E164}, gstNumber: ${_this.gstNumber})';
}


}

/// @nodoc
abstract mixin class $BookingClientRequestModelCopyWith<$Res>  {
  factory $BookingClientRequestModelCopyWith(BookingClientRequestModel value, $Res Function(BookingClientRequestModel) _then) = _$BookingClientRequestModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id') int? id,@JsonKey(name: 'client_name') String? name,@JsonKey(name: 'phone_1_e164') String? phone1E164,@JsonKey(name: 'phone_2_e164') String? phone2E164,@JsonKey(name: 'gst_number') String? gstNumber
});




}
/// @nodoc
class _$BookingClientRequestModelCopyWithImpl<$Res>
    implements $BookingClientRequestModelCopyWith<$Res> {
  _$BookingClientRequestModelCopyWithImpl(this._self, this._then);

  final BookingClientRequestModel _self;
  final $Res Function(BookingClientRequestModel) _then;

/// Create a copy of BookingClientRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? phone1E164 = freezed,Object? phone2E164 = freezed,Object? gstNumber = freezed,}) {
  return _then(BookingClientRequestModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,phone1E164: freezed == phone1E164 ? _self.phone1E164 : phone1E164 // ignore: cast_nullable_to_non_nullable
as String?,phone2E164: freezed == phone2E164 ? _self.phone2E164 : phone2E164 // ignore: cast_nullable_to_non_nullable
as String?,gstNumber: freezed == gstNumber ? _self.gstNumber : gstNumber // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingClientRequestModel].
extension BookingClientRequestModelPatterns on BookingClientRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingClientRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingClientRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingClientRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _BookingClientRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingClientRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _BookingClientRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  int? id, @JsonKey(name: 'client_name')  String? name, @JsonKey(name: 'phone_1_e164')  String? phone1E164, @JsonKey(name: 'phone_2_e164')  String? phone2E164, @JsonKey(name: 'gst_number')  String? gstNumber)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingClientRequestModel() when $default != null:
return $default(_that.id,_that.name,_that.phone1E164,_that.phone2E164,_that.gstNumber);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  int? id, @JsonKey(name: 'client_name')  String? name, @JsonKey(name: 'phone_1_e164')  String? phone1E164, @JsonKey(name: 'phone_2_e164')  String? phone2E164, @JsonKey(name: 'gst_number')  String? gstNumber)  $default,) {final _that = this;
switch (_that) {
case _BookingClientRequestModel():
return $default(_that.id,_that.name,_that.phone1E164,_that.phone2E164,_that.gstNumber);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id')  int? id, @JsonKey(name: 'client_name')  String? name, @JsonKey(name: 'phone_1_e164')  String? phone1E164, @JsonKey(name: 'phone_2_e164')  String? phone2E164, @JsonKey(name: 'gst_number')  String? gstNumber)?  $default,) {final _that = this;
switch (_that) {
case _BookingClientRequestModel() when $default != null:
return $default(_that.id,_that.name,_that.phone1E164,_that.phone2E164,_that.gstNumber);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _BookingClientRequestModel implements BookingClientRequestModel {
  const _BookingClientRequestModel({@JsonKey(name: 'id') this.id, @JsonKey(name: 'client_name') this.name, @JsonKey(name: 'phone_1_e164') this.phone1E164, @JsonKey(name: 'phone_2_e164') this.phone2E164, @JsonKey(name: 'gst_number') this.gstNumber});
  factory _BookingClientRequestModel.fromJson(Map<String, dynamic> json) => _$BookingClientRequestModelFromJson(json);

@override@JsonKey(name: 'id') final  int? id;
@override@JsonKey(name: 'client_name') final  String? name;
@override@JsonKey(name: 'phone_1_e164') final  String? phone1E164;
@override@JsonKey(name: 'phone_2_e164') final  String? phone2E164;
@override@JsonKey(name: 'gst_number') final  String? gstNumber;

/// Create a copy of BookingClientRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingClientRequestModelCopyWith<_BookingClientRequestModel> get copyWith => __$BookingClientRequestModelCopyWithImpl<_BookingClientRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingClientRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingClientRequestModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.phone1E164, phone1E164) || other.phone1E164 == phone1E164)&&(identical(other.phone2E164, phone2E164) || other.phone2E164 == phone2E164)&&(identical(other.gstNumber, gstNumber) || other.gstNumber == gstNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,phone1E164,phone2E164,gstNumber);
}

@override
String toString() {
    return 'BookingClientRequestModel(id: $id, name: $name, phone1E164: $phone1E164, phone2E164: $phone2E164, gstNumber: $gstNumber)';
}


}

/// @nodoc
abstract mixin class _$BookingClientRequestModelCopyWith<$Res> implements $BookingClientRequestModelCopyWith<$Res> {
  factory _$BookingClientRequestModelCopyWith(_BookingClientRequestModel value, $Res Function(_BookingClientRequestModel) _then) = __$BookingClientRequestModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id') int? id,@JsonKey(name: 'client_name') String? name,@JsonKey(name: 'phone_1_e164') String? phone1E164,@JsonKey(name: 'phone_2_e164') String? phone2E164,@JsonKey(name: 'gst_number') String? gstNumber
});




}
/// @nodoc
class __$BookingClientRequestModelCopyWithImpl<$Res>
    implements _$BookingClientRequestModelCopyWith<$Res> {
  __$BookingClientRequestModelCopyWithImpl(this._self, this._then);

  final _BookingClientRequestModel _self;
  final $Res Function(_BookingClientRequestModel) _then;

/// Create a copy of BookingClientRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? phone1E164 = freezed,Object? phone2E164 = freezed,Object? gstNumber = freezed,}) {
  return _then(_BookingClientRequestModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,phone1E164: freezed == phone1E164 ? _self.phone1E164 : phone1E164 // ignore: cast_nullable_to_non_nullable
as String?,phone2E164: freezed == phone2E164 ? _self.phone2E164 : phone2E164 // ignore: cast_nullable_to_non_nullable
as String?,gstNumber: freezed == gstNumber ? _self.gstNumber : gstNumber // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BookingVariantRequestModel {

@JsonKey(name: 'id') int get id;@JsonKey(name: 'quantity') int get quantity;@JsonKey(name: 'amount') int get amount;@JsonKey(name: MeasurementConstants.jsonKey) Map<String, dynamic>? get measurements;
/// Create a copy of BookingVariantRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingVariantRequestModelCopyWith<BookingVariantRequestModel> get copyWith => _$BookingVariantRequestModelCopyWithImpl<BookingVariantRequestModel>(this as BookingVariantRequestModel, _$identity);

  /// Serializes this BookingVariantRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BookingVariantRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingVariantRequestModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&const DeepCollectionEquality().equals(other.measurements, _this.measurements));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BookingVariantRequestModel;
  return Object.hash(runtimeType,_this.id,_this.quantity,_this.amount,const DeepCollectionEquality().hash(_this.measurements));
}

@override
String toString() {
  final _this = this as BookingVariantRequestModel;
  return 'BookingVariantRequestModel(id: ${_this.id}, quantity: ${_this.quantity}, amount: ${_this.amount}, measurements: ${_this.measurements})';
}


}

/// @nodoc
abstract mixin class $BookingVariantRequestModelCopyWith<$Res>  {
  factory $BookingVariantRequestModelCopyWith(BookingVariantRequestModel value, $Res Function(BookingVariantRequestModel) _then) = _$BookingVariantRequestModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id') int id,@JsonKey(name: 'quantity') int quantity,@JsonKey(name: 'amount') int amount,@JsonKey(name: MeasurementConstants.jsonKey) Map<String, dynamic>? measurements
});




}
/// @nodoc
class _$BookingVariantRequestModelCopyWithImpl<$Res>
    implements $BookingVariantRequestModelCopyWith<$Res> {
  _$BookingVariantRequestModelCopyWithImpl(this._self, this._then);

  final BookingVariantRequestModel _self;
  final $Res Function(BookingVariantRequestModel) _then;

/// Create a copy of BookingVariantRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? quantity = null,Object? amount = null,Object? measurements = freezed,}) {
  return _then(BookingVariantRequestModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,measurements: freezed == measurements ? _self.measurements : measurements // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingVariantRequestModel].
extension BookingVariantRequestModelPatterns on BookingVariantRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingVariantRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingVariantRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingVariantRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _BookingVariantRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingVariantRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _BookingVariantRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  int id, @JsonKey(name: 'quantity')  int quantity, @JsonKey(name: 'amount')  int amount, @JsonKey(name: MeasurementConstants.jsonKey)  Map<String, dynamic>? measurements)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingVariantRequestModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  int id, @JsonKey(name: 'quantity')  int quantity, @JsonKey(name: 'amount')  int amount, @JsonKey(name: MeasurementConstants.jsonKey)  Map<String, dynamic>? measurements)  $default,) {final _that = this;
switch (_that) {
case _BookingVariantRequestModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id')  int id, @JsonKey(name: 'quantity')  int quantity, @JsonKey(name: 'amount')  int amount, @JsonKey(name: MeasurementConstants.jsonKey)  Map<String, dynamic>? measurements)?  $default,) {final _that = this;
switch (_that) {
case _BookingVariantRequestModel() when $default != null:
return $default(_that.id,_that.quantity,_that.amount,_that.measurements);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _BookingVariantRequestModel implements BookingVariantRequestModel {
  const _BookingVariantRequestModel({@JsonKey(name: 'id') required this.id, @JsonKey(name: 'quantity') required this.quantity, @JsonKey(name: 'amount') required this.amount, @JsonKey(name: MeasurementConstants.jsonKey)  Map<String, dynamic>? measurements}): _measurements = measurements;
  factory _BookingVariantRequestModel.fromJson(Map<String, dynamic> json) => _$BookingVariantRequestModelFromJson(json);

@override@JsonKey(name: 'id') final  int id;
@override@JsonKey(name: 'quantity') final  int quantity;
@override@JsonKey(name: 'amount') final  int amount;
 final  Map<String, dynamic>? _measurements;
@override@JsonKey(name: MeasurementConstants.jsonKey) Map<String, dynamic>? get measurements {
  final value = _measurements;
  if (value == null) return null;
  if (_measurements is EqualUnmodifiableMapView) return _measurements;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of BookingVariantRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingVariantRequestModelCopyWith<_BookingVariantRequestModel> get copyWith => __$BookingVariantRequestModelCopyWithImpl<_BookingVariantRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingVariantRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingVariantRequestModel&&(identical(other.id, id) || other.id == id)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.amount, amount) || other.amount == amount)&&const DeepCollectionEquality().equals(other.measurements, _measurements));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,quantity,amount,const DeepCollectionEquality().hash(_measurements));
}

@override
String toString() {
    return 'BookingVariantRequestModel(id: $id, quantity: $quantity, amount: $amount, measurements: $measurements)';
}


}

/// @nodoc
abstract mixin class _$BookingVariantRequestModelCopyWith<$Res> implements $BookingVariantRequestModelCopyWith<$Res> {
  factory _$BookingVariantRequestModelCopyWith(_BookingVariantRequestModel value, $Res Function(_BookingVariantRequestModel) _then) = __$BookingVariantRequestModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id') int id,@JsonKey(name: 'quantity') int quantity,@JsonKey(name: 'amount') int amount,@JsonKey(name: MeasurementConstants.jsonKey) Map<String, dynamic>? measurements
});




}
/// @nodoc
class __$BookingVariantRequestModelCopyWithImpl<$Res>
    implements _$BookingVariantRequestModelCopyWith<$Res> {
  __$BookingVariantRequestModelCopyWithImpl(this._self, this._then);

  final _BookingVariantRequestModel _self;
  final $Res Function(_BookingVariantRequestModel) _then;

/// Create a copy of BookingVariantRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? quantity = null,Object? amount = null,Object? measurements = freezed,}) {
  return _then(_BookingVariantRequestModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,measurements: freezed == measurements ? _self._measurements : measurements // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}

// dart format on
