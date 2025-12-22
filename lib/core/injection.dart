import 'package:clean_architecture_bloc/core/http_services.dart';
import 'package:clean_architecture_bloc/modules/auth/login/data/remote_data_sources/login_remote_data_source.dart';
import 'package:clean_architecture_bloc/modules/auth/login/data/repositories/login_repository_impl.dart';
import 'package:clean_architecture_bloc/modules/auth/login/domain/repositories/login_repository.dart';
import 'package:clean_architecture_bloc/modules/auth/login/domain/usecases/login_user.dart';
import 'package:clean_architecture_bloc/modules/auth/login/presentation/bloc/auth_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

final locator = GetIt.instance;

void init() {
  //usecase
  locator.registerLazySingleton(() => LoginUser(locator()));

  //bloc
  locator.registerFactory(() => AuthBloc(locator()));

  //repository
  locator.registerLazySingleton<LoginRepository>(
    () => LoginRepositoryImpl(locator()),
  );

  //data source
  locator.registerLazySingleton<LoginRemoteDataSource>(
    () => LoginRemoteDataSourceImpl(client: locator()),
  );

  //external
  locator.registerLazySingleton(() => http.Client());

  locator.registerLazySingleton(() => HttpServices().getDioInstance());
}
