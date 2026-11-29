import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:weather_app/core/error/failure/failure.dart';
import 'package:weather_app/core/validators/auth_validator/auth_validator.dart';
import 'package:weather_app/feature/auth/domain/repository/auth_repository.dart';
import 'package:weather_app/feature/auth/domain/use_cases/auth_use_cases.dart';

class _FakeAuthRepository implements AuthRepository {
  int signInCalls = 0;
  int signUpCalls = 0;
  int signOutCalls = 0;

  @override
  Future<Either<Failure, Unit>> signIn(String email, String password) async {
    signInCalls++;
    return right(unit);
  }

  @override
  Future<Either<Failure, Unit>> signUp(String email, String password) async {
    signUpCalls++;
    return right(unit);
  }

  @override
  Future<Either<Failure, Unit>> signOut() async {
    signOutCalls++;
    return right(unit);
  }

  @override
  Session? get getCurrentSession => null;
}

void main() {
  late _FakeAuthRepository repo;
  late AuthUseCase useCase;

  setUp(() {
    repo = _FakeAuthRepository();
    useCase = AuthUseCase(repo, AuthValidator());
  });

  group('AuthUseCase.login', () {
    test('returns ValidationFailure and skips repository on bad email',
        () async {
      final result = await useCase.login(
        email: 'bad',
        password: 'Password1!',
      );

      expect(result.isLeft(), isTrue);
      result.fold(
        (f) => expect(f, isA<ValidationFailure>()),
        (_) => fail('expected left'),
      );
      expect(repo.signInCalls, 0);
    });

    test('delegates to repository when credentials are valid', () async {
      final result = await useCase.login(
        email: 'user@example.com',
        password: 'Password1!',
      );

      expect(result, right(unit));
      expect(repo.signInCalls, 1);
    });
  });

  group('AuthUseCase.signUp', () {
    test('returns ValidationFailure when passwords mismatch', () async {
      final result = await useCase.signUp(
        email: 'user@example.com',
        password: 'Password1!',
        repeatPassword: 'Other1!',
      );

      expect(result.isLeft(), isTrue);
      expect(repo.signUpCalls, 0);
    });

    test('delegates to repository when sign-up is valid', () async {
      final result = await useCase.signUp(
        email: 'user@example.com',
        password: 'Password1!',
        repeatPassword: 'Password1!',
      );

      expect(result, right(unit));
      expect(repo.signUpCalls, 1);
    });
  });

  test('logout delegates to repository', () async {
    final result = await useCase.logout();
    expect(result, right(unit));
    expect(repo.signOutCalls, 1);
  });
}
