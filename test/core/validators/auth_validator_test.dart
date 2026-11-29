import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/core/validators/auth_validator/auth_validator.dart';

void main() {
  late AuthValidator validator;

  setUp(() {
    validator = AuthValidator();
  });

  group('AuthValidator.signUpValidate', () {
    test('rejects mismatched passwords', () {
      final failure = validator.signUpValidate(
        email: 'user@example.com',
        password: 'Password1!',
        repeatPassword: 'Password2!',
        context: 'test',
      );
      expect(failure?.message, 'Passwords do not match');
    });

    test('accepts matching valid credentials', () {
      expect(
        validator.signUpValidate(
          email: 'user@example.com',
          password: 'Password1!',
          repeatPassword: 'Password1!',
          context: 'test',
        ),
        isNull,
      );
    });
  });

  group('AuthValidator.loginValidate', () {
    test('returns null for valid login credentials', () {
      expect(
        validator.loginValidate(
          email: 'user@example.com',
          password: 'Password1!',
          context: 'test',
        ),
        isNull,
      );
    });
  });
}
