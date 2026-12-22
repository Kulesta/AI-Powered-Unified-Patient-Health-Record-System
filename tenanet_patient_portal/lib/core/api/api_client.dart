import 'dart:convert';
import 'dart:math';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

abstract interface class TokenStore {
  Future<String?> read();
  Future<void> write(String token);
  Future<void> clear();
}

class SecureTokenStore implements TokenStore {
  SecureTokenStore([FlutterSecureStorage? storage])
      : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;
  static const _tokenKey = 'patient_access_token';

  @override
  Future<String?> read() => _storage.read(key: _tokenKey);

  @override
  Future<void> write(String token) =>
      _storage.write(key: _tokenKey, value: token);

  @override
  Future<void> clear() => _storage.delete(key: _tokenKey);
}

class MemoryTokenStore implements TokenStore {
  MemoryTokenStore([this.token]);

  String? token;

  @override
  Future<String?> read() async => token;

  @override
  Future<void> write(String value) async => token = value;

  @override
  Future<void> clear() async => token = null;
}

class ApiException implements Exception {
  const ApiException(this.message, {this.statusCode, this.code, this.details});

  final String message;
  final int? statusCode;
  final String? code;
  final Object? details;

  @override
  String toString() => message;
}

class ApiClient {
  ApiClient({
    http.Client? httpClient,
    TokenStore? tokenStore,
    String? baseUrl,
    String Function()? languageProvider,
  })  : _httpClient = httpClient ?? http.Client(),
        _tokenStore = tokenStore ?? SecureTokenStore(),
        baseUrl = (baseUrl ??
                const String.fromEnvironment(
                  'API_BASE_URL',
                  defaultValue: 'http://localhost:8000/api/v1',
                ))
            .replaceFirst(RegExp(r'/+$'), ''),
        _languageProvider = languageProvider ?? _defaultLanguage;

  final http.Client _httpClient;
  final TokenStore _tokenStore;
  final String baseUrl;
  final String Function() _languageProvider;

  static String _defaultLanguage() => 'en';

  Future<bool> get hasToken async => (await _tokenStore.read()) != null;

  Future<void> saveAccessToken(String token) => _tokenStore.write(token);

  Future<void> clearAccessToken() => _tokenStore.clear();

  Future<dynamic> get(
    String path, {
    bool authenticated = true,
    String? activeFacilityId,
  }) =>
      request(
        'GET',
        path,
        authenticated: authenticated,
        activeFacilityId: activeFacilityId,
      );

  Future<dynamic> post(
    String path, {
    Map<String, Object?>? body,
    bool authenticated = true,
    String? activeFacilityId,
  }) =>
      request(
        'POST',
        path,
        body: body,
        authenticated: authenticated,
        activeFacilityId: activeFacilityId,
      );

  Future<dynamic> request(
    String method,
    String path, {
    Map<String, Object?>? body,
    bool authenticated = true,
    String? activeFacilityId,
  }) async {
    final uri = Uri.parse('$baseUrl/${path.replaceFirst(RegExp(r'^/+'), '')}');
    final headers = <String, String>{
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      'X-Request-ID': _requestId(),
      'Accept-Language': _languageProvider(),
    };
    if (authenticated) {
      final token = await _tokenStore.read();
      if (token == null || token.isEmpty) {
        throw const ApiException('Sign in is required to load patient data.');
      }
      headers['Authorization'] = 'Bearer $token';
    }
    if (activeFacilityId != null && activeFacilityId.isNotEmpty) {
      headers['X-Active-Facility-ID'] = activeFacilityId;
    }

    late final http.Response response;
    try {
      response = await _httpClient
          .send(
            http.Request(method, uri)
              ..headers.addAll(headers)
              ..body = body == null ? '' : jsonEncode(body),
          )
          .then(http.Response.fromStream);
    } on ApiException {
      rethrow;
    } catch (error) {
      throw ApiException('Could not reach the health service: $error');
    }

    if (response.statusCode == 204) return null;

    dynamic decoded;
    try {
      decoded = jsonDecode(response.body);
    } on FormatException {
      throw ApiException(
        response.statusCode >= 200 && response.statusCode < 300
            ? 'The health service returned an unreadable response.'
            : 'The health service request failed (${response.statusCode}).',
        statusCode: response.statusCode,
      );
    }

    if (response.statusCode < 200 || response.statusCode >= 300) {
      final error = decoded is Map<String, dynamic> ? decoded['error'] : null;
      final details = error is Map<String, dynamic> ? error : null;
      throw ApiException(
        details?['message']?.toString() ??
            'The health service request failed (${response.statusCode}).',
        statusCode: response.statusCode,
        code: details?['code']?.toString(),
        details: details?['details'],
      );
    }

    if (decoded is! Map<String, dynamic> || !decoded.containsKey('data')) {
      throw const ApiException(
        'The health service returned an unexpected response envelope.',
      );
    }
    return decoded['data'];
  }

  String _requestId() {
    final random = Random.secure();
    final bytes = List<int>.generate(16, (_) => random.nextInt(256));
    bytes[6] = (bytes[6] & 0x0f) | 0x40;
    bytes[8] = (bytes[8] & 0x3f) | 0x80;
    final hex = bytes.map((byte) => byte.toRadixString(16).padLeft(2, '0'));
    final value = hex.join();
    return '${value.substring(0, 8)}-${value.substring(8, 12)}-'
        '${value.substring(12, 16)}-${value.substring(16, 20)}-'
        '${value.substring(20)}';
  }

  void close() => _httpClient.close();
}
