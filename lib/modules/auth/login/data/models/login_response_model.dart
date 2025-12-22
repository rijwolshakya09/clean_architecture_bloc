import 'package:clean_architecture_bloc/modules/auth/login/domain/entities/login_response_item.dart';
import 'package:equatable/equatable.dart';

class LoginResponseModel extends Equatable {
  final bool success;
  final String message;
  final String refresh_token;
  final String token;
  final String access_token;

  const LoginResponseModel({
    required this.success,
    required this.message,
    required this.refresh_token,
    required this.token,
    required this.access_token,
  });

  LoginResponseModel.fromJson(Map<String, dynamic> json)
    : success = json['success'],
      message = json['message'],
      refresh_token = json['refresh_token'],
      token = json['token'],
      access_token = json['access_token'];

  LoginResponseItem toEntity() => LoginResponseItem(
    success: success,
    message: message,
    refresh_token: refresh_token,
    token: token,
    access_token: access_token,
  );

  @override
  List<Object?> get props => [
    success,
    message,
    refresh_token,
    token,
    access_token,
  ];
}
