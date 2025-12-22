import 'package:clean_architecture_bloc/core/failure.dart';
import 'package:clean_architecture_bloc/modules/auth/login/domain/entities/login_response_item.dart';
import 'package:clean_architecture_bloc/modules/auth/login/domain/repositories/login_repository.dart';
import 'package:dartz/dartz.dart';

class LoginUser {
  final LoginRepository _loginRepository;
  LoginUser(this._loginRepository);

  Future<Either<Failure, LoginResponseItem>> execute(LoginParams params) async {
    return await _loginRepository.login_user(params.username, params.password);
  }
}

// Need To Make Model Instead Of Defining String Username, Password Like Above

class LoginParams {
  final String username;
  final String password;

  LoginParams({required this.username, required this.password});
}
