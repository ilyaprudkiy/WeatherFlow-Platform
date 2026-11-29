import 'package:weather_app/feature/settings/data/data_sources/settings_local_data_source.dart';
import 'package:weather_app/feature/settings/domain/entity/app_settings.dart';
import 'package:weather_app/feature/settings/domain/repository/settings_repository.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final SettingsLocalDataSource localDataSource;

  SettingsRepositoryImpl(this.localDataSource);

  @override
  Future<AppSettings> load() => localDataSource.read();

  @override
  Future<void> save(AppSettings settings) => localDataSource.write(settings);
}
