import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/core/theme/app_text_styles.dart';
import 'package:weather_app/core/utils/temperature_formatter.dart';
import 'package:weather_app/feature/settings/presentation/cubit/settings_cubit.dart';
import 'package:weather_app/feature/weather/presentation/weather_screen/utils/weather_icon_helper.dart';
import '../cubit/weather_screen_cubit.dart';
import 'temperature_widget.dart';

class CardCurrentWeatherWidget extends StatelessWidget {
  final String? cityName;

  const CardCurrentWeatherWidget({
    super.key,
    this.cityName,
  });

  @override
  Widget build(BuildContext context) {
    final weather = context.watch<WeatherScreenCubit>().state.currentWeather;
    if (weather == null) return const SizedBox.shrink();

    final useCelsius = context.watch<SettingsCubit>().state.useCelsius;
    final description = weather.description.isNotEmpty
        ? '${weather.description[0].toUpperCase()}${weather.description.substring(1)}'
        : weather.weatherMain;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            buildWeatherIcon(
              iconCode: weather.iconCode,
              size: 36,
              color: Colors.white,
            ),
            const SizedBox(width: 8),
            Text(
              cityName ?? weather.cityName,
              style: AppTextStyles.weatherCity,
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(description, style: AppTextStyles.weatherCaption),
        const SizedBox(height: 8),
        TemperatureWidget(
          temp: TemperatureFormatter.label(
            weather.temperatureCelsius,
            useCelsius: useCelsius,
          ),
        ),
        Text(
          'Feels like ${TemperatureFormatter.label(weather.feelsTemperature, useCelsius: useCelsius)}',
          style: AppTextStyles.weatherCaption,
        ),
      ],
    );
  }
}
