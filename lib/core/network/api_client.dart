import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../config/api_config.dart';
import '../storage/local_storage.dart';

class ApiClient {

  /// ================= COMMON HEADERS =================
  static Future<Map<String, String>> _headers(
      {Map<String, String>? extra}) async {
    final token = await LocalStorage.getToken();

    return {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      if (token != null && token.isNotEmpty)
        'Authorization': 'Bearer $token',
      if (extra != null) ...extra,
    };
  }

  /// ================= POST =================
  static Future<http.Response> post(
    String endpoint, {
    Map<String, dynamic>? body,
    Map<String, String>? headers,
  }) async {
    return http.post(
      Uri.parse(ApiConfig.baseUrl + endpoint),
      headers: await _headers(extra: headers),
      body: jsonEncode(body ?? {}),
    );
  }

  /// ================= GET =================
  static Future<http.Response> get(
    String endpoint, {
    Map<String, String>? headers,
  }) async {
    return http.get(
      Uri.parse(ApiConfig.baseUrl + endpoint),
      headers: await _headers(extra: headers),
    );
  }
}
