import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/core/config/configuration/configuration.dart';

void main() {
  group('Configuration URL builders', () {
    test('hostCity embeds city query', () {
      final url = Configuration.hostCity(city: 'Kyiv');
      expect(url, contains('q=Kyiv'));
      expect(url, contains('appid='));
      expect(url, startsWith('https://api.openweathermap.org/'));
    });

    test('hostGeo embeds coordinates', () {
      final url = Configuration.hostGeo(lat: 50.45, lon: 30.52);
      expect(url, contains('lat=50.45'));
      expect(url, contains('lon=30.52'));
    });

    test('weatherHours and weatherDaily use timeline endpoints', () {
      expect(
        Configuration.weatherHours(lat: 1, lon: 2),
        contains('onecall/timeline/1h'),
      );
      expect(
        Configuration.weatherDaily(lat: 1, lon: 2),
        contains('onecall/timeline/1day'),
      );
    });

    test('Supabase URL default is non-empty without dart-define', () {
      expect(Configuration.urlSupabase, isNotEmpty);
      expect(Configuration.urlSupabase, startsWith('https://'));
    });
  });
}
