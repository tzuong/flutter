import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String baseUrl =  'http://localhost:5001/api';
  // Nếu dùng thiết bị thật (cùng mạng Wi-Fi): 'http://<IP máy tính>:5000/api'

  static String? _token;

  // Lấy token từ SharedPreferences (gọi khi khởi động app)
  static Future<void> initToken() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('auth_token');
  }

  // Lưu token sau khi đăng nhập
  static Future<void> setToken(String token) async {
    _token = token;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
  }

  // Xoá token khi đăng xuất
  static Future<void> clearToken() async {
    _token = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
  }

  static Map<String, String> _headers() {
    return {
      'Content-Type': 'application/json',
      if (_token != null) 'x-auth-token': _token!,
    };
  }

  static dynamic _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (response.body.isEmpty) return null;
      return jsonDecode(response.body);
    } else if (response.statusCode == 401) {
      throw Exception('Unauthorized: Please login again');
    } else {
      try {
        final error = jsonDecode(response.body);
        throw Exception(error['msg'] ?? 'Server error: ${response.statusCode}');
      } catch (e) {
        throw Exception('Server error: ${response.statusCode}');
      }
    }
  }

  // GET request
  static Future<dynamic> get(String endpoint) async {
    final uri = Uri.parse('$baseUrl$endpoint');
    print('GET Request: $uri'); // Debug
    final response = await http.get(uri, headers: _headers());
    print('Response status: ${response.statusCode}');
    print('Response body: ${response.body}');
    return _handleResponse(response);
  }

  // POST request
  static Future<dynamic> post(String endpoint, dynamic data) async {
    final uri = Uri.parse('$baseUrl$endpoint');
    print('POST Request: $uri'); // Debug
    print('POST Data: $data');
    final response = await http.post(
      uri,
      headers: _headers(),
      body: jsonEncode(data),
    );
    print('Response status: ${response.statusCode}');
    print('Response body: ${response.body}');
    return _handleResponse(response);
  }

  // PUT request
  static Future<dynamic> put(String endpoint, dynamic data) async {
    final uri = Uri.parse('$baseUrl$endpoint');
    final response = await http.put(
      uri,
      headers: _headers(),
      body: jsonEncode(data),
    );
    return _handleResponse(response);
  }

  // DELETE request
  static Future<dynamic> delete(String endpoint) async {
    final uri = Uri.parse('$baseUrl$endpoint');
    final response = await http.delete(uri, headers: _headers());
    return _handleResponse(response);
  }

  // Upload file
  static Future<dynamic> uploadFile(String endpoint, String filePath, String fieldName) async {
    final uri = Uri.parse('$baseUrl$endpoint');
    final request = http.MultipartRequest('POST', uri)
      ..headers.addAll({'x-auth-token': _token ?? ''})
      ..files.add(await http.MultipartFile.fromPath(fieldName, filePath));
    
    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);
    return _handleResponse(response);
  }

  // Upload nhiều file
  static Future<dynamic> uploadMultipleFiles(String endpoint, List<String> filePaths, String fieldName) async {
    final uri = Uri.parse('$baseUrl$endpoint');
    final request = http.MultipartRequest('POST', uri)
      ..headers.addAll({'x-auth-token': _token ?? ''});
    
    for (final path in filePaths) {
      request.files.add(await http.MultipartFile.fromPath(fieldName, path));
    }
    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);
    return _handleResponse(response);
  }
}