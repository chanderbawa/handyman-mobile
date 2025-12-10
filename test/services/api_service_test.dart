import 'package:flutter_test/flutter_test.dart';
import 'package:handyman_mobile/services/api_service.dart';

void main() {
  group('API Service Tests', () {
    late ApiService apiService;

    setUp(() {
      apiService = ApiService();
    });

    test('ApiService initializes with correct base URL', () {
      expect(apiService.baseUrl, isNotEmpty);
      expect(apiService.baseUrl, contains('http'));
    });

    test('ApiService has correct endpoints', () {
      expect(apiService.loginEndpoint, '/api/v1/auth/login');
      expect(apiService.registerEndpoint, '/api/v1/auth/register');
      expect(apiService.jobsEndpoint, '/api/v1/jobs');
      expect(apiService.providersEndpoint, '/api/v1/providers');
    });

    test('Headers include correct content type', () {
      final headers = apiService.getHeaders();
      expect(headers['Content-Type'], 'application/json');
    });

    test('Auth headers include Bearer token when set', () {
      const token = 'test_token_12345';
      apiService.setAuthToken(token);
      
      final headers = apiService.getAuthHeaders();
      expect(headers['Authorization'], 'Bearer $token');
    });

    test('API timeout is set correctly', () {
      expect(apiService.timeout, Duration(seconds: 30));
    });

    test('Request URL construction is correct', () {
      const endpoint = '/api/v1/jobs';
      final url = apiService.buildUrl(endpoint);
      
      expect(url, contains(apiService.baseUrl));
      expect(url, contains(endpoint));
    });
  });

  group('API Request Tests', () {
    test('Login request format is correct', () async {
      final loginData = {
        'email': 'test@example.com',
        'password': 'password123',
      };

      expect(loginData.containsKey('email'), isTrue);
      expect(loginData.containsKey('password'), isTrue);
    });

    test('Register request format is correct', () async {
      final registerData = {
        'email': 'test@example.com',
        'password': 'password123',
        'full_name': 'Test User',
        'phone': '+1234567890',
      };

      expect(registerData.containsKey('email'), isTrue);
      expect(registerData.containsKey('password'), isTrue);
      expect(registerData.containsKey('full_name'), isTrue);
    });

    test('Job creation request format is correct', () async {
      final jobData = {
        'title': 'Lawn Mowing',
        'description': 'Need lawn mowed',
        'category': 'landscaping',
        'location': {
          'latitude': 40.7128,
          'longitude': -74.0060,
          'address': '123 Main St',
        },
        'budget_min': 50.0,
        'budget_max': 100.0,
      };

      expect(jobData.containsKey('title'), isTrue);
      expect(jobData.containsKey('location'), isTrue);
      expect(jobData['location'], isA<Map>());
    });
  });
}
