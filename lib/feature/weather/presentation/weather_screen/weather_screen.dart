import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/core/theme/app_colors.dart';
import 'package:weather_app/core/widgets/app_snackbar.dart';
import 'package:weather_app/feature/saved_cities/presentation/cubit/saved_cities_cubit.dart';
import 'package:weather_app/feature/saved_cities/presentation/cubit/saved_cities_state.dart';
import 'package:weather_app/feature/settings/presentation/cubit/settings_cubit.dart';
import 'package:weather_app/feature/weather/presentation/weather_screen/home/home_weather_mapper.dart';
import 'package:weather_app/feature/weather/presentation/weather_screen/home/home_weather_view_data.dart';
import 'package:weather_app/feature/weather/presentation/weather_screen/home/weather_home_view.dart';
import 'cubit/weather_screen_cubit.dart';

class WeatherScreenWidget extends StatelessWidget {
  const WeatherScreenWidget({
    super.key,
    this.onChooseCity,
    this.onOpenForecast,
  });

  final VoidCallback? onChooseCity;
  final VoidCallback? onOpenForecast;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<WeatherScreenCubit, WeatherScreenState>(
      listenWhen: (prev, curr) =>
          curr.error != null && curr.error != prev.error,
      listener: (context, state) {
        if (state.error != null && state.currentWeather != null) {
          context.showAppSnackBar(state.error!);
        }
      },
      builder: (context, state) {
        if (state.isLoading && state.currentWeather == null) {
          return const WeatherHomeStatus(
            busy: true,
            title: 'Loading weather',
            detail: 'Fetching the latest conditions.',
          );
        }

        if (state.currentWeather == null) {
          return WeatherHomeStatus(
            title: state.error ?? 'Weather unavailable',
            detail: state.error == null
                ? 'Choose a city or allow location to load a forecast.'
                : 'The last request did not return a forecast.',
            actionLabel: 'Try again',
            onAction: () => context.read<WeatherScreenCubit>().refresh(),
            secondaryLabel: 'Choose city',
            onSecondary: onChooseCity,
          );
        }

        final useCelsius = context.watch<SettingsCubit>().state.useCelsius;
        final data = HomeWeatherMapper.fromState(
          state,
          useCelsius: useCelsius,
        );
        final cityName = state.currentWeather!.cityName;

        return BlocBuilder<SavedCitiesCubit, SavedCitiesState>(
          buildWhen: (prev, curr) =>
              prev.isSaved(cityName) != curr.isSaved(cityName),
          builder: (context, savedState) {
            return WeatherHomeView(
              data: data,
              isSaved: savedState.isSaved(cityName),
              onToggleSaved: () => context
                  .read<SavedCitiesCubit>()
                  .toggleCurrentCity(state.currentWeather),
              onChooseCity: onChooseCity ?? () {},
              onHourly: onOpenForecast ?? () {},
              onDaily: onOpenForecast ?? () {},
              onRefresh: () => context.read<WeatherScreenCubit>().refresh(),
              onPhotoCredit: data.photoCredit == null
                  ? null
                  : () => _showPhotoCredit(context, data),
            );
          },
        );
      },
    );
  }

  void _showPhotoCredit(BuildContext context, HomeWeatherViewData data) {
    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.surfaceDark,
          title: const Text(
            'Photograph',
            style: TextStyle(color: AppColors.homeText),
          ),
          content: Text(
            '${data.photoCredit}\n\n'
            'Decorative city photograph. Not a live view.\n'
            '${data.photoSourceUrl ?? ''}\n'
            '${data.photoLicense ?? ''}',
            style: const TextStyle(color: AppColors.homeMuted, fontSize: 14),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }
}
