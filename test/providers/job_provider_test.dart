import 'package:flutter_test/flutter_test.dart';
import 'package:handyman_mobile/providers/job_provider.dart';
import 'package:handyman_mobile/models/job.dart';
import 'package:handyman_mobile/models/location.dart';

void main() {
  group('JobProvider Tests', () {
    late JobProvider jobProvider;

    setUp(() {
      jobProvider = JobProvider();
    });

    test('Initial state has empty jobs list', () {
      expect(jobProvider.jobs, isEmpty);
      expect(jobProvider.isLoading, isFalse);
    });

    test('Add job to list', () {
      final job = Job(
        id: 1,
        title: 'Test Job',
        description: 'Test Description',
        category: 'landscaping',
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

      jobProvider.addJob(job);

      expect(jobProvider.jobs.length, 1);
      expect(jobProvider.jobs.first.id, 1);
      expect(jobProvider.jobs.first.title, 'Test Job');
    });

    test('Remove job from list', () {
      final job = Job(
        id: 1,
        title: 'Test Job',
        description: 'Test Description',
        category: 'landscaping',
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

      jobProvider.addJob(job);
      expect(jobProvider.jobs.length, 1);

      jobProvider.removeJob(job.id);
      expect(jobProvider.jobs, isEmpty);
    });

    test('Update job in list', () {
      final job = Job(
        id: 1,
        title: 'Test Job',
        description: 'Test Description',
        category: 'landscaping',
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

      jobProvider.addJob(job);

      final updatedJob = Job(
        id: 1,
        title: 'Updated Job',
        description: 'Updated Description',
        category: 'landscaping',
        status: 'in_progress',
        budgetMin: 50.0,
        budgetMax: 100.0,
        location: Location(
          latitude: 40.7128,
          longitude: -74.0060,
          address: '123 Main St',
        ),
        createdAt: DateTime.now(),
      );

      jobProvider.updateJob(updatedJob);

      expect(jobProvider.jobs.first.title, 'Updated Job');
      expect(jobProvider.jobs.first.status, 'in_progress');
    });

    test('Filter jobs by category', () {
      final job1 = Job(
        id: 1,
        title: 'Landscaping Job',
        description: 'Test',
        category: 'landscaping',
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

      final job2 = Job(
        id: 2,
        title: 'Handyman Job',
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

      jobProvider.addJob(job1);
      jobProvider.addJob(job2);

      final landscapingJobs = jobProvider.getJobsByCategory('landscaping');
      expect(landscapingJobs.length, 1);
      expect(landscapingJobs.first.category, 'landscaping');
    });

    test('Filter jobs by status', () {
      final openJob = Job(
        id: 1,
        title: 'Open Job',
        description: 'Test',
        category: 'landscaping',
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

      final completedJob = Job(
        id: 2,
        title: 'Completed Job',
        description: 'Test',
        category: 'landscaping',
        status: 'completed',
        budgetMin: 50.0,
        budgetMax: 100.0,
        location: Location(
          latitude: 40.7128,
          longitude: -74.0060,
          address: '123 Main St',
        ),
        createdAt: DateTime.now(),
      );

      jobProvider.addJob(openJob);
      jobProvider.addJob(completedJob);

      final openJobs = jobProvider.getJobsByStatus('open');
      expect(openJobs.length, 1);
      expect(openJobs.first.status, 'open');
    });

    test('Loading state toggles correctly', () {
      expect(jobProvider.isLoading, isFalse);

      jobProvider.setLoading(true);
      expect(jobProvider.isLoading, isTrue);

      jobProvider.setLoading(false);
      expect(jobProvider.isLoading, isFalse);
    });
  });
}
