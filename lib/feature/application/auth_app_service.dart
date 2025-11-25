import 'package:dartz/dartz.dart';
import 'package:voice_to_talk/feature/domain/auth/interface/auth_interface.dart';
import 'package:voice_to_talk/feature/infrastructure/auth/auth_remote_data_source.dart';

class AuthAppService {
  final AuthInterface _authData = AuthRemoteDataSource();

  Future<Either<Exception, String>> login({
    required String username,
    required String password,
  }) async {
    final data = await _authData.login(username: username, password: password);
    return data.fold((l) => Left(l), (r) => Right("Success"));
  }

  Future<Either<Exception, String>> register({
    required String username,
    required String password,
  }) async {
    final data = await _authData.register(
      username: username,
      password: password,
    );
    return data.fold((l) => Left(l), (r) async {
      return Right("Success");
    });
  }

  Future<void> logout() {
    return _authData.logout();
  }
}
