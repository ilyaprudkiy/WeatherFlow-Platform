import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/feature/weather/domain/entity/weather_entity.dart';

WeatherEntity _entity({
  double temperature = 293.15,
  double feelsLike = 294.15,
  double temMin = 288.15,
  double temMax = 298.15,
}) {
  return WeatherEntity(
    cityName: 'Kyiv',
    country: 'UA',
    weatherMain: 'Clear',
    description: 'clear sky',
    iconCode: '01d',
    temperature: temperature,
    feelsLike: feelsLike,
    humidity: 50,
    windSpeed: 3,
    cloudiness: 10,
    rainLastHour: null,
    pressure: 1013,
    visibility: 10000,
    sunrise: 0,
    sunset: 0,
    lat: 50.45,
    lon: 30.52,
    temMax: temMax,
    temMin: temMin,
  );
}

void main() {
  group('WeatherEntity temperature helpers', () {
    test('converts Kelvin to Celsius', () {
      final weather = _entity();
      expect(weather.temperatureCelsius, closeTo(20, 0.01));
      expect(weather.feelsTemperature, closeTo(21, 0.01));
      expect(weather.minTemperature, closeTo(15, 0.01));
      expect(weather.maxTemperature, closeTo(25, 0.01));
    });

    test('rounds display strings', () {
      final weather = _entity();
      expect(weather.temperatureRound, '20°');
      expect(weather.feelsTemperatureRound, '21°');
      expect(weather.minTemperatureRound, '15');
      expect(weather.maxTemperatureRound, '25');
    });
  });
}
