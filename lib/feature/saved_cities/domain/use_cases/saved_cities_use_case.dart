import 'package:dartz/dartz.dart';
import 'package:weather_app/core/error/failure/failure.dart';
import 'package:weather_app/feature/saved_cities/domain/entity/saved_city.dart';
import 'package:weather_app/feature/saved_cities/domain/repository/saved_cities_repository.dart';
import 'package:weather_app/feature/weather/domain/entity/weather_entity.dart';

class SavedCitiesUseCase {
  final SavedCitiesRepository repository;

  SavedCitiesUseCase(this.repository);

  Future<Either<Failure, List<SavedCity>>> loadSavedCities() {
    return repository.loadSavedCities();
  }

  Future<Either<Failure, Unit>> saveFromWeather(WeatherEntity weather) {
    final city = SavedCity(
      cityName: weather.cityName,
      country: weather.country,
      lat: weather.lat,
      lon: weather.lon,
      savedAtMs: DateTime.now().millisecondsSinceEpoch,
    );
    return repository.saveCity(city);
  }

  Future<Either<Failure, Unit>> removeCity(String cityName) {
    return repository.removeCity(cityName);
  }

  Future<Either<Failure, bool>> isCitySaved(String cityName) {
    return repository.isCitySaved(cityName);
  }

  Future<Either<Failure, bool>> toggleFromWeather(WeatherEntity weather) async {
    final savedResult = await repository.isCitySaved(weather.cityName);
    return savedResult.fold(left, (isSaved) async {
      if (isSaved) {
        final removeResult = await repository.removeCity(weather.cityName);
        return removeResult.fold(left, (_) => right(false));
      }
      final saveResult = await saveFromWeather(weather);
      return saveResult.fold(left, (_) => right(true));
    });
  }
}
