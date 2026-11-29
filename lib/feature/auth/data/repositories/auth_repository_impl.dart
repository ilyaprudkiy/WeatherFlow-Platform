import 'package:dartz/dartz.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:weather_app/core/error/failure/failure.dart';
import 'package:weather_app/core/error/mappers/supabase_error_mapper.dart';
import 'package:weather_app/feature/auth/data/data_sources/auth_remote_data_source.dart';
import 'package:weather_app/feature/auth/domain/repository/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final SupabaseErrorMapper errorMapper;

  AuthRepositoryImpl(this.remoteDataSource, this.errorMapper);

  @override
  Future<Either<Failure, Unit>> signUp(String email, String password) async {
    try {
      await remoteDataSource.register(password: password, email: email);
      return right(unit);
    } catch (e) {
      return left(errorMapper.map(e, context: 'AuthRepository.signUp'));
    }
  }

  @override
  Future<Either<Failure, Unit>> signIn(String email, String password) async {
    try {
      await remoteDataSource.login(password: password, email: email);
      return right(unit);
    } catch (e) {
      return left(errorMapper.map(e, context: 'AuthRepository.signIn'));
    }
  }

  @override
  Future<Either<Failure, Unit>> signOut() async {
    try {
      await remoteDataSource.logout();
      return right(unit);
    } catch (e) {
      return left(errorMapper.map(e, context: 'AuthRepository.logout'));
    }
  }

  @override
  Session? get getCurrentSession {
    return remoteDataSource.getCurrentSession;
  }
}
