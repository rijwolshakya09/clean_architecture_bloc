import 'package:clean_architecture_bloc/modules/auth/login/domain/entities/login_response_item.dart';
import 'package:dartz/dartz.dart';

import '../../../../../core/failure.dart';

abstract class LoginRepository {
  Future<Either<Failure, LoginResponseItem>> login_user(
    String username,
    String password,
  );
}
