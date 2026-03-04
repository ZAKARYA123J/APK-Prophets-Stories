import 'dart:convert';
import 'package:histoires_prophetes/config/api_config.dart';
import 'package:http/http.dart' as http;

class AuthService {
  static Future<Map<String, dynamic>> login(String username, String password) async {
    try {
      final response = await http.post(
        Uri.parse(ApiConfig.loginUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'username': username,
          'password': password,
        }),
      );

      final data = jsonDecode(response.body);
      if (response.statusCode == 200 && data['success'] == true) {
        return data;
      } else {
        return {
          'success': false,
          'error': data['error'] ?? 'Erreur lors de la connexion',
          'details': data['details'] ?? data['errors'],
        };
      }
    } catch (e) {
      return {
        'success': false,
        'error': 'Erreur réseau: $e',
      };
    }
  }

  static Future<Map<String, dynamic>> register({
    required String username,
    required String email,
    required String password,
    required String confirmPassword,
    String? firstName,
    String? lastName,
  }) async {
    try {
      final Map<String, dynamic> body = {
        'username': username,
        'email': email,
        'password': password,
        'confirm_password': confirmPassword,
      };

      if (firstName != null && firstName.isNotEmpty) body['first_name'] = firstName;
      if (lastName != null && lastName.isNotEmpty) body['last_name'] = lastName;

      final response = await http.post(
        Uri.parse(ApiConfig.registerUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );

      final data = jsonDecode(response.body);
      if ((response.statusCode == 200 || response.statusCode == 201) && data['success'] == true) {
        return data;
      } else {
        return {
          'success': false,
          'error': data['error'] ?? 'Erreur lors de l\'inscription',
          'details': data['details'] ?? data['errors'],
        };
      }
    } catch (e) {
      return {
        'success': false,
        'error': 'Erreur réseau: $e',
      };
    }
  }

  static Future<Map<String, dynamic>> verifyOtp(String email, String otpCode) async {
    try {
      final response = await http.post(
        Uri.parse(ApiConfig.verifyOtpUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'otp_code': otpCode,
        }),
      );

      final data = jsonDecode(response.body);
      if (response.statusCode == 200 && data['success'] == true) {
        return data;
      } else {
        return {
          'success': false,
          'error': data['error'] ?? 'Code OTP invalide',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'error': 'Erreur réseau: $e',
      };
    }
  }

  static Future<Map<String, dynamic>> resendOtp(String email) async {
    try {
      final response = await http.post(
        Uri.parse(ApiConfig.resendOtpUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
        }),
      );

      final data = jsonDecode(response.body);
      if (response.statusCode == 200 && data['success'] == true) {
        return data;
      } else {
        return {
          'success': false,
          'error': data['error'] ?? 'Erreur lors de l\'envoi du code OTP',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'error': 'Erreur réseau: $e',
      };
    }
  }
}
