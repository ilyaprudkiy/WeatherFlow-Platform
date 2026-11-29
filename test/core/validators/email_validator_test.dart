import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/core/error/failure/failure.dart';
import 'package:weather_app/core/validators/auth_validator/email_validator.dart';

void main() {
  group('EmailValidator', () {
    test('rejects empty email', () {
      final failure = EmailValidator.emailValidate('   ');
      expect(failure, isA<ValidationFailure>());
      expect(failure!.message, 'The email field is empty');
    });

    test('rejects malformed email', () {
      final failure = EmailValidator.emailValidate('not-an-email');
      expect(failure, isA<ValidationFailure>());
      expect(failure!.message, 'not correct email');
    });

    test('accepts valid email', () {
      expect(EmailValidator.emailValidate('user@example.com'), isNull);
    });
  });
}
