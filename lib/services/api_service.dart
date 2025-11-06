import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {

  ApiService({String? baseUrl, http.Client? httpClient})
      : baseUrl = baseUrl ?? _defaultBaseUrl,
        _client = httpClient ?? http.Client();

  // 에뮬레이터면 10.0.2.2, 실기기면 서버 PC의 LAN IP로 교체
  static const String _defaultBaseUrl = 'http://10.0.2.2:3001';

  final String baseUrl;
  final http.Client _client;

  Uri _uri(String path) => Uri.parse('$baseUrl$path');

  Future<Map<String, dynamic>> _postJson(
      String path,
      Map<String, dynamic> payload,
      ) async {
    final response = await _client.post(
      _uri(path),
      headers: const {'Content-Type': 'application/json'},
      body: jsonEncode(payload),
    );

    return _wrapResponse(response);
  }

  Map<String, dynamic> _wrapResponse(http.Response response) {
    final dynamic decoded = response.body.isEmpty ? null : jsonDecode(response.body);
    final Map<String, dynamic> data = decoded is Map<String, dynamic>
        ? decoded
        : decoded == null
        ? <String, dynamic>{}
        : {'data': decoded};

    return {
      'ok': response.statusCode >= 200 && response.statusCode < 300,
      ...data,
    };
  }

  Future<Map<String, dynamic>> signUp({
    required String email,
    required String name,
    required String password,

        }) {
  return _postJson(
  '/api/signup',
  {
  'email': email.trim(),
  'name': name.trim(),
  'password': password,
  },
  );

  }

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,

        }) {
  return _postJson(
  '/api/login',
  {
  'email': email.trim(),
  'password': password,
  },
  );
  }

  Future<Map<String, dynamic>> loginWithCredentials({
    required String email,
    required String password,
  }) {
    return login(email: email, password: password);
  }

  Future<Map<String, dynamic>> findId({
    required String name,
    required String phone,
  }) {
    return _postJson(
      '/api/find-id',
      {
        'name': name.trim(),
        'phone': phone.trim(),
      },
    );

  }

  Future<Map<String, dynamic>> resetPassword({
    required String email,
  }) {
    return _postJson(
      '/api/reset-password',
      {
        'email': email.trim(),
      },
    );
  }

  void dispose() {
    _client.close();
  }
}