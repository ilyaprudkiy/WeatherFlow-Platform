import 'package:bloc/bloc.dart';
import 'package:weather_app/feature/city_search/domain/entity/city_weather_card_entity.dart';
import 'package:weather_app/feature/saved_cities/domain/use_cases/saved_cities_use_case.dart';
import 'package:weather_app/feature/saved_cities/presentation/cubit/saved_cities_state.dart';
import 'package:weather_app/feature/weather/domain/entity/weather_entity.dart';
import 'package:weather_app/feature/weather/domain/use_cases/weather_use_case.dart';

class SavedCitiesCubit extends Cubit<SavedCitiesState> {
  final SavedCitiesUseCase _savedCitiesUseCase;
  final WeatherUseCase _weatherUseCase;

  SavedCitiesCubit(
    this._savedCitiesUseCase,
    this._weatherUseCase,
  ) : super(const SavedCitiesState());

  Future<void> load() async {
    emit(state.copyWith(isLoading: true, clearError: true, clearStatus: true));

    final savedResult = await _savedCitiesUseCase.loadSavedCities();
    await savedResult.fold(
      (failure) async {
        emit(
          state.copyWith(
            isLoading: false,
            error: failure.message,
            cards: const [],
            savedCityNames: const {},
          ),
        );
      },
      (cities) async {
        final names = cities
            .map((city) => city.cityName.toLowerCase())
            .toSet();

        if (cities.isEmpty) {
          emit(
            state.copyWith(
              isLoading: false,
              cards: const [],
              savedCityNames: names,
              clearError: true,
            ),
          );
          return;
        }

        final cards = <CityWeatherCardEntity>[];
        for (final city in cities) {
          final weatherResult =
              await _weatherUseCase.getWeatherByCityName(city.cityName);
          weatherResult.fold(
            (_) {
              cards.add(
                CityWeatherCardEntity(
                  id: city.id,
                  title: city.cityName,
                  subtitle: city.country.isEmpty
                      ? city.cityName
                      : '${city.cityName}, ${city.country}',
                  temperatureCelsius: 0,
                  weatherDescription: 'Unavailable',
                  iconCode: '',
                  kind: CityCardKind.saved,
                  cityName: city.cityName,
                  lat: city.lat,
                  lon: city.lon,
                ),
              );
            },
            (weather) {
              cards.add(
                CityWeatherCardEntity.fromWeather(
                  weather,
                  kind: CityCardKind.saved,
                ),
              );
            },
          );
        }

        emit(
          state.copyWith(
            isLoading: false,
            cards: cards,
            savedCityNames: names,
            clearError: true,
          ),
        );
      },
    );
  }

  Future<void> syncSavedFlag(String? cityName) async {
    if (cityName == null || cityName.trim().isEmpty) return;

    final result = await _savedCitiesUseCase.isCitySaved(cityName);
    result.fold(
      (failure) => emit(state.copyWith(error: failure.message)),
      (isSaved) {
        final names = Set<String>.from(state.savedCityNames);
        final key = cityName.toLowerCase();
        if (isSaved) {
          names.add(key);
        } else {
          names.remove(key);
        }
        emit(state.copyWith(savedCityNames: names, clearError: true));
      },
    );
  }

  Future<void> toggleCurrentCity(WeatherEntity? weather) async {
    if (weather == null) return;

    final result = await _savedCitiesUseCase.toggleFromWeather(weather);
    result.fold(
      (failure) => emit(state.copyWith(error: failure.message)),
      (isSaved) async {
        final names = Set<String>.from(state.savedCityNames);
        final key = weather.cityName.toLowerCase();
        if (isSaved) {
          names.add(key);
        } else {
          names.remove(key);
        }

        emit(
          state.copyWith(
            savedCityNames: names,
            statusMessage: isSaved
                ? '${weather.cityName} saved'
                : '${weather.cityName} removed from saved',
            clearError: true,
          ),
        );

        await load();
      },
    );
  }

  Future<void> removeCity(String cityName) async {
    final result = await _savedCitiesUseCase.removeCity(cityName);
    result.fold(
      (failure) => emit(state.copyWith(error: failure.message)),
      (_) async {
        final names = Set<String>.from(state.savedCityNames)
          ..remove(cityName.toLowerCase());
        emit(
          state.copyWith(
            savedCityNames: names,
            statusMessage: '$cityName removed from saved',
            clearError: true,
          ),
        );
        await load();
      },
    );
  }
}
