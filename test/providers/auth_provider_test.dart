import 'package:flutter_test/flutter_test.dart';
import 'package:handyman_mobile/providers/auth_provider.dart';
import 'package:handyman_mobile/models/user.dart';

void main() {
  group('AuthProvider Tests', () {
    late AuthProvider authProvider;

    setUp(() {
      authProvider = AuthProvider();
    });

    test('Initial state is not authenticated', () {
      expect(authProvider.isAuthenticated, isFalse);
      expect(authProvider.currentUser, isNull);
      expect(authProvider.token, isNull);
    });

    test('Loading state toggles correctly', () {
      expect(authProvider.isLoading, isFalse);
      
      authProvider.setLoading(true);
      expect(authProvider.isLoading, isTrue);
      
      authProvider.setLoading(false);
      expect(authProvider.isLoading, isFalse);
    });

    test('Error message is set correctly', () {
      const errorMessage = 'Invalid credentials';
      
      authProvider.setError(errorMessage);
      expect(authProvider.error, errorMessage);
      expect(authProvider.hasError, isTrue);
    });

    test('Clear error works correctly', () {
      authProvider.setError('Some error');
      expect(authProvider.hasError, isTrue);
      
      authProvider.clearError();
      expect(authProvider.hasError, isFalse);
      expect(authProvider.error, isNull);
    });

    test('Login success sets user and token', () {
      final user = User(
        id: 1,
        email: 'test@example.com',
        fullName: 'Test User',
        phone: '+1234567890',
        userType: 'homeowner',
        createdAt: DateTime.now(),
      );
      const token = 'test_token_12345';

      authProvider.setUser(user);
      authProvider.setToken(token);

      expect(authProvider.isAuthenticated, isTrue);
      expect(authProvider.currentUser, user);
      expect(authProvider.token, token);
    });

    test('Logout clears user and token', () {
      final user = User(
        id: 1,
        email: 'test@example.com',
        fullName: 'Test User',
        phone: '+1234567890',
        userType: 'homeowner',
        createdAt: DateTime.now(),
      );

      authProvider.setUser(user);
      authProvider.setToken('test_token');
      
      authProvider.logout();

      expect(authProvider.isAuthenticated, isFalse);
      expect(authProvider.currentUser, isNull);
      expect(authProvider.token, isNull);
    });

    test('User type is correctly identified', () {
      final homeowner = User(
        id: 1,
        email: 'homeowner@example.com',
        fullName: 'Homeowner',
        phone: '+1234567890',
        userType: 'homeowner',
        createdAt: DateTime.now(),
      );

      final provider = User(
        id: 2,
        email: 'provider@example.com',
        fullName: 'Provider',
        phone: '+1987654321',
        userType: 'provider',
        createdAt: DateTime.now(),
      );

      authProvider.setUser(homeowner);
      expect(authProvider.isHomeowner, isTrue);
      expect(authProvider.isProvider, isFalse);

      authProvider.setUser(provider);
      expect(authProvider.isHomeowner, isFalse);
      expect(authProvider.isProvider, isTrue);
    });
  });
}
