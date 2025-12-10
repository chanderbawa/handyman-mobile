import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/api_service.dart';
import '../models/user.dart';

class AuthProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  User? _user;
  String? _token;
  bool _isLoading = false;

  User? get user => _user;
  String? get token => _token;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _token != null;
  bool get isProvider => _user?.userType == 'provider';

  Future<void> loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('token');
    if (_token != null) {
      _apiService.setToken(_token!);
      final userJson = prefs.getString('user');
      if (userJson != null) {
        // In a real app, you'd parse this JSON
        // For now, we'll just mark as authenticated
        notifyListeners();
      }
    }
  }

  Future<void> registerUser(String email, String password, String fullName) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await _apiService.registerUser(email, password, fullName);
      await _saveAuth(response);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> registerProvider(
    String email,
    String password,
    String fullName,
    String phoneNumber,
    List<String> jobTypes,
  ) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await _apiService.registerProvider(
        email,
        password,
        fullName,
        phoneNumber,
        jobTypes,
      );
      await _saveAuth(response);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await _apiService.login(email, password);
      await _saveAuth(response);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _saveAuth(AuthResponse response) async {
    _token = response.accessToken;
    _user = response.user;
    _apiService.setToken(_token!);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', _token!);
    // In a real app, save user JSON here

    notifyListeners();
  }

  Future<void> logout() async {
    _token = null;
    _user = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    notifyListeners();
  }
}
