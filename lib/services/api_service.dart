import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  ApiService({String? baseUrl})
      : baseUrl = baseUrl ?? _defaultBaseUrl;

  // 에뮬레이터면 10.0.2.2, 실기기면 서버 PC의 LAN IP로 교체
  static const String _defaultBaseUrl = 'http://10.0.2.2:3001';

  final String baseUrl;

  Uri _uri(String path) => Uri.parse('$baseUrl$path');

  Future<Map<String, dynamic>> signUp({
    required String email,
    required String name,
    required String password,
  }) async {
    final res = await http.post(
      _uri('/api/signup'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email.trim(), 'name': name.trim(), 'password': password}),
    );
    final data = jsonDecode(res.body.isEmpty ? '{}' : res.body);
    return {'ok': res.statusCode >= 200 && res.statusCode < 300, ...data};
  }

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final res = await http.post(
      _uri('/api/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email.trim(), 'password': password}),
    );
    final data = jsonDecode(res.body.isEmpty ? '{}' : res.body);
    return {'ok': res.statusCode >= 200 && res.statusCode < 300, ...data};
  }
}
