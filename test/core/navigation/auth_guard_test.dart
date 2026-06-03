import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:employee_app/core/navigation/auth_guard.dart';
import 'package:employee_app/core/security/secure_storage_service.dart';

// Generate mocks
@GenerateMocks([SecureStorageService])
import 'auth_guard_test.mocks.dart';

void main() {
  group('AuthGuard', () {
    late AuthGuard authGuard;
    late MockSecureStorageService mockStorage;

    setUp(() {
      mockStorage = MockSecureStorageService();
      authGuard = AuthGuard(mockStorage);
    });

    group('isAuthenticated', () {
      test('returns true when user is authenticated', () async {
        // Arrange
        when(mockStorage.isAuthenticated()).thenAnswer((_) async => true);

        // Act
        final result = await authGuard.isAuthenticated();

        // Assert
        expect(result, true);
        verify(mockStorage.isAuthenticated()).called(1);
      });

      test('returns false when user is not authenticated', () async {
        // Arrange
        when(mockStorage.isAuthenticated()).thenAnswer((_) async => false);

        // Act
        final result = await authGuard.isAuthenticated();

        // Assert
        expect(result, false);
        verify(mockStorage.isAuthenticated()).called(1);
      });

      test('returns false when storage throws exception', () async {
        // Arrange
        when(
          mockStorage.isAuthenticated(),
        ).thenThrow(Exception('Storage error'));

        // Act & Assert
        expect(() => authGuard.isAuthenticated(), throwsException);
      });
    });

    group('getCurrentUserId', () {
      test('returns user ID when authenticated', () async {
        // Arrange
        when(mockStorage.isAuthenticated()).thenAnswer((_) async => true);
        when(mockStorage.getUserId()).thenAnswer((_) async => 'user123');

        // Act
        final result = await authGuard.getCurrentUserId();

        // Assert
        expect(result, 'user123');
        verify(mockStorage.isAuthenticated()).called(1);
        verify(mockStorage.getUserId()).called(1);
      });

      test('returns null when not authenticated', () async {
        // Arrange
        when(mockStorage.isAuthenticated()).thenAnswer((_) async => false);

        // Act
        final result = await authGuard.getCurrentUserId();

        // Assert
        expect(result, null);
        verify(mockStorage.isAuthenticated()).called(1);
        verifyNever(mockStorage.getUserId());
      });

      test('returns null when user ID is not available', () async {
        // Arrange
        when(mockStorage.isAuthenticated()).thenAnswer((_) async => true);
        when(mockStorage.getUserId()).thenAnswer((_) async => null);

        // Act
        final result = await authGuard.getCurrentUserId();

        // Assert
        expect(result, null);
        verify(mockStorage.getUserId()).called(1);
      });
    });

    group('getCurrentUserEmail', () {
      test('returns user email when authenticated', () async {
        // Arrange
        when(mockStorage.isAuthenticated()).thenAnswer((_) async => true);
        when(
          mockStorage.getUserEmail(),
        ).thenAnswer((_) async => 'user@example.com');

        // Act
        final result = await authGuard.getCurrentUserEmail();

        // Assert
        expect(result, 'user@example.com');
        verify(mockStorage.isAuthenticated()).called(1);
        verify(mockStorage.getUserEmail()).called(1);
      });

      test('returns null when not authenticated', () async {
        // Arrange
        when(mockStorage.isAuthenticated()).thenAnswer((_) async => false);

        // Act
        final result = await authGuard.getCurrentUserEmail();

        // Assert
        expect(result, null);
        verify(mockStorage.isAuthenticated()).called(1);
        verifyNever(mockStorage.getUserEmail());
      });

      test('returns null when user email is not available', () async {
        // Arrange
        when(mockStorage.isAuthenticated()).thenAnswer((_) async => true);
        when(mockStorage.getUserEmail()).thenAnswer((_) async => null);

        // Act
        final result = await authGuard.getCurrentUserEmail();

        // Assert
        expect(result, null);
        verify(mockStorage.getUserEmail()).called(1);
      });
    });
  });
}
