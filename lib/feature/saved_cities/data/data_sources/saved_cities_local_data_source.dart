import 'package:hive_flutter/hive_flutter.dart';
import 'package:weather_app/feature/saved_cities/domain/entity/saved_city.dart';

class SavedCitiesLocalDataSource {
  static const boxName = 'saved_cities';
  static const _citiesKey = 'cities';

  Box<dynamic>? _box;

  Future<void> init() async {
    _box ??= await Hive.openBox<dynamic>(boxName);
  }

  Future<List<SavedCity>> readAll() async {
    await init();
    final raw = _box!.get(_citiesKey);
    if (raw is! List) return const [];

    return raw
        .whereType<Map>()
        .map((item) => SavedCity.fromMap(item))
        .where((city) => city.cityName.trim().isNotEmpty)
        .toList();
  }

  Future<void> writeAll(List<SavedCity> cities) async {
    await init();
    await _box!.put(
      _citiesKey,
      cities.map((city) => city.toMap()).toList(growable: false),
    );
  }
}
