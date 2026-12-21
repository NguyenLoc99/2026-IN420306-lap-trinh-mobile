import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

const String _factUrl = 'https://catfact.ninja/fact';
const Duration _timeout = Duration(seconds: 15);

/// Lỗi đã có sẵn thông báo để hiển thị cho người dùng.
class ApiException implements Exception {
  const ApiException(this.message);

  final String message;

  @override
  String toString() => message;
}

Future<String?> getRandomFact() async {
  final response = await _send(() => http.get(Uri.parse(_factUrl)));
  return _decode(response)['fact'] as String?;
}

/// Đăng ký tài khoản trên ReqRes, thành công trả về token.
Future<String> registerAPI(String email, String password) {
  final url = Uri.parse('https://reqres.in/api/register');
  return _post(url, email, password);
}

/// Đăng nhập trên ReqRes, thành công trả về token.
Future<String> loginAPI(String email, String password) {
  final url = Uri.parse('https://reqres.in/api/login');
  return _post(url, email, password);
}

Future<String> _post(Uri url, String email, String password) async {
  final response = await _send(
    () => http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    ),
  );
  // ReqRes trả 200 kèm token khi thành công, 400 kèm trường "error" khi sai.
  if (response.statusCode == 400) {
    final error = _tryDecode(response)?['error'];
    throw ApiException(error?.toString() ?? 'Yêu cầu không hợp lệ');
  }
  final token = _decode(response)['token'];
  if (token is! String) {
    throw const ApiException('Máy chủ không trả về token');
  }
  return token;
}

/// Gửi yêu cầu và đổi các lỗi kết nối thành thông báo dễ hiểu.
Future<http.Response> _send(Future<http.Response> Function() request) async {
  try {
    return await request().timeout(_timeout);
  } on TimeoutException {
    throw const ApiException('Máy chủ phản hồi quá lâu, vui lòng thử lại');
  } on http.ClientException {
    throw const ApiException('Không kết nối được máy chủ, hãy kiểm tra mạng');
  }
}

Map<String, dynamic> _decode(http.Response response) {
  if (response.statusCode != 200 && response.statusCode != 201) {
    throw ApiException('Máy chủ trả về lỗi ${response.statusCode}');
  }
  return _tryDecode(response) ??
      (throw const ApiException('Dữ liệu máy chủ trả về không hợp lệ'));
}

Map<String, dynamic>? _tryDecode(http.Response response) {
  try {
    final data = jsonDecode(utf8.decode(response.bodyBytes));
    if (data is Map<String, dynamic>) return data;
  } on FormatException {
    // Trả null ở dòng dưới.
  }
  return null;
}
