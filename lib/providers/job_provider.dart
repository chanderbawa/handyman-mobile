import 'dart:io';
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/job.dart';

class JobProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  List<Job> _jobs = [];
  List<JobCard> _nearbyJobs = [];
  bool _isLoading = false;

  List<Job> get jobs => _jobs;
  List<JobCard> get nearbyJobs => _nearbyJobs;
  bool get isLoading => _isLoading;

  Future<void> createJob({
    required int locationId,
    required int userId,
    required String description,
    List<File>? images,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      final createdJobs = await _apiService.createJob(
        locationId: locationId,
        userId: userId,
        description: description,
        images: images,
      );
      _jobs.addAll(createdJobs);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadUserJobs(int userId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _jobs = await _apiService.getUserJobs(userId);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadNearbyJobs(int providerId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _nearbyJobs = await _apiService.getNearbyJobs(providerId);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> acceptJob(int jobId, int providerId) async {
    try {
      await _apiService.acceptJob(jobId, providerId);
      _nearbyJobs.removeWhere((job) => job.id == jobId);
      notifyListeners();
    } catch (e) {
      rethrow;
    }
  }

  void removeJobCard(JobCard job) {
    _nearbyJobs.remove(job);
    notifyListeners();
  }
}
