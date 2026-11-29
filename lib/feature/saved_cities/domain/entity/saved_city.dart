class SavedCity {
  final String cityName;
  final String country;
  final double lat;
  final double lon;
  final int savedAtMs;

  const SavedCity({
    required this.cityName,
    required this.country,
    required this.lat,
    required this.lon,
    required this.savedAtMs,
  });

  String get id => '${cityName.toLowerCase()}_${country.toLowerCase()}';

  Map<String, dynamic> toMap() => {
        'cityName': cityName,
        'country': country,
        'lat': lat,
        'lon': lon,
        'savedAtMs': savedAtMs,
      };

  factory SavedCity.fromMap(Map<dynamic, dynamic> map) {
    return SavedCity(
      cityName: map['cityName'] as String? ?? '',
      country: map['country'] as String? ?? '',
      lat: (map['lat'] as num?)?.toDouble() ?? 0,
      lon: (map['lon'] as num?)?.toDouble() ?? 0,
      savedAtMs: map['savedAtMs'] as int? ?? 0,
    );
  }
}
