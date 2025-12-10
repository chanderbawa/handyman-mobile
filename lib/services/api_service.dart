import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/user.dart';
import '../models/job.dart';
import '../models/location.dart';
import '../config/environment.dart';

class ApiService {
  // API base URL is automatically configured based on platform
  // Web: Uses nginx proxy (/api/v1)
  // iOS: localhost:8000
  // Android: 10.0.2.2:8000
  static String get baseUrl => Environment.apiBaseUrl;
  
  String? _token;

  void setToken(String token) {
    _token = token;
  }

  Map<String, String> get _headers => {
        'Content-Type': 'application/json',
        if (_token != null) 'Authorization': 'Bearer $_token',
      };

  // Auth
  Future<AuthResponse> registerUser(String email, String password, String fullName) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/register/user'),
      headers: _headers,
      body: jsonEncode({
        'email': email,
        'password': password,
        'full_name': fullName,
      }),
    );

    if (response.statusCode == 201) {
      return AuthResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to register: ${response.body}');
    }
  }

  Future<AuthResponse> registerProvider(
    String email,
    String password,
    String fullName,
    String phoneNumber,
    List<String> jobTypes,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/register/provider'),
      headers: _headers,
      body: jsonEncode({
        'email': email,
        'password': password,
        'full_name': fullName,
        'phone': phoneNumber,
        'job_types': jobTypes,
      }),
    );

    if (response.statusCode == 201) {
      return AuthResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to register: ${response.body}');
    }
  }

  Future<AuthResponse> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login/user'),
      headers: {'Content-Type': 'application/x-www-form-urlencoded'},
      body: {
        'username': email,
        'password': password,
      },
    );

    if (response.statusCode == 200) {
      return AuthResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to login: ${response.body}');
    }
  }

  // Locations
  Future<LocationModel> createLocation(LocationCreate location) async {
    final response = await http.post(
      Uri.parse('$baseUrl/locations/create'),
      headers: _headers,
      body: jsonEncode(location.toJson()),
    );

    if (response.statusCode == 201) {
      return LocationModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to create location: ${response.body}');
    }
  }

  Future<List<LocationModel>> getUserLocations(int userId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/locations/user/$userId'),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => LocationModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to get locations: ${response.body}');
    }
  }

  // Jobs
  Future<List<Job>> createJob({
    required int locationId,
    required int userId,
    required String description,
    List<File>? images,
  }) async {
    var request = http.MultipartRequest(
      'POST',
      Uri.parse('$baseUrl/jobs/create'),
    );

    request.headers.addAll(_headers);
    request.fields['location_id'] = locationId.toString();
    request.fields['user_id'] = userId.toString();
    request.fields['description'] = description;

    if (images != null) {
      for (var image in images) {
        request.files.add(await http.MultipartFile.fromPath('images', image.path));
      }
    }

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 201) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Job.fromJson(json)).toList();
    } else {
      throw Exception('Failed to create job: ${response.body}');
    }
  }

  Future<List<Job>> getUserJobs(int userId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/jobs/user/$userId'),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Job.fromJson(json)).toList();
    } else {
      throw Exception('Failed to get jobs: ${response.body}');
    }
  }

  // Provider - Get nearby jobs
  Future<List<JobCard>> getNearbyJobs(int providerId, {double radiusKm = 10.0}) async {
    final response = await http.get(
      Uri.parse('$baseUrl/providers/$providerId/nearby-jobs?radius_km=$radiusKm'),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => JobCard.fromJson(json)).toList();
    } else {
      throw Exception('Failed to get nearby jobs: ${response.body}');
    }
  }

  // Provider - Accept job
  Future<void> acceptJob(int jobId, int providerId) async {
    final response = await http.post(
      Uri.parse('$baseUrl/jobs/$jobId/accept'),
      headers: _headers,
      body: jsonEncode({
        'provider_id': providerId,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to accept job: ${response.body}');
    }
  }

  // Provider - Update location
  Future<void> updateProviderLocation(int providerId, double lat, double lng) async {
    final response = await http.put(
      Uri.parse('$baseUrl/providers/$providerId/location'),
      headers: _headers,
      body: jsonEncode({
        'latitude': lat,
        'longitude': lng,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to update location: ${response.body}');
    }
  }
}
