import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/core/error/failure/failure.dart';
import 'package:weather_app/feature/saved_cities/domain/entity/saved_city.dart';
import 'package:weather_app/feature/saved_cities/domain/repository/saved_cities_repository.dart';
import 'package:weather_app/feature/saved_cities/domain/use_cases/saved_cities_use_case.dart';
import 'package:weather_app/feature/weather/domain/entity/weather_entity.dart';

class _FakeSavedCitiesRepository implements SavedCitiesRepository {
  final Set<String> saved = {};
  final List<SavedCity> cities = [];

  @override
  Future<Either<Failure, List<SavedCity>>> loadSavedCities() async =>
      right(List.unmodifiable(cities));

  @override
  Future<Either<Failure, Unit>> saveCity(SavedCity city) async {
    saved.add(city.cityName.toLowerCase());
    cities
      ..removeWhere(
        (c) => c.cityName.toLowerCase() == city.cityName.toLowerCase(),
      )
      ..add(city);
    return right(unit);
  }

  @override
  Future<Either<Failure, Unit>> removeCity(String cityName) async {
    saved.remove(cityName.toLowerCase());
    cities.removeWhere(
      (c) => c.cityName.toLowerCase() == cityName.toLowerCase(),
    );
    return right(unit);
  }

  @override
  Future<Either<Failure, bool>> isCitySaved(String cityName) async =>
      right(saved.contains(cityName.toLowerCase()));
}

WeatherEntity _weather(String city) {
  return WeatherEntity(
    cityName: city,
    country: 'UA',
    weatherMain: 'Clouds',
    description: 'overcast',
    iconCode: '04d',
    temperature: 280,
    feelsLike: 278,
    humidity: 70,
    windSpeed: 4,
    cloudiness: 80,
    rainLastHour: null,
    pressure: 1000,
    visibility: 8000,
    sunrise: 0,
    sunset: 0,
    lat: 50,
    lon: 30,
    temMax: 282,
    temMin: 276,
  );
}

void main() {
  late _FakeSavedCitiesRepository repo;
  late SavedCitiesUseCase useCase;

  setUp(() {
    repo = _FakeSavedCitiesRepository();
    useCase = SavedCitiesUseCase(repo);
  });

  test('saveFromWeather persists city from weather entity', () async {
    final result = await useCase.saveFromWeather(_weather('Kyiv'));
    expect(result, right(unit));
    expect(repo.saved.contains('kyiv'), isTrue);
    expect(repo.cities.single.cityName, 'Kyiv');
  });

  test('toggleFromWeather saves when city is not saved', () async {
    final result = await useCase.toggleFromWeather(_weather('Odessa'));
    expect(result, right(true));
    expect(repo.saved.contains('odessa'), isTrue);
  });

  test('toggleFromWeather removes when city is already saved', () async {
    await useCase.saveFromWeather(_weather('Odessa'));
    final result = await useCase.toggleFromWeather(_weather('Odessa'));
    expect(result, right(false));
    expect(repo.saved.contains('odessa'), isFalse);
  });
}
