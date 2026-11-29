class AppSettings {
  final bool useCelsius;
  final bool darkMode;
  final bool weatherAlerts;

  const AppSettings({
    required this.useCelsius,
    required this.darkMode,
    required this.weatherAlerts,
  });

  static const defaults = AppSettings(
    useCelsius: true,
    darkMode: false,
    weatherAlerts: false,
  );

  AppSettings copyWith({
    bool? useCelsius,
    bool? darkMode,
    bool? weatherAlerts,
  }) {
    return AppSettings(
      useCelsius: useCelsius ?? this.useCelsius,
      darkMode: darkMode ?? this.darkMode,
      weatherAlerts: weatherAlerts ?? this.weatherAlerts,
    );
  }
}
