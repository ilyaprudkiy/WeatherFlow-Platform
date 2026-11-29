import 'package:dartz/dartz.dart';
import 'package:weather_app/core/error/failure/failure.dart';
import 'package:weather_app/feature/weather/domain/entity/location_entity.dart';
import 'package:weather_app/feature/weather/domain/entity/weather_daily_forecast_entity.dart';
import 'package:weather_app/feature/weather/domain/entity/weather_entity.dart';
import 'package:weather_app/feature/weather/domain/entity/weather_hours_entity.dart';

abstract class WeatherRepository {
  Future<Either<Failure, WeatherEntity>> getWeatherByCityName(String city);

  Future<Either<Failure, WeatherEntity>> getWeatherByGeo();

  Future<Either<Failure, LocationEntity>> getCoords();

  Future<Either<Failure, WeatherEntity>> getDefaultCityWeather();

  Future<Either<Failure, WeatherHoursEntity>> getWeatherHours(
    double lat,
    double lon,
  );

  Future<Either<Failure, WeatherDailyForecastEntity>> getWeatherDaily(
    double lat,
    double lon,
  );
}
