class AppConstants {
  const AppConstants._();

  //
  static const String email = 'bookiebuddyofficial@gmail.com';
  static const String phone = '9744898185';

  //storage keys
  static const String shopIdKey = 'shopId';
  static const String accessTokenKey = 'accessToken';
  static const String refreshTokenKey = 'refreshToken';
  static const String tokenExpiryKey = 'tokenExpiry';
  static const String onboardingKey = 'onboarding';
  static const String devBaseUrlTypeKey = 'dev.base_url_type';

  /// Show backend invoice IDs without zero-padding (e.g. BK000123 -> BK123).
  static const bool stripInvoiceIdLeadingZeros = true;

  // FCM keys
  static const String fcmVapidKey =
      'BPW8nMi99G498J4V59KDQTVq5xPD5jDtvuQDabfIvw5EL9IALPt0K0FutDS3j2x0DClUg-5W2kIog3EnHZPGggA';

  static const String defaultCountryDialCode = '+91';

  ///
  static DateTime defaultStartDate = DateTime(2015);

  /// Downloads page for QZ Tray — shown when the bridge isn't running.
  static const String qzTrayDownloadUrl = 'https://qz.io/download/';
}
