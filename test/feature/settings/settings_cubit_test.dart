import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/feature/settings/domain/entity/app_settings.dart';
import 'package:weather_app/feature/settings/domain/repository/settings_repository.dart';
import 'package:weather_app/feature/settings/presentation/cubit/settings_cubit.dart';

class _FakeSettingsRepository implements SettingsRepository {
  AppSettings stored = AppSettings.defaults;
  int saveCalls = 0;

  @override
  Future<AppSettings> load() async => stored;

  @override
  Future<void> save(AppSettings settings) async {
    saveCalls++;
    stored = settings;
  }
}

void main() {
  late _FakeSettingsRepository repo;
  late SettingsCubit cubit;

  setUp(() {
    repo = _FakeSettingsRepository();
    cubit = SettingsCubit(repo);
  });

  tearDown(() async {
    await cubit.close();
  });

  test('starts from defaults', () {
    expect(cubit.state, AppSettings.defaults);
  });

  test('load emits repository settings', () async {
    repo.stored = const AppSettings(
      useCelsius: false,
      darkMode: true,
      weatherAlerts: true,
    );

    await cubit.load();

    expect(cubit.state.useCelsius, isFalse);
    expect(cubit.state.darkMode, isTrue);
    expect(cubit.state.weatherAlerts, isTrue);
  });

  test('setUseCelsius updates state and persists', () async {
    await cubit.setUseCelsius(false);
    expect(cubit.state.useCelsius, isFalse);
    expect(repo.stored.useCelsius, isFalse);
    expect(repo.saveCalls, 1);
  });

  test('setDarkMode updates state and persists', () async {
    await cubit.setDarkMode(true);
    expect(cubit.state.darkMode, isTrue);
    expect(repo.stored.darkMode, isTrue);
  });

  test('setWeatherAlerts updates state and persists', () async {
    await cubit.setWeatherAlerts(true);
    expect(cubit.state.weatherAlerts, isTrue);
    expect(repo.stored.weatherAlerts, isTrue);
  });
}
