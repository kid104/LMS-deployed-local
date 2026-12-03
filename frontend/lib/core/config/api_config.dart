
import 'package:flutter/foundation.dart';

/// Central place for the backend address used by every API service.
class ApiConfig {
  const ApiConfig._();

  /// Web uses the same host as the website (Nginx proxies /api to Spring Boot).
  /// Non-web platforms can provide their own URL at build time.
  static String get baseUrl {
    if (kIsWeb) {
      return '${Uri.base.origin}/api';
    }

    return const String.fromEnvironment(
      'API_BASE_URL',
      defaultValue: 'http://10.0.2.2:8080/api',
    );
  }
}
