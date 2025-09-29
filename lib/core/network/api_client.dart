import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiClient {
  ApiClient._internal();
  static final ApiClient instance = ApiClient._internal();

  // Pon aquí tu host real
  String baseUrl = 'http://localhost:8080';

  Future<http.Response> get(String path) =>
      http.get(Uri.parse('$baseUrl$path'), headers: _headers());

  Future<http.Response> post(String path, Map<String, dynamic> body) =>
      http.post(Uri.parse('$baseUrl$path'),
          headers: _headers(), body: jsonEncode(body));

  Future<http.Response> put(String path, Map<String, dynamic> body) =>
      http.put(Uri.parse('$baseUrl$path'),
          headers: _headers(), body: jsonEncode(body));

  Future<http.Response> patch(String path, Map<String, dynamic> body) =>
      http.patch(Uri.parse('$baseUrl$path'),
          headers: _headers(), body: jsonEncode(body));

  Future<http.Response> delete(String path) =>
      http.delete(Uri.parse('$baseUrl$path'), headers: _headers());

  Map<String, String> _headers() => const {
        'Content-Type': 'application/json; charset=utf-8',
        'Accept': 'application/json',
      };
}
