import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/core/widgets/app_icon_button.dart';
import 'package:weather_app/feature/saved_cities/presentation/cubit/saved_cities_cubit.dart';
import 'package:weather_app/feature/saved_cities/presentation/cubit/saved_cities_state.dart';
import 'package:weather_app/feature/weather/presentation/weather_screen/cubit/weather_screen_cubit.dart';
import 'package:weather_app/navigation/navigation.dart';

class TopAppBarWidget extends StatelessWidget {
  const TopAppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final weather = context.watch<WeatherScreenCubit>().state.currentWeather;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          AppIconCircleButton(
            icon: Icons.menu,
            onPressed: () {
              Navigator.of(context)
                  .pushNamed(MainNavigationRouteNames.settingsScreen);
            },
          ),
          const Spacer(),
          BlocBuilder<SavedCitiesCubit, SavedCitiesState>(
            buildWhen: (prev, curr) {
              final cityName = weather?.cityName;
              if (cityName == null) return prev.savedCityNames != curr.savedCityNames;
              return prev.isSaved(cityName) != curr.isSaved(cityName);
            },
            builder: (context, savedState) {
              final cityName = weather?.cityName;
              final isSaved =
                  cityName != null && savedState.isSaved(cityName);

              return AppIconCircleButton(
                icon: isSaved ? Icons.star_rounded : Icons.star_border,
                onPressed: weather == null
                    ? () {}
                    : () => context
                        .read<SavedCitiesCubit>()
                        .toggleCurrentCity(weather),
              );
            },
          ),
        ],
      ),
    );
  }
}
