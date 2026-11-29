import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/core/theme/app_colors.dart';
import 'package:weather_app/core/theme/app_spacing.dart';
import 'package:weather_app/core/theme/app_text_styles.dart';
import 'package:weather_app/core/widgets/app_snackbar.dart';
import 'package:weather_app/feature/city_search/domain/entity/city_weather_card_entity.dart';
import 'package:weather_app/feature/city_search/presentation/city_search_screen/widgets/city_weather_card.dart';
import 'package:weather_app/feature/saved_cities/presentation/cubit/saved_cities_cubit.dart';
import 'package:weather_app/feature/saved_cities/presentation/cubit/saved_cities_state.dart';

class SavedCitiesScreen extends StatelessWidget {
  const SavedCitiesScreen({
    super.key,
    required this.onCitySelected,
  });

  final ValueChanged<CityWeatherCardEntity> onCitySelected;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Saved cities',
              style: AppTextStyles.sectionTitle.copyWith(fontSize: 22),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Cities you bookmark from the weather screen.',
              style: AppTextStyles.settingsRow.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Expanded(
              child: BlocConsumer<SavedCitiesCubit, SavedCitiesState>(
                listenWhen: (prev, curr) =>
                    curr.error != prev.error ||
                    curr.statusMessage != prev.statusMessage,
                listener: (context, state) {
                  final message = state.error ?? state.statusMessage;
                  if (message != null) {
                    context.showAppSnackBar(message);
                  }
                },
                builder: (context, state) {
                  if (state.isLoading && state.cards.isEmpty) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state.cards.isEmpty) {
                    return Center(
                      child: Text(
                        'No saved cities yet.\nTap the star on the weather screen.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.only(bottom: 24),
                    itemCount: state.cards.length,
                    itemBuilder: (context, index) {
                      final card = state.cards[index];
                      return Dismissible(
                        key: ValueKey(card.id),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          alignment: Alignment.centerRight,
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          decoration: BoxDecoration(
                            color: Colors.red.shade400,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Icon(
                            Icons.delete_outline_rounded,
                            color: Colors.white,
                          ),
                        ),
                        onDismissed: (_) {
                          context
                              .read<SavedCitiesCubit>()
                              .removeCity(card.cityName);
                        },
                        child: CityWeatherCard(
                          card: card,
                          onTap: () => onCitySelected(card),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
