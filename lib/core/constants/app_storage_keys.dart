/// Keys for values saved on the device (SharedPreferences and secure
/// storage). Changing a value orphans data saved by earlier builds.
class AppStorageKeys {
  const AppStorageKeys._();

  // Secure storage
  static const String accessToken = 'accessToken';
  static const String refreshToken = 'refreshToken';

  // SharedPreferences
  static const String shopId = 'shopId';
  static const String tokenExpiry = 'tokenExpiry';
  static const String onboarding = 'onboarding';
  static const String devBaseUrlType = 'dev.base_url_type';
}
