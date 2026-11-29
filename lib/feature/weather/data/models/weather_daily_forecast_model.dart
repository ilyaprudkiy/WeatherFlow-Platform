import 'package:weather_app/feature/weather/domain/entity/weather_daily_entity.dart';
import 'package:weather_app/feature/weather/domain/entity/weather_daily_forecast_entity.dart';

class WeatherDailyForecastModel {
  final String timezone;
  final List<WeatherDailyEntity> days;

  WeatherDailyForecastModel({
    required this.timezone,
    required this.days,
  });

  factory WeatherDailyForecastModel.fromJson(Map<String, dynamic> json) {
    final list = json['data'] as List<dynamic>? ?? [];

    return WeatherDailyForecastModel(
      timezone: json['timezone'] ?? '',
      days: list
          .take(7)
          .map((item) => _dayFromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }

  WeatherDailyForecastEntity toEntity() {
    return WeatherDailyForecastEntity(timezone: timezone, days: days);
  }

  static WeatherDailyEntity _dayFromJson(Map<String, dynamic> json) {
    final temp = json['temp'] as Map<String, dynamic>? ?? {};
    final feelsLike = json['feels_like'] as Map<String, dynamic>? ?? {};
    final weatherList = json['weather'] as List?;
    final weather = weatherList != null && weatherList.isNotEmpty
        ? weatherList.first as Map<String, dynamic>
        : null;

    return WeatherDailyEntity(
      date: DateTime.fromMillisecondsSinceEpoch(
        (json['dt'] as int) * 1000,
      ),
      sunrise: DateTime.fromMillisecondsSinceEpoch(
        (json['sunrise'] as int) * 1000,
      ),
      sunset: DateTime.fromMillisecondsSinceEpoch(
        (json['sunset'] as int) * 1000,
      ),
      dayTemp: ((temp['day'] ?? 0) as num).toDouble(),
      minTemp: ((temp['min'] ?? 0) as num).toDouble(),
      maxTemp: ((temp['max'] ?? 0) as num).toDouble(),
      nightTemp: ((temp['night'] ?? 0) as num).toDouble(),
      feelsLikeDay: ((feelsLike['day'] ?? 0) as num).toDouble(),
      pressure: ((json['pressure'] ?? 0) as num).round(),
      humidity: ((json['humidity'] ?? 0) as num).round(),
      windSpeed: ((json['wind_speed'] ?? 0) as num).toDouble(),
      windDeg: ((json['wind_deg'] ?? 0) as num).round(),
      clouds: ((json['clouds'] ?? 0) as num).round(),
      rain: ((json['rain'] ?? 0) as num).toDouble(),
      iconCode: weather?['icon']?.toString() ?? '01d',
      uvi: ((json['uvi'] ?? 0) as num).toDouble(),
    );
  }
}
