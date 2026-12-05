// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_tokens_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuthTokensModel _$AuthTokensModelFromJson(Map<String, dynamic> json) =>
    _AuthTokensModel(
      access: json['access'] as String?,
      refresh: json['refresh'] as String?,
      accessExpiresAt: json['access_expires_at'] == null
          ? null
          : DateTime.parse(json['access_expires_at'] as String),
      csrfToken: json['csrf_token'] as String?,
    );

Map<String, dynamic> _$AuthTokensModelToJson(_AuthTokensModel instance) =>
    <String, dynamic>{
      'access': instance.access,
      'refresh': instance.refresh,
      'access_expires_at': instance.accessExpiresAt?.toIso8601String(),
      'csrf_token': instance.csrfToken,
    };
