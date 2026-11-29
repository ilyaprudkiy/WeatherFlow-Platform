import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/core/theme/app_colors.dart';
import 'package:weather_app/core/theme/app_decorations.dart';
import 'package:weather_app/core/utils/temperature_formatter.dart';
import 'package:weather_app/core/widgets/section_header.dart';
import 'package:weather_app/feature/settings/presentation/cubit/settings_cubit.dart';
import 'package:weather_app/feature/weather/domain/entity/weather_daily_entity.dart';
import 'package:weather_app/feature/weather/presentation/weather_screen/cubit/weather_screen_cubit.dart';
import 'package:weather_app/feature/weather/presentation/weather_screen/utils/weather_icon_helper.dart';

class DailyForecastWidget extends StatelessWidget {
  const DailyForecastWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final days = context.watch<WeatherScreenCubit>().state.dailyForecast?.days ?? [];
    final useCelsius = context.watch<SettingsCubit>().state.useCelsius;
    final dark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: '7-Day Forecast'),
        const SizedBox(height: 12),
        if (days.isEmpty)
          const SizedBox(
            height: 200,
            child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
          )
        else
          Container(
            decoration: AppDecorations.forecastListCard(context),
            child: Column(
              children: List.generate(
                days.length.clamp(0, 7),
                (index) {
                  final isLast = index == days.length.clamp(0, 7) - 1;
                  return Column(
                    children: [
                      _DailyRow(
                        day: days[index],
                        isToday: index == 0,
                        globalMin: _globalMin(days),
                        globalMax: _globalMax(days),
                        useCelsius: useCelsius,
                      ),
                      if (!isLast)
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Divider(
                            height: 1,
                            thickness: 1,
                            color: dark
                                ? AppColors.dividerDark
                                : Colors.grey.shade300.withValues(alpha: 0.7),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ),
          ),
      ],
    );
  }

  double _globalMin(List<WeatherDailyEntity> days) {
    if (days.isEmpty) return 0;
    return days.map((d) => d.minCelsius).reduce((a, b) => a < b ? a : b);
  }

  double _globalMax(List<WeatherDailyEntity> days) {
    if (days.isEmpty) return 30;
    return days.map((d) => d.maxCelsius).reduce((a, b) => a > b ? a : b);
  }
}

class _DailyRow extends StatelessWidget {
  const _DailyRow({
    required this.day,
    required this.isToday,
    required this.globalMin,
    required this.globalMax,
    required this.useCelsius,
  });

  final WeatherDailyEntity day;
  final bool isToday;
  final double globalMin;
  final double globalMax;
  final bool useCelsius;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final dayLabel = isToday ? 'Today' : DateFormat('EEE').format(day.date);
    final dateLabel = DateFormat('MMM d').format(day.date);
    final range = globalMax - globalMin;
    final startFraction =
        range <= 0 ? 0.0 : ((day.minCelsius - globalMin) / range).clamp(0.0, 1.0);
    final endFraction =
        range <= 0 ? 1.0 : ((day.maxCelsius - globalMin) / range).clamp(0.0, 1.0);
    final barWidth = (endFraction - startFraction).clamp(0.08, 1.0);
    final minLabel = TemperatureFormatter.label(
      day.minCelsius,
      useCelsius: useCelsius,
    );
    final maxLabel = TemperatureFormatter.label(
      day.maxCelsius,
      useCelsius: useCelsius,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      child: Row(
        children: [
          SizedBox(
            width: 72,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dayLabel,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: scheme.onSurface,
                  ),
                ),
                Text(
                  dateLabel,
                  style: TextStyle(
                    color: scheme.onSurfaceVariant,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          buildWeatherIcon(iconCode: day.iconCode, size: 28),
          const SizedBox(width: 12),
          SizedBox(
            width: 36,
            child: Text(
              minLabel,
              style: TextStyle(
                color: scheme.onSurfaceVariant,
                fontSize: 14,
              ),
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Stack(
                  children: [
                    Container(
                      height: 4,
                      decoration: BoxDecoration(
                        color: dark
                            ? AppColors.forecastTrackDark
                            : const Color(0xFFE8EDF2),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    Positioned(
                      left: constraints.maxWidth * startFraction,
                      width: constraints.maxWidth * barWidth,
                      child: Container(
                        height: 4,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              AppColors.forecastBarStart,
                              AppColors.forecastBarEnd,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 40,
            child: Text(
              maxLabel,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: scheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
