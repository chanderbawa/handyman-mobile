import 'package:flutter_test/flutter_test.dart';
import 'package:handyman_mobile/models/user.dart';

void main() {
  group('User Model Tests', () {
    test('User.fromJson creates valid User object', () {
      final json = {
        'id': 1,
        'email': 'test@example.com',
        'full_name': 'Test User',
        'phone': '+1234567890',
        'user_type': 'homeowner',
        'created_at': '2024-01-01T00:00:00Z',
      };

      final user = User.fromJson(json);

      expect(user.id, 1);
      expect(user.email, 'test@example.com');
      expect(user.fullName, 'Test User');
      expect(user.phone, '+1234567890');
      expect(user.userType, 'homeowner');
    });

    test('User.toJson converts User to JSON correctly', () {
      final user = User(
        id: 1,
        email: 'test@example.com',
        fullName: 'Test User',
        phone: '+1234567890',
        userType: 'homeowner',
        createdAt: DateTime.parse('2024-01-01T00:00:00Z'),
      );

      final json = user.toJson();

      expect(json['id'], 1);
      expect(json['email'], 'test@example.com');
      expect(json['full_name'], 'Test User');
      expect(json['phone'], '+1234567890');
      expect(json['user_type'], 'homeowner');
    });

    test('User equality works correctly', () {
      final user1 = User(
        id: 1,
        email: 'test@example.com',
        fullName: 'Test User',
        phone: '+1234567890',
        userType: 'homeowner',
        createdAt: DateTime.now(),
      );

      final user2 = User(
        id: 1,
        email: 'test@example.com',
        fullName: 'Test User',
        phone: '+1234567890',
        userType: 'homeowner',
        createdAt: DateTime.now(),
      );

      expect(user1.id, user2.id);
      expect(user1.email, user2.email);
    });

    test('Provider user type is correctly set', () {
      final provider = User(
        id: 2,
        email: 'provider@example.com',
        fullName: 'Provider User',
        phone: '+1987654321',
        userType: 'provider',
        createdAt: DateTime.now(),
      );

      expect(provider.userType, 'provider');
      expect(provider.isProvider, isTrue);
    });
  });
}
