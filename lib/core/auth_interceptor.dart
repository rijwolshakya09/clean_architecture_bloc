import 'dart:io';

import 'package:dio/dio.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

import 'shared_preferences.dart';

class AuthInterceptor extends Interceptor {
  final Dio dio;

  AuthInterceptor(this.dio);

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    String? authToken =  await getStringData("access_token");
    if (authToken != null) {
      options.headers['Authorization'] = 'Bearer $authToken';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      bool success = await _refreshToken();
      if (success) {
        var retryRequest = await _retry(err.requestOptions);
        handler.resolve(retryRequest);
      } else {
        // logout(null, null);
        handler.reject(err);
      }
    } else {
      handler.next(err);
    }
  }

  Future<bool> _refreshToken() async {
    String? refreshToken = await getStringData("refresh_token");
    if (refreshToken == null) return false;
    bool isExpired = JwtDecoder.isExpired(refreshToken);
    if (isExpired) return false;
    try {
      Response response = await dio.get(
        '/refresh/user/token',
        options: Options(
          headers: {HttpHeaders.authorizationHeader: "Bearer $refreshToken"},
        ),
      );
      if (response.statusCode == 200) {
        String newAccessToken = response.data['access_token'];
        await setStringData("refresh_token", refreshToken);
        await setStringData("access_token", newAccessToken);
        return true;
      }
    } catch (e) {
      return false;
    }
    return false;
  }

  Future<Response> _retry(RequestOptions requestOptions) async {
    String? newAccessToken = await getStringData("access_token");
    requestOptions.headers['Authorization'] = 'Bearer $newAccessToken';
    return dio.fetch(requestOptions);
  }
}
