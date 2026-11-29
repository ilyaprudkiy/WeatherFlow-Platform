import 'package:flutter/material.dart';

/// A manually verified city photograph. Never generated, never a stand-in for another city.
class CityPhotograph {
  const CityPhotograph({
    required this.id,
    required this.assetPath,
    required this.cityNames,
    required this.countryCodes,
    required this.author,
    required this.licenseName,
    required this.licenseUrl,
    required this.sourceUrl,
    required this.timeOfDay,
    required this.alignment,
    required this.credit,
  });

  final String id;
  final String assetPath;
  final Set<String> cityNames;
  final Set<String> countryCodes;
  final String author;
  final String licenseName;
  final String licenseUrl;
  final String sourceUrl;
  final String timeOfDay;
  final Alignment alignment;
  final String credit;
}

abstract final class CityPhotoCatalog {
  static const newYorkDusk = CityPhotograph(
    id: 'us/new_york/dusk',
    assetPath: 'assets/cities/us/new_york/dusk.webp',
    cityNames: {'new york', 'new york city', 'nyc'},
    countryCodes: {'us', 'usa', 'united states'},
    author: 'Neil Cooper',
    licenseName: 'Unsplash License',
    licenseUrl: 'https://unsplash.com/license',
    sourceUrl:
        'https://unsplash.com/photos/cityscape-photo-at-night-6d0AJwfpD1Y',
    timeOfDay: 'dusk',
    alignment: Alignment(-0.60, -0.38),
    credit: 'Photo: Neil Cooper / Unsplash',
  );

  static const List<CityPhotograph> photographs = [newYorkDusk];

  /// Returns a verified photo for this city, or null so the UI can use a neutral gradient.
  static CityPhotograph? lookup({
    required String city,
    required String country,
  }) {
    final cityKey = _normalize(city);
    final countryKey = _normalize(country);
    if (cityKey.isEmpty || countryKey.isEmpty) return null;

    for (final photo in photographs) {
      if (photo.cityNames.contains(cityKey) &&
          photo.countryCodes.contains(countryKey)) {
        return photo;
      }
    }
    return null;
  }

  static String _normalize(String value) {
    return value
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), ' ')
        .trim();
  }
}
