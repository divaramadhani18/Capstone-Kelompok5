import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/api_endpoints.dart';

/// Pure HTTP client service for communicating with the Back-End REST API.
class ApiService {
  final http.Client _client;

  ApiService({http.Client? client}) : _client = client ?? http.Client();

  Map<String, String> _headers(String? token) {
    final headers = {'Content-Type': 'application/json'};
    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }
    return headers;
  }

  Future<Map<String, dynamic>> post(
    String endpoint, {
    required Map<String, dynamic> body,
    String? token,
  }) async {
    final response = await _client.post(
      Uri.parse('${ApiEndpoints.baseUrl}$endpoint'),
      headers: _headers(token),
      body: jsonEncode(body),
    );
    return _processResponse(response);
  }

  Future<dynamic> get(
    String endpoint, {
    Map<String, String>? queryParameters,
    String? token,
  }) async {
    final uri = Uri.parse('${ApiEndpoints.baseUrl}$endpoint').replace(
      queryParameters: (queryParameters != null && queryParameters.isNotEmpty)
          ? queryParameters
          : null,
    );
    final response = await _client.get(uri, headers: _headers(token));
    return _processResponse(response);
  }

  dynamic _processResponse(http.Response response) {
    final decoded = response.body.isNotEmpty ? jsonDecode(response.body) : {};
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return decoded;
    }
    final message = (decoded is Map<String, dynamic>)
        ? (decoded['message'] ?? 'Permintaan gagal (${response.statusCode})')
        : 'Permintaan gagal (${response.statusCode})';
    throw Exception(message);
  }
}
