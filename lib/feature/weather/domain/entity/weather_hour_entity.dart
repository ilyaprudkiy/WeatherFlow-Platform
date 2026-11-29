class WeatherHourEntity {
  final int dataTime;
  final double temperature;
  final double feelsLike;
  final String iconCode;

  const WeatherHourEntity({
    required this.dataTime,
    required this.temperature,
    required this.feelsLike,
    required this.iconCode,
  });

  double get temperatureCelsius {
    if (temperature > 150) return temperature - 273.15;
    return temperature;
  }
}
