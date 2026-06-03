import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:dio/dio.dart';
import 'package:employee_app/core/api/api_interceptors.dart';
import 'package:employee_app/core/security/secure_storage_service.dart';

// Generate mocks
@GenerateMocks([
  SecureStorageService,
  RequestInterceptorHandler,
  ErrorInterceptorHandler,
  ResponseInterceptorHandler,
])
import 'api_interceptors_test.mocks.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('AuthInterceptor', () {
    late AuthInterceptor authInterceptor;
    late MockSecureStorageService mockStorage;

    setUp(() {
      mockStorage = MockSecureStorageService();
      authInterceptor = AuthInterceptor(mockStorage);
    });

    group('onRequest', () {
      test('injects auth token into request headers', () async {
        // Arrange
        final options = RequestOptions(path: '/test');
        final handler = MockRequestInterceptorHandler();
        when(mockStorage.getAuthToken()).thenAnswer((_) async => 'test_token');

        // Act
        authInterceptor.onRequest(options, handler);
        await Future.delayed(const Duration(milliseconds: 200));

        // Assert
        expect(options.headers['Authorization'], 'Bearer test_token');
        verify(handler.next(options)).called(1);
      });

      test('skips injection if no token available', () async {
        // Arrange
        final options = RequestOptions(path: '/test');
        final handler = MockRequestInterceptorHandler();
        when(mockStorage.getAuthToken()).thenAnswer((_) async => null);

        // Act
        authInterceptor.onRequest(options, handler);
        await Future.delayed(const Duration(milliseconds: 50));

        // Assert
        expect(options.headers.containsKey('Authorization'), false);
        verify(handler.next(options)).called(1);
      });
    });

    group('onError - 401 handling', () {
      test('attempts token refresh on 401 error', () async {
        // Arrange
        final requestOptions = RequestOptions(path: '/test');
        final response = Response(
          requestOptions: requestOptions,
          statusCode: 401,
        );
        final error = DioException(
          requestOptions: requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
        );
        final handler = MockErrorInterceptorHandler();

        when(
          mockStorage.getRefreshToken(),
        ).thenAnswer((_) async => 'refresh_token');
        when(mockStorage.saveAuthToken(any)).thenAnswer((_) async => {});

        // Act
        authInterceptor.onError(error, handler);
        await Future.delayed(const Duration(milliseconds: 50));

        // Assert
        verify(mockStorage.getRefreshToken()).called(1);
      });

      test('logs out user if refresh fails', () async {
        // Arrange
        final requestOptions = RequestOptions(path: '/test');
        final response = Response(
          requestOptions: requestOptions,
          statusCode: 401,
        );
        final error = DioException(
          requestOptions: requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
        );
        final handler = MockErrorInterceptorHandler();

        when(mockStorage.getRefreshToken()).thenAnswer((_) async => null);
        when(mockStorage.clearAll()).thenAnswer((_) async => {});

        // Act
        authInterceptor.onError(error, handler);
        await Future.delayed(const Duration(milliseconds: 50));

        // Assert
        verify(mockStorage.clearAll()).called(1);
      });
    });
  });

  group('LoggingInterceptor', () {
    late LoggingInterceptor loggingInterceptor;

    setUp(() {
      loggingInterceptor = LoggingInterceptor();
    });

    test('logs requests in development', () {
      // Arrange
      final options = RequestOptions(path: '/test');
      final handler = MockRequestInterceptorHandler();

      // Act
      loggingInterceptor.onRequest(options, handler);

      // Assert
      verify(handler.next(options)).called(1);
    });

    test('logs responses in development', () {
      // Arrange
      final response = Response(
        requestOptions: RequestOptions(path: '/test'),
        statusCode: 200,
      );
      final handler = MockResponseInterceptorHandler();

      // Act
      loggingInterceptor.onResponse(response, handler);

      // Assert
      verify(handler.next(response)).called(1);
    });
  });

  group('RetryInterceptor', () {
    late RetryInterceptor retryInterceptor;

    setUp(() {
      retryInterceptor = RetryInterceptor();
    });

    test('retries on connection timeout', () async {
      // Arrange
      final error = DioException(
        requestOptions: RequestOptions(path: '/test'),
        type: DioExceptionType.connectionTimeout,
      );
      final handler = MockErrorInterceptorHandler();

      // Act
      retryInterceptor.onError(error, handler);
      await Future.delayed(const Duration(milliseconds: 1100));

      // Assert - should attempt retry
      expect(error.requestOptions.extra['retry_count'], isNotNull);
    });

    test('does not retry on 4xx errors', () async {
      // Arrange
      final error = DioException(
        requestOptions: RequestOptions(path: '/test'),
        response: Response(
          requestOptions: RequestOptions(path: '/test'),
          statusCode: 404,
        ),
        type: DioExceptionType.badResponse,
      );
      final handler = MockErrorInterceptorHandler();

      // Act
      retryInterceptor.onError(error, handler);
      await Future.delayed(const Duration(milliseconds: 50));

      // Assert
      verify(handler.next(error)).called(1);
    });

    test('stops after max retries', () async {
      // Arrange
      final requestOptions = RequestOptions(path: '/test');
      requestOptions.extra['retry_count'] = 3; // Max retries
      final error = DioException(
        requestOptions: requestOptions,
        type: DioExceptionType.connectionTimeout,
      );
      final handler = MockErrorInterceptorHandler();

      // Act
      retryInterceptor.onError(error, handler);
      await Future.delayed(const Duration(milliseconds: 50));

      // Assert
      verify(handler.next(error)).called(1);
    });
  });
}
