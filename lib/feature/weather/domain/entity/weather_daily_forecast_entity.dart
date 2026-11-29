import 'package:weather_app/feature/weather/domain/entity/weather_daily_entity.dart';

class WeatherDailyForecastEntity {
  final String timezone;
  final List<WeatherDailyEntity> days;

  const WeatherDailyForecastEntity({
    required this.timezone,
    required this.days,
  });
}
