import 'package:flutter_test/flutter_test.dart';
import 'package:employee_app/core/error/failure.dart';
import 'package:employee_app/core/error/exceptions.dart';

void main() {
  group('Failure classes', () {
    test('ServerFailure should have correct message and code', () {
      const failure = ServerFailure('Server error', code: '500');

      expect(failure.message, 'Server error');
      expect(failure.code, '500');
      expect(failure, isA<Failure>());
    });

    test('NetworkFailure should have correct message', () {
      const failure = NetworkFailure('No internet connection');

      expect(failure.message, 'No internet connection');
      expect(failure, isA<Failure>());
    });

    test('LocationFailure should have correct message', () {
      const failure = LocationFailure('GPS disabled');

      expect(failure.message, 'GPS disabled');
      expect(failure, isA<Failure>());
    });

    test('Failures with same message and code should be equal', () {
      const failure1 = ServerFailure('Error', code: '500');
      const failure2 = ServerFailure('Error', code: '500');

      expect(failure1, equals(failure2));
      expect(failure1.hashCode, equals(failure2.hashCode));
    });
  });

  group('Exception classes', () {
    test('ServerException should have correct message', () {
      const exception = ServerException('API error', code: '500');

      expect(exception.message, 'API error');
      expect(exception.code, '500');
      expect(exception, isA<AppException>());
    });

    test('InvalidStateTransitionException should have correct message', () {
      const exception = InvalidStateTransitionException(
        'Cannot check out from break',
        code: 'INVALID_CHECK_OUT',
      );

      expect(exception.message, 'Cannot check out from break');
      expect(exception.code, 'INVALID_CHECK_OUT');
    });
  });
}
