import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/feature/weather/domain/entity/weather_daily_entity.dart';
import 'package:weather_app/feature/weather/domain/entity/weather_daily_forecast_entity.dart';
import 'package:weather_app/feature/weather/domain/entity/weather_entity.dart';
import 'package:weather_app/feature/weather/domain/entity/weather_hour_entity.dart';
import 'package:weather_app/feature/weather/domain/entity/weather_hours_entity.dart';
import 'package:weather_app/feature/weather/presentation/weather_screen/cubit/weather_screen_cubit.dart';
import 'package:weather_app/feature/weather/presentation/weather_screen/home/home_weather_mapper.dart';
import 'package:weather_app/feature/weather/presentation/weather_screen/home/home_weather_view_data.dart';

WeatherEntity _weather({
  String city = 'New York',
  String country = 'US',
  String description = 'broken clouds',
}) {
  return WeatherEntity(
    cityName: city,
    country: country,
    weatherMain: 'Clouds',
    description: description,
    iconCode: '04d',
    temperature: 297.15,
    feelsLike: 298.15,
    humidity: 87,
    windSpeed: 1.7,
    cloudiness: 70,
    rainLastHour: null,
    pressure: 1012,
    visibility: 10000,
    sunrise: 1700000000,
    sunset: 1700040000,
    lat: 40.71,
    lon: -74.0,
    temMax: 302.15,
    temMin: 292.15,
  );
}

WeatherDailyEntity _day(int index) {
  return WeatherDailyEntity(
    date: DateTime.utc(2026, 11, 29 + index),
    sunrise: DateTime.utc(2026, 11, 29 + index, 11),
    sunset: DateTime.utc(2026, 11, 29 + index, 21),
    dayTemp: 290,
    minTemp: 280.0 + index,
    maxTemp: 295.0 + index,
    nightTemp: 282,
    feelsLikeDay: 289,
    pressure: 1000,
    humidity: 60,
    windSpeed: 3,
    windDeg: 10,
    clouds: 20,
    rain: 0,
    iconCode: index.isEven ? '04d' : '10d',
    uvi: 1.2,
  );
}

void main() {
  test('maps New York onto the verified dusk photograph', () {
    final state = WeatherScreenState(
      currentWeather: _weather(),
      hourlyForecast: const WeatherHoursEntity(
        timezone: 'America/New_York',
        timezoneOffset: -18000,
        hours: [
          WeatherHourEntity(
            dataTime: 1700000000,
            temperature: 297.15,
            feelsLike: 298.15,
            iconCode: '04d',
          ),
        ],
      ),
      dailyForecast: WeatherDailyForecastEntity(
        timezone: 'America/New_York',
        days: List.generate(7, _day),
      ),
    );

    final view = HomeWeatherMapper.fromState(state, useCelsius: true);

    expect(view.city, 'New York, US');
    expect(view.temperature, '24°');
    expect(view.feelsLike, '25°');
    expect(view.high, '29°');
    expect(view.low, '19°');
    expect(view.condition, 'Broken clouds');
    expect(view.wind, '6 km/h');
    expect(view.humidity, '87%');
    expect(view.uv, 'Low');
    expect(view.photoAsset, 'assets/cities/us/new_york/dusk.webp');
    expect(view.photoCredit, contains('Neil Cooper'));
    expect(view.hourly, hasLength(1));
    expect(view.hourly.first.label, 'Now');
    expect(view.daily, hasLength(7));
    expect(view.daily.first.label, 'Today');
    expect(view.daily[1].low, isNot(HomeWeatherViewData.unavailable));
  });

  test('unknown cities get no photograph and missing UV is an em dash', () {
    final state = WeatherScreenState(
      currentWeather: _weather(city: 'Lviv', country: 'UA', description: ''),
    );

    final view = HomeWeatherMapper.fromState(state, useCelsius: false);

    expect(view.photoAsset, isNull);
    expect(view.photoCredit, isNull);
    expect(view.uv, HomeWeatherViewData.unavailable);
    expect(view.hourly, isEmpty);
    expect(view.daily, isEmpty);
    expect(view.condition, 'Clouds');
    expect(view.temperature, '75°');
  });
}
