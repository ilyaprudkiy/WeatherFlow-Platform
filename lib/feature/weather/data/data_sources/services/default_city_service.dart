import 'dart:ui';

class DefaultCityService {
  final Map<String, String> cityByLanguage = {
    'de': 'Berlin',
    'uk': 'Kyiv',
    'pl': 'Warsaw',
    'fr': 'Paris',
    'it': 'Rome',
    'es': 'Madrid',
    'en': 'London',
  };

  final Map<String, String> cityByCountry = {
    'DE': 'Berlin',
    'UA': 'Kyiv',
    'PL': 'Warsaw',
    'FR': 'Paris',
    'IT': 'Rome',
    'ES': 'Madrid',
    'GB': 'London',
    'US': 'New York',
  };

  String getDefaultCity() {
    final locale = PlatformDispatcher.instance.locale;

    final countryCode = locale.countryCode?.toUpperCase();
    final languageCode = locale.languageCode.toLowerCase();

    if (countryCode != null) {
      final city = cityByCountry[countryCode];
      if (city != null) return city;
    }

    final cityByLang = cityByLanguage[languageCode];
    if (cityByLang != null) return cityByLang;

    final timeZoneCity = _getCityByTimezone();
    if (timeZoneCity != null) return timeZoneCity;

    return 'Berlin';
  }

  String? _getCityByTimezone() {
    final offset = DateTime.now().timeZoneOffset.inHours;
    switch (offset) {
      case 0:
        return 'London';
      case 1:
      case 2:
        return 'Berlin';
      case 3:
        return 'Kyiv';
      default:
        return null;
    }
  }
}
