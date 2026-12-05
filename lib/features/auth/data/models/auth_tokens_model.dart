import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_tokens_model.freezed.dart';
part 'auth_tokens_model.g.dart';

/// Session part of the login (`data`) and token refresh responses.
///
/// Header mode: [access] (+ [refresh] on login, or when the API rotates it).
/// Cookie mode: the tokens are in HttpOnly cookies, so only
/// [accessExpiresAt] and [csrfToken] come back.
@freezed
abstract class AuthTokensModel with _$AuthTokensModel {
  const factory AuthTokensModel({
    @JsonKey(name: 'access') String? access,
    @JsonKey(name: 'refresh') String? refresh,
    @JsonKey(name: 'access_expires_at') DateTime? accessExpiresAt,
    @JsonKey(name: 'csrf_token') String? csrfToken,
  }) = _AuthTokensModel;

  factory AuthTokensModel.fromJson(Map<String, dynamic> json) =>
      _$AuthTokensModelFromJson(json);
}
