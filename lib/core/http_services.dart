import 'package:dio/dio.dart';

import 'auth_interceptor.dart';

class HttpServices {
  static final HttpServices _instance = HttpServices._internal();
  factory HttpServices() => _instance;
  HttpServices._internal();

  static Dio? _dio;

  Dio getDioInstance() {
    if (_dio == null) {
      _dio = Dio(
        BaseOptions(
          baseUrl: "https://ispl.bizlevate.com/api/",
          connectTimeout: const Duration(milliseconds: 10000),
        ),
      );
      _dio!.interceptors.addAll([AuthInterceptor(_dio!)]);
      return _dio!;
    } else {
      return _dio!;
    }
  }

  // Call this after updating AppSettings
  static void updateBaseUrl() {
    _dio = Dio(BaseOptions(baseUrl: "https://ispl.bizlevate.com/api/"));
    _dio!.interceptors.addAll([AuthInterceptor(_dio!)]);
  }
}
