/// Google AdMob configuration for PocketKharcha.
///
/// By default, this uses Google's official TEST Ad Unit IDs so your AdMob
/// account stays 100% safe during development and testing.
///
/// BEFORE publishing to Google Play Store:
/// 1. Replace [useTestAds] with `false` (or keep `kDebugMode` check).
/// 2. Paste your real Banner and Interstitial Ad Unit IDs below.
/// 3. Update `com.google.android.gms.ads.APPLICATION_ID` in
///    `android/app/src/main/AndroidManifest.xml` with your real AdMob App ID.
class AdConfig {
  AdConfig._();

  /// Set to `false` only after adding your real AdMob IDs below
  /// and in AndroidManifest.xml.
  static const bool useTestAds = true;

  // Official Google AdMob Test IDs for Android
  static const String _testBannerAdUnitId =
      'ca-app-pub-3940256099942544/6300978111';
  static const String _testInterstitialAdUnitId =
      'ca-app-pub-3940256099942544/1033173712';

  // TODO: Paste your real AdMob Ad Unit IDs here before production release
  static const String _prodBannerAdUnitId =
      'ca-app-pub-XXXXXXXXXXXXXXXX/YYYYYYYYYY';
  static const String _prodInterstitialAdUnitId =
      'ca-app-pub-XXXXXXXXXXXXXXXX/ZZZZZZZZZZ';

  static String get bannerAdUnitId =>
      useTestAds ? _testBannerAdUnitId : _prodBannerAdUnitId;

  static String get interstitialAdUnitId =>
      useTestAds ? _testInterstitialAdUnitId : _prodInterstitialAdUnitId;
}
