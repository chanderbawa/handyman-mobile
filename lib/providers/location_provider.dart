import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../services/api_service.dart';
import '../models/location.dart';

class LocationProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  List<LocationModel> _locations = [];
  Position? _currentPosition;
  bool _isLoading = false;

  List<LocationModel> get locations => _locations;
  Position? get currentPosition => _currentPosition;
  bool get isLoading => _isLoading;

  Future<LocationModel> createLocation({
    required int userId,
    required String street,
    required String city,
    required String state,
    required String zipCode,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      // For now, use approximate coordinates based on zip code
      // In production, use a geocoding service
      final location = LocationCreate(
        userId: userId,
        streetAddress: street,
        city: city,
        state: state,
        zipCode: zipCode,
        latitude: 0.0, // TODO: Add geocoding service
        longitude: 0.0,
      );
      
      final createdLocation = await _apiService.createLocation(location);
      _locations.add(createdLocation);
      return createdLocation;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadUserLocations(int userId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _locations = await _apiService.getUserLocations(userId);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Position?> getCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return null;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return null;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return null;
      }

      _currentPosition = await Geolocator.getCurrentPosition();
      notifyListeners();
      return _currentPosition;
    } catch (e) {
      return null;
    }
  }

  Future<void> updateProviderLocation(int providerId) async {
    if (_currentPosition != null) {
      await _apiService.updateProviderLocation(
        providerId,
        _currentPosition!.latitude,
        _currentPosition!.longitude,
      );
    }
  }
}
