import 'package:equatable/equatable.dart';

class LoginResponseItem extends Equatable {
  final bool success;
  final String message;
  final String refresh_token;
  final String token;
  final String access_token;

  const LoginResponseItem({
    required this.success,
    required this.message,
    required this.refresh_token,
    required this.token,
    required this.access_token,
  });

  @override
  List<Object?> get props => [
    success,
    message,
    refresh_token,
    token,
    access_token,
  ];
}
