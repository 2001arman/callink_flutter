import 'package:get/get.dart';
import 'package:matrix/matrix.dart';
import 'package:voice_to_talk/core/matrix_service.dart';
import 'package:voice_to_talk/feature/presentation/auth/auth_ui.dart';
import 'package:voice_to_talk/feature/presentation/main/main_ui.dart';

class SplashScreenLogic extends GetxController {
  final Client clientMatrix = Get.find<MatrixService>().client;

  @override
  void onReady() {
    checkToken();
    super.onReady();
  }

  void checkToken() async {
    if (clientMatrix.isLogged()) {
      Get.offAndToNamed(MainUi.namePath);
    } else {
      Get.offAndToNamed(AuthUi.namePath);
    }
  }
}
