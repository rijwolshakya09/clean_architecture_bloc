import 'package:clean_architecture_bloc/core/api_services.dart';
import 'package:clean_architecture_bloc/core/failure.dart';
import 'package:clean_architecture_bloc/modules/auth/login/data/models/login_response_model.dart';
import 'package:dio/dio.dart';
import 'dart:convert';

abstract class LoginRemoteDataSource {
  Future<LoginResponseModel> loginUser(String username, String password);
}

class LoginRemoteDataSourceImpl implements LoginRemoteDataSource {
  final Dio client;

  LoginRemoteDataSourceImpl({required this.client});

  @override
  Future<LoginResponseModel> loginUser(String username, String password) async {
    final Response response = await client.post(
      loginUrl,
      data: json.encode({'username': username, 'password': password}),
    );

    if (response.statusCode == 200) {
      return LoginResponseModel.fromJson(response.data);
    } else {
      throw ServerFailure('Failed to log in');
    }
  }
}

// Exception Handling Needs To Be Done Here As Well
