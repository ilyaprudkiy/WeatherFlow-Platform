import 'package:dartz/dartz.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:weather_app/core/error/failure/failure.dart';

abstract class AuthRepository {
  Future<Either<Failure, Unit>> signIn(String email, String password);

  Future<Either<Failure, Unit>> signUp(String email, String password);

  Future<Either<Failure, Unit>> signOut();

  Session? get getCurrentSession;
}
