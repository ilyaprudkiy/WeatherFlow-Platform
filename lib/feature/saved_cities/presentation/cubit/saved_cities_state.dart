import 'package:weather_app/feature/city_search/domain/entity/city_weather_card_entity.dart';

class SavedCitiesState {
  final List<CityWeatherCardEntity> cards;
  final Set<String> savedCityNames;
  final bool isLoading;
  final String? error;
  final String? statusMessage;

  const SavedCitiesState({
    this.cards = const [],
    this.savedCityNames = const {},
    this.isLoading = false,
    this.error,
    this.statusMessage,
  });

  bool isSaved(String cityName) {
    return savedCityNames.contains(cityName.toLowerCase());
  }

  SavedCitiesState copyWith({
    List<CityWeatherCardEntity>? cards,
    Set<String>? savedCityNames,
    bool? isLoading,
    String? error,
    String? statusMessage,
    bool clearError = false,
    bool clearStatus = false,
  }) {
    return SavedCitiesState(
      cards: cards ?? this.cards,
      savedCityNames: savedCityNames ?? this.savedCityNames,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
      statusMessage: clearStatus ? null : (statusMessage ?? this.statusMessage),
    );
  }
}
