class WeatherDailyEntity {
  final DateTime date;
  final DateTime sunrise;
  final DateTime sunset;
  final double dayTemp;
  final double minTemp;
  final double maxTemp;
  final double nightTemp;
  final double feelsLikeDay;
  final int pressure;
  final int humidity;
  final double windSpeed;
  final int windDeg;
  final int clouds;
  final double rain;
  final String iconCode;
  final double uvi;

  const WeatherDailyEntity({
    required this.date,
    required this.sunrise,
    required this.sunset,
    required this.dayTemp,
    required this.minTemp,
    required this.maxTemp,
    required this.nightTemp,
    required this.feelsLikeDay,
    required this.pressure,
    required this.humidity,
    required this.windSpeed,
    required this.windDeg,
    required this.clouds,
    required this.rain,
    required this.iconCode,
    required this.uvi,
  });

  double get minCelsius => _toCelsius(minTemp);
  double get maxCelsius => _toCelsius(maxTemp);

  static double _toCelsius(double value) {
    if (value > 150) return value - 273.15;
    return value;
  }
}
