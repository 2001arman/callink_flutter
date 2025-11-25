import 'package:dartz/dartz.dart';
import 'package:matrix/matrix.dart';

abstract class AuthInterface {
  Future<Either<Exception, LoginResponse>> login({
    required String username,
    required String password,
  });

  Future<Either<Exception, RegisterResponse>> register({
    required String username,
    required String password,
  });

  Future<void> logout();
}
