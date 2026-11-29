/// App configuration loaded from compile-time environment (`--dart-define`).
///
/// Pass secrets via `scripts/run_with_env.sh` (reads local `.env`) or:
/// `flutter run --dart-define=OPENWEATHER_API_KEY=... --dart-define=SUPABASE_ANON_KEY=...`
class Configuration {
  static const String apiKey = String.fromEnvironment('OPENWEATHER_API_KEY');

  static const String anonKey = String.fromEnvironment('SUPABASE_ANON_KEY');

  static const String urlSupabase = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'https://ijqugaqrpljhmilinlol.supabase.co',
  );

  /// True when required secrets were provided at build time.
  static bool get hasRequiredSecrets =>
      apiKey.isNotEmpty && anonKey.isNotEmpty;

  static String hostGeo({
    required double lat,
    required double lon,
  }) =>
      'https://api.openweathermap.org/data/2.5/weather?lat=$lat&lon=$lon&appid=$apiKey';

  static String hostCity({required String city}) =>
      'https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey';

  static String weatherHours({required double lat, required double lon}) =>
      'https://api.openweathermap.org/data/4.0/onecall/timeline/1h?lat=$lat&lon=$lon&appid=$apiKey';

  static String weatherDaily({required double lat, required double lon}) =>
      'https://api.openweathermap.org/data/4.0/onecall/timeline/1day?lat=$lat&lon=$lon&appid=$apiKey';
}
