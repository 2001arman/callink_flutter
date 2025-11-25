import 'package:dartz/dartz.dart';
import 'package:get/get.dart';
import 'package:matrix/matrix.dart';
import 'package:voice_to_talk/core/matrix_service.dart';
import 'package:voice_to_talk/feature/domain/auth/interface/auth_interface.dart';

class AuthRemoteDataSource implements AuthInterface {
  final MatrixService _globalVariable = Get.find<MatrixService>();
  final Client _clientMatrix = Get.find<MatrixService>().client;

  @override
  Future<Either<Exception, LoginResponse>> login({
    required String username,
    required String password,
  }) async {
    try {
      final loginResponse = await _clientMatrix.login(
        LoginType.mLoginPassword,
        identifier: AuthenticationUserIdentifier(user: username),
        password: password,
      );

      return Right(loginResponse);
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  @override
  Future<Either<Exception, RegisterResponse>> register({
    required String username,
    required String password,
  }) async {
    try {
      final response = await _clientMatrix.register(
        username: username,
        password: password,
        initialDeviceDisplayName: "$username Display",
        deviceId: "Arman Mobile",
      );

      return Right(response);
    } on MatrixException catch (e) {
      Get.log('error $e');
      return Left(Exception("Matrix error: ${e.errcode} - ${e.errorMessage}"));
    } catch (e) {
      return Left(Exception("Unexpected error: $e"));
    }
  }

  @override
  Future<void> logout() async {
    _clientMatrix.onSync.stream;
    await _clientMatrix.logout();
    await _globalVariable.init();
    return;
  }
}
