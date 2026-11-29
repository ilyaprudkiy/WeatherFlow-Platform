import 'package:dartz/dartz.dart';
import 'package:weather_app/core/error/failure/failure.dart';
import 'package:weather_app/feature/saved_cities/domain/entity/saved_city.dart';

abstract class SavedCitiesRepository {
  Future<Either<Failure, List<SavedCity>>> loadSavedCities();

  Future<Either<Failure, Unit>> saveCity(SavedCity city);

  Future<Either<Failure, Unit>> removeCity(String cityName);

  Future<Either<Failure, bool>> isCitySaved(String cityName);
}
