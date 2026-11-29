import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/feature/saved_cities/domain/entity/saved_city.dart';

void main() {
  test('SavedCity id is case-insensitive city_country', () {
    const city = SavedCity(
      cityName: 'Kyiv',
      country: 'UA',
      lat: 50.45,
      lon: 30.52,
      savedAtMs: 1,
    );
    expect(city.id, 'kyiv_ua');
  });

  test('SavedCity round-trips through map', () {
    const city = SavedCity(
      cityName: 'Lviv',
      country: 'UA',
      lat: 49.84,
      lon: 24.03,
      savedAtMs: 42,
    );
    final restored = SavedCity.fromMap(city.toMap());
    expect(restored.cityName, city.cityName);
    expect(restored.country, city.country);
    expect(restored.lat, city.lat);
    expect(restored.lon, city.lon);
    expect(restored.savedAtMs, city.savedAtMs);
  });
}
