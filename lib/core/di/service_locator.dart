import 'package:get_it/get_it.dart';
import 'package:weather_app/core/error/mappers/supabase_error_mapper.dart';
import 'package:weather_app/core/error/mappers/weather_error_mapper.dart';
import 'package:weather_app/core/supabase_client/supabase_client_provider.dart';
import 'package:weather_app/core/validators/auth_validator/auth_validator.dart';
import 'package:weather_app/feature/auth/data/data_sources/auth_remote_data_source.dart';
import 'package:weather_app/feature/auth/data/data_sources/supabase_remote_data_source.dart';
import 'package:weather_app/feature/auth/data/repositories/auth_repository_impl.dart';
import 'package:weather_app/feature/auth/domain/repository/auth_repository.dart';
import 'package:weather_app/feature/auth/domain/use_cases/auth_use_cases.dart';
import 'package:weather_app/feature/city_search/data/data_sources/recent_cities_local_data_source.dart';
import 'package:weather_app/feature/city_search/data/repositories/city_search_repository_impl.dart';
import 'package:weather_app/feature/city_search/domain/repository/city_search_repository.dart';
import 'package:weather_app/feature/city_search/domain/use_cases/city_search_use_case.dart';
import 'package:weather_app/feature/city_search/presentation/city_search_screen/cubit/city_search_cubit.dart';
import 'package:weather_app/feature/saved_cities/data/data_sources/saved_cities_local_data_source.dart';
import 'package:weather_app/feature/saved_cities/data/repositories/saved_cities_repository_impl.dart';
import 'package:weather_app/feature/saved_cities/domain/repository/saved_cities_repository.dart';
import 'package:weather_app/feature/saved_cities/domain/use_cases/saved_cities_use_case.dart';
import 'package:weather_app/feature/saved_cities/presentation/cubit/saved_cities_cubit.dart';
import 'package:weather_app/feature/settings/data/data_sources/settings_local_data_source.dart';
import 'package:weather_app/feature/settings/data/repositories/settings_repository_impl.dart';
import 'package:weather_app/feature/settings/domain/repository/settings_repository.dart';
import 'package:weather_app/feature/settings/presentation/cubit/settings_cubit.dart';
import 'package:weather_app/feature/weather/data/api_client/weather_api_client.dart';
import 'package:weather_app/feature/weather/data/data_sources/services/default_city_service.dart';
import 'package:weather_app/feature/weather/data/data_sources/services/location_service.dart';
import 'package:weather_app/feature/weather/data/data_sources/services/location_service_impl.dart';
import 'package:weather_app/feature/weather/data/data_sources/weather_remote_data_source.dart';
import 'package:weather_app/feature/weather/data/data_sources/weather_remote_data_source_impl.dart';
import 'package:weather_app/feature/weather/data/repositories/weather_repository_impl.dart';
import 'package:weather_app/feature/weather/domain/repository/weather_repository.dart';
import 'package:weather_app/feature/weather/domain/use_cases/weather_use_case.dart';
import 'package:weather_app/feature/weather/presentation/weather_screen/cubit/weather_screen_cubit.dart';
import '../../feature/auth/presentation/cubit/auth_cubit.dart';

final sl = GetIt.instance;

Future<void> initServiceLocator() async {
  sl.registerLazySingleton<SettingsLocalDataSource>(
    () => SettingsLocalDataSource(),
  );
  sl.registerLazySingleton<SettingsRepository>(
    () => SettingsRepositoryImpl(sl<SettingsLocalDataSource>()),
  );
  sl.registerLazySingleton<SettingsCubit>(
    () => SettingsCubit(sl<SettingsRepository>()),
  );

  sl.registerLazySingleton<AuthCubit>(
    () => AuthCubit(sl<AuthUseCase>()),
  );
  sl.registerFactory<WeatherScreenCubit>(
    () => WeatherScreenCubit(sl<WeatherUseCase>()),
  );
  sl.registerFactory<CitySearchCubit>(
    () => CitySearchCubit(sl<CitySearchUseCase>()),
  );
  sl.registerLazySingleton<SavedCitiesCubit>(
    () => SavedCitiesCubit(
      sl<SavedCitiesUseCase>(),
      sl<WeatherUseCase>(),
    ),
  );

  sl.registerLazySingleton<AuthUseCase>(
      () => AuthUseCase(sl<AuthRepository>(), sl<AuthValidator>()));
  sl.registerLazySingleton(() => AuthValidator());
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(
        sl<AuthRemoteDataSource>(),
        sl<SupabaseErrorMapper>(),
      ));

  sl.registerLazySingleton<AuthRemoteDataSource>(
      () => SupabaseRemoteDataSource(sl<SupabaseClientProvider>()));
  sl.registerLazySingleton(() => SupabaseClientProvider());
  sl.registerLazySingleton(() => SupabaseErrorMapper());

  sl.registerLazySingleton<WeatherUseCase>(() => WeatherUseCase(
        sl<WeatherRepository>(),
      ));
  sl.registerLazySingleton<WeatherRepository>(() => WeatherRepositoryImpl(
      sl<WeatherRemoteDataSource>(),
      sl<WeatherErrorMapper>(),
      sl<LocationService>(),
      sl<DefaultCityService>()));

  sl.registerLazySingleton<CitySearchUseCase>(
    () => CitySearchUseCase(sl<CitySearchRepository>()),
  );
  sl.registerLazySingleton<CitySearchRepository>(
    () => CitySearchRepositoryImpl(
      sl<WeatherRepository>(),
      sl<RecentCitiesLocalDataSource>(),
      sl<WeatherErrorMapper>(),
    ),
  );
  sl.registerLazySingleton(() => RecentCitiesLocalDataSource());

  sl.registerLazySingleton<SavedCitiesLocalDataSource>(
    () => SavedCitiesLocalDataSource(),
  );
  sl.registerLazySingleton<SavedCitiesRepository>(
    () => SavedCitiesRepositoryImpl(sl<SavedCitiesLocalDataSource>()),
  );
  sl.registerLazySingleton<SavedCitiesUseCase>(
    () => SavedCitiesUseCase(sl<SavedCitiesRepository>()),
  );

  sl.registerLazySingleton<WeatherRemoteDataSource>(
      () => WeatherRemoteDataSourceImpl(sl<WeatherApiClient>()));
  sl.registerLazySingleton<LocationService>(() => LocationServiceImpl());
  sl.registerLazySingleton(() => WeatherErrorMapper());
  sl.registerLazySingleton(() => WeatherApiClient());
  sl.registerLazySingleton(() => DefaultCityService());
}
