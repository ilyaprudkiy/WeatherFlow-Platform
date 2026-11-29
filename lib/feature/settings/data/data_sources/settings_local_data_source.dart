import 'package:hive_flutter/hive_flutter.dart';
import 'package:weather_app/feature/settings/domain/entity/app_settings.dart';

class SettingsLocalDataSource {
  static const boxName = 'app_settings';
  static const _useCelsiusKey = 'useCelsius';
  static const _darkModeKey = 'darkMode';
  static const _weatherAlertsKey = 'weatherAlerts';

  Box<dynamic>? _box;

  Future<void> init() async {
    _box ??= await Hive.openBox<dynamic>(boxName);
  }

  Future<AppSettings> read() async {
    await init();
    final box = _box!;
    return AppSettings(
      useCelsius: box.get(_useCelsiusKey, defaultValue: true) as bool,
      darkMode: box.get(_darkModeKey, defaultValue: false) as bool,
      weatherAlerts: box.get(_weatherAlertsKey, defaultValue: false) as bool,
    );
  }

  Future<void> write(AppSettings settings) async {
    await init();
    final box = _box!;
    await box.put(_useCelsiusKey, settings.useCelsius);
    await box.put(_darkModeKey, settings.darkMode);
    await box.put(_weatherAlertsKey, settings.weatherAlerts);
  }
}
