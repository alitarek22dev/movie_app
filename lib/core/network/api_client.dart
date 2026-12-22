import 'dart:convert';

import 'package:http/http.dart' as http;

/// Thrown when the remote call fails or the API answers with an error status.
class ApiException implements Exception {
  final String message;

  const ApiException(this.message);

  @override
  String toString() => message;
}

/// Thin HTTP wrapper around the movies API.
///
/// Every endpoint answers with the same envelope:
/// `{ status, status_message, data }`, so the client validates the envelope
/// once and hands back the inner `data` map.
class ApiClient {
  static const String baseUrl = 'https://movies-api.accel.li/api/v2';

  final http.Client _httpClient;

  ApiClient({http.Client? httpClient})
      : _httpClient = httpClient ?? http.Client();

  Future<Map<String, dynamic>> get(
    String path, {
    Map<String, String>? query,
  }) async {
    final uri = Uri.parse('$baseUrl/$path').replace(
      queryParameters: query == null || query.isEmpty ? null : query,
    );

    final http.Response response;

    try {
      response = await _httpClient.get(uri);
    } catch (_) {
      throw const ApiException(
        'No internet connection. Please check your network and try again.',
      );
    }

    if (response.statusCode != 200) {
      throw ApiException(
        'Server error (${response.statusCode}). Please try again.',
      );
    }

    final dynamic decoded;

    try {
      decoded = jsonDecode(response.body);
    } catch (_) {
      throw const ApiException('Unexpected response from the server.');
    }

    if (decoded is! Map<String, dynamic>) {
      throw const ApiException('Unexpected response from the server.');
    }

    if (decoded['status'] != 'ok') {
      final message = decoded['status_message']?.toString() ?? '';

      throw ApiException(
        message.isEmpty ? 'Request failed. Please try again.' : message,
      );
    }

    final data = decoded['data'];

    if (data is! Map<String, dynamic>) {
      throw const ApiException('Unexpected response from the server.');
    }

    return data;
  }

  void dispose() {
    _httpClient.close();
  }
}
