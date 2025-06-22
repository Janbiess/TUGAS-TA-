import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ErrorParserInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final data = err.response?.data;
    if (data is Map<String, dynamic>) {
      final message = data['message'];
      if (message is String) {
        super.onError(err.copyWith(message: message), handler);
        return;
      }
    }
    super.onError(err, handler);
  }
}

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final auth = await getAuthFromStorage();
    final token = auth?['token'];
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    super.onRequest(options, handler);
  }
}

Dio apiClient =
    Dio(
        BaseOptions(
          baseUrl: "http://103.175.220.78:18330",
          contentType: "application/json",
        ),
      )
      ..interceptors.add(ErrorParserInterceptor())
      ..interceptors.add(AuthInterceptor());

Future<Map<String, dynamic>?> getAuthFromStorage() async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  String? authString = prefs.getString("auth");
  Map<String, dynamic>? auth =
      authString != null ? jsonDecode(authString) : null;
  if (auth != null) {
    return auth;
  }
  return null;
}

Future<void> setAuthToStorage(Map<String, dynamic> auth) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  String authString = jsonEncode(auth);
  await prefs.setString("auth", authString);
}

Future<void> removeAuthToStorage() async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.remove("auth");
}
