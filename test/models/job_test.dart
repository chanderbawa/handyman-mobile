import 'package:flutter_test/flutter_test.dart';
import 'package:handyman_mobile/models/job.dart';
import 'package:handyman_mobile/models/location.dart';

void main() {
  group('Job Model Tests', () {
    test('Job.fromJson creates valid Job object', () {
      final json = {
        'id': 1,
        'title': 'Lawn Mowing',
        'description': 'Need lawn mowed',
        'category': 'landscaping',
        'status': 'open',
        'budget_min': 50.0,
        'budget_max': 100.0,
        'location': {
          'latitude': 40.7128,
          'longitude': -74.0060,
          'address': '123 Main St',
        },
        'created_at': '2024-01-01T00:00:00Z',
      };

      final job = Job.fromJson(json);

      expect(job.id, 1);
      expect(job.title, 'Lawn Mowing');
      expect(job.description, 'Need lawn mowed');
      expect(job.category, 'landscaping');
      expect(job.status, 'open');
      expect(job.budgetMin, 50.0);
      expect(job.budgetMax, 100.0);
      expect(job.location, isNotNull);
    });

    test('Job.toJson converts Job to JSON correctly', () {
      final job = Job(
        id: 1,
        title: 'Lawn Mowing',
        description: 'Need lawn mowed',
        category: 'landscaping',
        status: 'open',
        budgetMin: 50.0,
        budgetMax: 100.0,
        location: Location(
          latitude: 40.7128,
          longitude: -74.0060,
          address: '123 Main St',
        ),
        createdAt: DateTime.parse('2024-01-01T00:00:00Z'),
      );

      final json = job.toJson();

      expect(json['id'], 1);
      expect(json['title'], 'Lawn Mowing');
      expect(json['category'], 'landscaping');
      expect(json['status'], 'open');
    });

    test('Job status transitions work correctly', () {
      final job = Job(
        id: 1,
        title: 'Test Job',
        description: 'Test',
        category: 'handyman',
        status: 'open',
        budgetMin: 50.0,
        budgetMax: 100.0,
        location: Location(
          latitude: 40.7128,
          longitude: -74.0060,
          address: '123 Main St',
        ),
        createdAt: DateTime.now(),
      );

      expect(job.isOpen, isTrue);
      expect(job.isCompleted, isFalse);
    });

    test('Job budget range is valid', () {
      final job = Job(
        id: 1,
        title: 'Test Job',
        description: 'Test',
        category: 'handyman',
        status: 'open',
        budgetMin: 50.0,
        budgetMax: 100.0,
        location: Location(
          latitude: 40.7128,
          longitude: -74.0060,
          address: '123 Main St',
        ),
        createdAt: DateTime.now(),
      );

      expect(job.budgetMin, lessThanOrEqualTo(job.budgetMax));
      expect(job.budgetRange, '${job.budgetMin} - ${job.budgetMax}');
    });
  });
}
