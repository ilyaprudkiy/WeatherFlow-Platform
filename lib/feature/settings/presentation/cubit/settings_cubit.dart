import 'package:bloc/bloc.dart';
import 'package:weather_app/feature/settings/domain/entity/app_settings.dart';
import 'package:weather_app/feature/settings/domain/repository/settings_repository.dart';

class SettingsCubit extends Cubit<AppSettings> {
  final SettingsRepository repository;

  SettingsCubit(this.repository) : super(AppSettings.defaults);

  Future<void> load() async {
    final settings = await repository.load();
    emit(settings);
  }

  Future<void> setUseCelsius(bool value) async {
    final next = state.copyWith(useCelsius: value);
    emit(next);
    await repository.save(next);
  }

  Future<void> setDarkMode(bool value) async {
    final next = state.copyWith(darkMode: value);
    emit(next);
    await repository.save(next);
  }

  Future<void> setWeatherAlerts(bool value) async {
    final next = state.copyWith(weatherAlerts: value);
    emit(next);
    await repository.save(next);
  }
}
