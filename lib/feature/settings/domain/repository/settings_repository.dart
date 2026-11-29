import 'package:weather_app/feature/settings/domain/entity/app_settings.dart';

abstract class SettingsRepository {
  Future<AppSettings> load();

  Future<void> save(AppSettings settings);
}
