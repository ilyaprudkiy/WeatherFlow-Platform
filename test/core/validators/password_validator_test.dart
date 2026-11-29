import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/core/error/failure/failure.dart';
import 'package:weather_app/core/validators/auth_validator/password_validator.dart';

void main() {
  group('PasswordValidator', () {
    test('rejects empty password', () {
      final failure = PasswordValidator.passwordValidate('');
      expect(failure, isA<ValidationFailure>());
      expect(failure!.message, 'The password field is empty');
    });

    test('rejects short password', () {
      final failure = PasswordValidator.passwordValidate('Ab1!');
      expect(failure!.message, 'Password must contain at least 8 characters');
    });

    test('rejects password without special character', () {
      final failure = PasswordValidator.passwordValidate('Password1');
      expect(
        failure!.message,
        'Password must contain at least one special character',
      );
    });

    test('accepts strong password', () {
      expect(
        PasswordValidator.passwordValidate('Password1!'),
        isNull,
      );
    });
  });
}
