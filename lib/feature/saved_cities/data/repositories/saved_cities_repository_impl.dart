import 'package:dartz/dartz.dart';
import 'package:weather_app/core/error/failure/failure.dart';
import 'package:weather_app/feature/saved_cities/data/data_sources/saved_cities_local_data_source.dart';
import 'package:weather_app/feature/saved_cities/domain/entity/saved_city.dart';
import 'package:weather_app/feature/saved_cities/domain/repository/saved_cities_repository.dart';

class SavedCitiesRepositoryImpl implements SavedCitiesRepository {
  final SavedCitiesLocalDataSource localDataSource;

  SavedCitiesRepositoryImpl(this.localDataSource);

  @override
  Future<Either<Failure, List<SavedCity>>> loadSavedCities() async {
    try {
      final cities = await localDataSource.readAll();
      return right(List.unmodifiable(cities));
    } catch (e) {
      return left(
        UnknownFailure(
          'Failed to load saved cities',
          debugMessage: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, Unit>> saveCity(SavedCity city) async {
    try {
      final cities = await localDataSource.readAll();
      final next = [
        city,
        ...cities.where(
          (item) =>
              item.cityName.toLowerCase() != city.cityName.toLowerCase(),
        ),
      ];
      await localDataSource.writeAll(next);
      return right(unit);
    } catch (e) {
      return left(
        UnknownFailure(
          'Failed to save city',
          debugMessage: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, Unit>> removeCity(String cityName) async {
    try {
      final cities = await localDataSource.readAll();
      final next = cities
          .where(
            (item) => item.cityName.toLowerCase() != cityName.toLowerCase(),
          )
          .toList();
      await localDataSource.writeAll(next);
      return right(unit);
    } catch (e) {
      return left(
        UnknownFailure(
          'Failed to remove city',
          debugMessage: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, bool>> isCitySaved(String cityName) async {
    try {
      final cities = await localDataSource.readAll();
      final isSaved = cities.any(
        (item) => item.cityName.toLowerCase() == cityName.toLowerCase(),
      );
      return right(isSaved);
    } catch (e) {
      return left(
        UnknownFailure(
          'Failed to check saved city',
          debugMessage: e.toString(),
        ),
      );
    }
  }
}
