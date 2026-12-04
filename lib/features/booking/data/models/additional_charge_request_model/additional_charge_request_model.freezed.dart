// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'additional_charge_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AdditionalChargeRequestModel {

@JsonKey(name: 'id') int? get id;@JsonKey(name: 'name') String get name;@JsonKey(name: 'amount') int get amount;
/// Create a copy of AdditionalChargeRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdditionalChargeRequestModelCopyWith<AdditionalChargeRequestModel> get copyWith => _$AdditionalChargeRequestModelCopyWithImpl<AdditionalChargeRequestModel>(this as AdditionalChargeRequestModel, _$identity);

  /// Serializes this AdditionalChargeRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AdditionalChargeRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdditionalChargeRequestModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.amount, _this.amount) || other.amount == _this.amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AdditionalChargeRequestModel;
  return Object.hash(runtimeType,_this.id,_this.name,_this.amount);
}

@override
String toString() {
  final _this = this as AdditionalChargeRequestModel;
  return 'AdditionalChargeRequestModel(id: ${_this.id}, name: ${_this.name}, amount: ${_this.amount})';
}


}

/// @nodoc
abstract mixin class $AdditionalChargeRequestModelCopyWith<$Res>  {
  factory $AdditionalChargeRequestModelCopyWith(AdditionalChargeRequestModel value, $Res Function(AdditionalChargeRequestModel) _then) = _$AdditionalChargeRequestModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id') int? id,@JsonKey(name: 'name') String name,@JsonKey(name: 'amount') int amount
});




}
/// @nodoc
class _$AdditionalChargeRequestModelCopyWithImpl<$Res>
    implements $AdditionalChargeRequestModelCopyWith<$Res> {
  _$AdditionalChargeRequestModelCopyWithImpl(this._self, this._then);

  final AdditionalChargeRequestModel _self;
  final $Res Function(AdditionalChargeRequestModel) _then;

/// Create a copy of AdditionalChargeRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = null,Object? amount = null,}) {
  return _then(AdditionalChargeRequestModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AdditionalChargeRequestModel].
extension AdditionalChargeRequestModelPatterns on AdditionalChargeRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdditionalChargeRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdditionalChargeRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdditionalChargeRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _AdditionalChargeRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdditionalChargeRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _AdditionalChargeRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  int? id, @JsonKey(name: 'name')  String name, @JsonKey(name: 'amount')  int amount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdditionalChargeRequestModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  int? id, @JsonKey(name: 'name')  String name, @JsonKey(name: 'amount')  int amount)  $default,) {final _that = this;
switch (_that) {
case _AdditionalChargeRequestModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id')  int? id, @JsonKey(name: 'name')  String name, @JsonKey(name: 'amount')  int amount)?  $default,) {final _that = this;
switch (_that) {
case _AdditionalChargeRequestModel() when $default != null:
return $default(_that.id,_that.name,_that.amount);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _AdditionalChargeRequestModel implements AdditionalChargeRequestModel {
  const _AdditionalChargeRequestModel({@JsonKey(name: 'id') this.id, @JsonKey(name: 'name') required this.name, @JsonKey(name: 'amount') required this.amount});
  factory _AdditionalChargeRequestModel.fromJson(Map<String, dynamic> json) => _$AdditionalChargeRequestModelFromJson(json);

@override@JsonKey(name: 'id') final  int? id;
@override@JsonKey(name: 'name') final  String name;
@override@JsonKey(name: 'amount') final  int amount;

/// Create a copy of AdditionalChargeRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdditionalChargeRequestModelCopyWith<_AdditionalChargeRequestModel> get copyWith => __$AdditionalChargeRequestModelCopyWithImpl<_AdditionalChargeRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdditionalChargeRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdditionalChargeRequestModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.amount, amount) || other.amount == amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,amount);
}

@override
String toString() {
    return 'AdditionalChargeRequestModel(id: $id, name: $name, amount: $amount)';
}


}

/// @nodoc
abstract mixin class _$AdditionalChargeRequestModelCopyWith<$Res> implements $AdditionalChargeRequestModelCopyWith<$Res> {
  factory _$AdditionalChargeRequestModelCopyWith(_AdditionalChargeRequestModel value, $Res Function(_AdditionalChargeRequestModel) _then) = __$AdditionalChargeRequestModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id') int? id,@JsonKey(name: 'name') String name,@JsonKey(name: 'amount') int amount
});




}
/// @nodoc
class __$AdditionalChargeRequestModelCopyWithImpl<$Res>
    implements _$AdditionalChargeRequestModelCopyWith<$Res> {
  __$AdditionalChargeRequestModelCopyWithImpl(this._self, this._then);

  final _AdditionalChargeRequestModel _self;
  final $Res Function(_AdditionalChargeRequestModel) _then;

/// Create a copy of AdditionalChargeRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = null,Object? amount = null,}) {
  return _then(_AdditionalChargeRequestModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
