import 'package:flutter/foundation.dart';

class Environment {
  // Set this to your deployed backend URL
  static const String productionApiUrl = String.fromEnvironment(
    'API_URL',
    defaultValue: 'https://your-app.onrender.com/api/v1', // Update after deployment
  );

  // API Base URL - automatically configured based on platform
  static String get apiBaseUrl {
    // Use production URL in release mode
    if (kReleaseMode) {
      return productionApiUrl;
    }
    
    // Development URLs
    if (kIsWeb) {
      return 'http://localhost:8000/api/v1';
    } else if (defaultTargetPlatform == TargetPlatform.iOS) {
      return 'http://localhost:8000/api/v1';
    } else if (defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:8000/api/v1';
    } else {
      return 'http://localhost:8000/api/v1';
    }
  }

  static bool get isProduction => kReleaseMode;
  static bool get isDevelopment => kDebugMode;
}
