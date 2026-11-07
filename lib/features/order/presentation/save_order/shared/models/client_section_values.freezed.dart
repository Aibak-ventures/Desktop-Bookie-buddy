// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'client_section_values.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ClientSectionValues {

/// Set while the fields still match a client picked from search.
 int? get clientId; String get name; String? get phone1E164; String? get phone2E164; String get address;
/// Create a copy of ClientSectionValues
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClientSectionValuesCopyWith<ClientSectionValues> get copyWith => _$ClientSectionValuesCopyWithImpl<ClientSectionValues>(this as ClientSectionValues, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ClientSectionValues;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClientSectionValues&&(identical(other.clientId, _this.clientId) || other.clientId == _this.clientId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.phone1E164, _this.phone1E164) || other.phone1E164 == _this.phone1E164)&&(identical(other.phone2E164, _this.phone2E164) || other.phone2E164 == _this.phone2E164)&&(identical(other.address, _this.address) || other.address == _this.address));
}


@override
int get hashCode {
  final _this = this as ClientSectionValues;
  return Object.hash(runtimeType,_this.clientId,_this.name,_this.phone1E164,_this.phone2E164,_this.address);
}

@override
String toString() {
  final _this = this as ClientSectionValues;
  return 'ClientSectionValues(clientId: ${_this.clientId}, name: ${_this.name}, phone1E164: ${_this.phone1E164}, phone2E164: ${_this.phone2E164}, address: ${_this.address})';
}


}

/// @nodoc
abstract mixin class $ClientSectionValuesCopyWith<$Res>  {
  factory $ClientSectionValuesCopyWith(ClientSectionValues value, $Res Function(ClientSectionValues) _then) = _$ClientSectionValuesCopyWithImpl;
@useResult
$Res call({
 int? clientId, String name, String? phone1E164, String? phone2E164, String address
});




}
/// @nodoc
class _$ClientSectionValuesCopyWithImpl<$Res>
    implements $ClientSectionValuesCopyWith<$Res> {
  _$ClientSectionValuesCopyWithImpl(this._self, this._then);

  final ClientSectionValues _self;
  final $Res Function(ClientSectionValues) _then;

/// Create a copy of ClientSectionValues
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? clientId = freezed,Object? name = null,Object? phone1E164 = freezed,Object? phone2E164 = freezed,Object? address = null,}) {
  return _then(ClientSectionValues(
clientId: freezed == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone1E164: freezed == phone1E164 ? _self.phone1E164 : phone1E164 // ignore: cast_nullable_to_non_nullable
as String?,phone2E164: freezed == phone2E164 ? _self.phone2E164 : phone2E164 // ignore: cast_nullable_to_non_nullable
as String?,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ClientSectionValues].
extension ClientSectionValuesPatterns on ClientSectionValues {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClientSectionValues value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClientSectionValues() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClientSectionValues value)  $default,){
final _that = this;
switch (_that) {
case _ClientSectionValues():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClientSectionValues value)?  $default,){
final _that = this;
switch (_that) {
case _ClientSectionValues() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? clientId,  String name,  String? phone1E164,  String? phone2E164,  String address)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClientSectionValues() when $default != null:
return $default(_that.clientId,_that.name,_that.phone1E164,_that.phone2E164,_that.address);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? clientId,  String name,  String? phone1E164,  String? phone2E164,  String address)  $default,) {final _that = this;
switch (_that) {
case _ClientSectionValues():
return $default(_that.clientId,_that.name,_that.phone1E164,_that.phone2E164,_that.address);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? clientId,  String name,  String? phone1E164,  String? phone2E164,  String address)?  $default,) {final _that = this;
switch (_that) {
case _ClientSectionValues() when $default != null:
return $default(_that.clientId,_that.name,_that.phone1E164,_that.phone2E164,_that.address);case _:
  return null;

}
}

}

/// @nodoc


class _ClientSectionValues implements ClientSectionValues {
  const _ClientSectionValues({this.clientId, this.name = '', this.phone1E164, this.phone2E164, this.address = ''});
  

/// Set while the fields still match a client picked from search.
@override final  int? clientId;
@override@JsonKey() final  String name;
@override final  String? phone1E164;
@override final  String? phone2E164;
@override@JsonKey() final  String address;

/// Create a copy of ClientSectionValues
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClientSectionValuesCopyWith<_ClientSectionValues> get copyWith => __$ClientSectionValuesCopyWithImpl<_ClientSectionValues>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClientSectionValues&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.name, name) || other.name == name)&&(identical(other.phone1E164, phone1E164) || other.phone1E164 == phone1E164)&&(identical(other.phone2E164, phone2E164) || other.phone2E164 == phone2E164)&&(identical(other.address, address) || other.address == address));
}


@override
int get hashCode {
    return Object.hash(runtimeType,clientId,name,phone1E164,phone2E164,address);
}

@override
String toString() {
    return 'ClientSectionValues(clientId: $clientId, name: $name, phone1E164: $phone1E164, phone2E164: $phone2E164, address: $address)';
}


}

/// @nodoc
abstract mixin class _$ClientSectionValuesCopyWith<$Res> implements $ClientSectionValuesCopyWith<$Res> {
  factory _$ClientSectionValuesCopyWith(_ClientSectionValues value, $Res Function(_ClientSectionValues) _then) = __$ClientSectionValuesCopyWithImpl;
@override @useResult
$Res call({
 int? clientId, String name, String? phone1E164, String? phone2E164, String address
});




}
/// @nodoc
class __$ClientSectionValuesCopyWithImpl<$Res>
    implements _$ClientSectionValuesCopyWith<$Res> {
  __$ClientSectionValuesCopyWithImpl(this._self, this._then);

  final _ClientSectionValues _self;
  final $Res Function(_ClientSectionValues) _then;

/// Create a copy of ClientSectionValues
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? clientId = freezed,Object? name = null,Object? phone1E164 = freezed,Object? phone2E164 = freezed,Object? address = null,}) {
  return _then(_ClientSectionValues(
clientId: freezed == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone1E164: freezed == phone1E164 ? _self.phone1E164 : phone1E164 // ignore: cast_nullable_to_non_nullable
as String?,phone2E164: freezed == phone2E164 ? _self.phone2E164 : phone2E164 // ignore: cast_nullable_to_non_nullable
as String?,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
