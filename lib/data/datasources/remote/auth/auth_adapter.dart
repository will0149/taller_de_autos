import 'dart:convert';

import 'package:http/http.dart' as http;

class AuthAdapter {
  final http.Client _client;
  final String _baseUrl;

  AuthAdapter(this._client, this._baseUrl);

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await _client.post(
      Uri.parse('$_baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    if (response.statusCode == 200) {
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
