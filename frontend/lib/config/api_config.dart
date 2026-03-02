/// Backend API configuration .
/// Change [baseUrl] to your backend URL, e.g.:
/// - Android emulator: http://10.0.2.2:8000
/// - iOS simulator: http://127.0.0.1:8000
/// - Real device (same network): http://YOUR_PC_IP:8000
/// - Production: https://your-api.com
class ApiConfig {
  static const String baseUrl = 'http://10.0.2.2:8000';
  static String get prophetsUrl => '$baseUrl/api/prophets/';
  static String get storiesUrl => '$baseUrl/api/stories';
  static String get loginUrl => '$baseUrl/api/login/';
  static String get registerUrl => '$baseUrl/api/register/';
  static String get verifyOtpUrl => '$baseUrl/api/verify-otp/';
  static String get resendOtpUrl => '$baseUrl/api/resend-otp/';
}
