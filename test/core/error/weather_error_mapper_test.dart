import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/core/error/failure/failure.dart';
import 'package:weather_app/core/error/mappers/weather_error_mapper.dart';

void main() {
  late WeatherErrorMapper mapper;

  setUp(() {
    mapper = WeatherErrorMapper();
  });

  test('maps SocketException to NetworkFailure', () {
    final failure = mapper.map(const SocketException('offline'), context: 't:');
    expect(failure, isA<NetworkFailure>());
    expect(failure.message, 'Нет подключения к интернету');
    expect(failure.debugMessage, contains('t:'));
  });

  test('maps TimeoutException to NetworkFailure', () {
    final failure = mapper.map(TimeoutException('slow'));
    expect(failure, isA<NetworkFailure>());
    expect(failure.message, 'Превышено время ожидания');
  });

  test('maps unknown errors to UnknownFailure', () {
    final failure = mapper.map(StateError('boom'));
    expect(failure, isA<UnknownFailure>());
    expect(failure.message, 'неизвестная ошибка');
  });
}
