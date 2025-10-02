/// Constantes globais do aplicativo
class AppConstants {
  // API
  static const String baseUrl = 'https://api.example.com';
  static const String apiVersion = 'v1';
  
  // Timeouts
  static const int connectionTimeout = 30000; // 30 segundos
  static const int receiveTimeout = 30000;
  
  // Storage Keys
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userIdKey = 'user_id';
  
  // App Info
  static const String appName = 'Meu App Flutter';
  static const String appVersion = '1.0.0';
}
