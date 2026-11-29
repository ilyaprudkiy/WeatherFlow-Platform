import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/core/utils/temperature_formatter.dart';
import 'package:weather_app/feature/weather/domain/entity/weather_daily_entity.dart';
import 'package:weather_app/feature/weather/domain/entity/weather_entity.dart';
import 'package:weather_app/feature/weather/domain/entity/weather_hour_entity.dart';
import 'package:weather_app/feature/weather/presentation/weather_screen/cubit/weather_screen_cubit.dart';
import 'package:weather_app/feature/weather/presentation/weather_screen/home/city_photo_catalog.dart';
import 'package:weather_app/feature/weather/presentation/weather_screen/home/home_weather_view_data.dart';
import 'package:weather_app/feature/weather/presentation/weather_screen/utils/weather_icon_helper.dart';

abstract final class HomeWeatherMapper {
  static HomeWeatherViewData fromState(
    WeatherScreenState state, {
    required bool useCelsius,
  }) {
    final weather = state.currentWeather;
    if (weather == null) {
      throw ArgumentError('currentWeather is required');
    }

    final offset = state.hourlyForecast?.timezoneOffset;
    final photo = CityPhotoCatalog.lookup(
      city: weather.cityName,
      country: weather.country,
    );
    final daily = state.dailyForecast?.days ?? const <WeatherDailyEntity>[];
    final hours = state.hourlyForecast?.hours ?? const <WeatherHourEntity>[];

    return HomeWeatherViewData(
      city: _cityLabel(weather),
      date: _cityDate(offset),
      temperature: TemperatureFormatter.label(
        weather.temperatureCelsius,
        useCelsius: useCelsius,
      ),
      condition: _condition(weather),
      feelsLike: TemperatureFormatter.label(
        weather.feelsTemperature,
        useCelsius: useCelsius,
      ),
      high: TemperatureFormatter.label(
        weather.maxTemperature,
        useCelsius: useCelsius,
      ),
      low: TemperatureFormatter.label(
        weather.minTemperature,
        useCelsius: useCelsius,
      ),
      wind: formatWindKmh(weather.windSpeed),
      humidity: '${weather.humidity}%',
      uv: _uvLabel(state.todayUvIndex),
      hourly: [
        for (var i = 0; i < hours.length && i < 24; i++)
          HomeForecastPoint(
            label: _hourLabel(hours[i], i, offset),
            temperature: TemperatureFormatter.label(
              hours[i].temperatureCelsius,
              useCelsius: useCelsius,
            ),
            condition: hours[i].iconCode.isEmpty ? 'Unavailable' : 'Forecast',
            iconCode: hours[i].iconCode,
          ),
      ],
      daily: [
        for (var i = 0; i < daily.length && i < 7; i++)
          HomeForecastPoint(
            label: _dayLabel(daily[i], i, offset),
            temperature: TemperatureFormatter.label(
              daily[i].maxCelsius,
              useCelsius: useCelsius,
            ),
            low: TemperatureFormatter.label(
              daily[i].minCelsius,
              useCelsius: useCelsius,
            ),
            condition: daily[i].iconCode,
            iconCode: daily[i].iconCode,
          ),
      ],
      photoAsset: photo?.assetPath,
      photoCredit: photo?.credit,
      photoSourceUrl: photo?.sourceUrl,
      photoLicense:
          photo == null ? null : '${photo.licenseName} · ${photo.licenseUrl}',
      photoAlignment: photo?.alignment ?? const Alignment(-0.60, -0.38),
    );
  }

  static String _cityLabel(WeatherEntity weather) {
    final country = weather.country.trim();
    if (country.isEmpty) return weather.cityName;
    return '${weather.cityName}, $country';
  }

  static String _condition(WeatherEntity weather) {
    final raw = weather.description.trim().isNotEmpty
        ? weather.description.trim()
        : weather.weatherMain.trim();
    if (raw.isEmpty) return HomeWeatherViewData.unavailable;
    return '${raw[0].toUpperCase()}${raw.substring(1)}';
  }

  static String _uvLabel(double? uvi) {
    if (uvi == null) return HomeWeatherViewData.unavailable;
    if (uvi <= 2) return 'Low';
    if (uvi <= 5) return 'Moderate';
    if (uvi <= 7) return 'High';
    if (uvi <= 10) return 'Very high';
    return 'Extreme';
  }

  static String _cityDate(int? offsetSeconds) {
    final moment = offsetSeconds == null
        ? DateTime.now()
        : DateTime.now().toUtc().add(Duration(seconds: offsetSeconds));
    return DateFormat('EEEE, MMM d').format(moment);
  }

  static String _hourLabel(WeatherHourEntity hour, int index, int? offset) {
    if (index == 0) return 'Now';
    final shifted = DateTime.fromMillisecondsSinceEpoch(
      hour.dataTime * 1000,
      isUtc: true,
    ).add(Duration(seconds: offset ?? 0));
    return DateFormat('HH:mm').format(shifted);
  }

  static String _dayLabel(WeatherDailyEntity day, int index, int? offset) {
    if (index == 0) return 'Today';
    final shifted = day.date.toUtc().add(Duration(seconds: offset ?? 0));
    return DateFormat('EEE').format(shifted);
  }
}
