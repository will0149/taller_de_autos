import 'dart:convert';

import 'package:http/http.dart' as http;

// Set to true to skip real HTTP calls and return hardcoded mock responses.
const _mockEnabled = true;

class AuthAdapter {
  final http.Client _client;
  final String _baseUrl;

  AuthAdapter(this._client, this._baseUrl);

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    if (_mockEnabled) {
      return {'token': 'mock-token-dev-12345'};
    }
    final response = await _client.post(
      Uri.parse('$_baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );
    return _handleResponse(response);
  }

  Future<void> logout(String token) async {
    if (_mockEnabled) return;
    final response = await _client.post(
      Uri.parse('$_baseUrl/auth/logout'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );
    _handleResponse(response);
  }

  Future<Map<String, dynamic>> register({
    required String email,
    required String password,
    required String firstName,
    required String alias,
  }) async {
    if (_mockEnabled) {
      return {
        'email': email,
        'first_name': firstName,
        'username': alias,
        'last_name': null,
        'avatar': null,
        'bio': null,
        'link': null,
        'userType': 1,
      };
    }
    final response = await _client.post(
      Uri.parse('$_baseUrl/auth/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': email,
        'password': password,
        'first_name': firstName,
        'username': alias,
      }),
    );
    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> getProfile(String token) async {
    if (_mockEnabled) {
      return {
        'email': 'dev@harpyregistry.com',
        'first_name': 'Usuario',
        'username': 'dev_user',
        'last_name': 'Demo',
        'avatar': null,
        'bio': null,
        'link': null,
        'userType': 1,
      };
    }
    final response = await _client.get(
      Uri.parse('$_baseUrl/auth/profile'),
      headers: {'Authorization': 'Bearer $token'},
    );
    return _handleResponse(response);
  }

  Map<String, dynamic> _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (response.body.isEmpty) return {};
      return jsonDecode(response.body) as Map<String, dynamic>;
    }
    throw HttpException(response.statusCode, response.body);
  }
}

class HttpException implements Exception {
  final int statusCode;
  final String body;

  const HttpException(this.statusCode, this.body);

  @override
  String toString() => 'HttpException($statusCode): $body';
}
