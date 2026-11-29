import 'package:weather_app/feature/weather/domain/entity/weather_hour_entity.dart';

class WeatherHoursEntity {
  final String timezone;
  final int timezoneOffset;
  final List<WeatherHourEntity> hours;

  const WeatherHoursEntity({
    required this.timezone,
    required this.timezoneOffset,
    required this.hours,
  });
}
