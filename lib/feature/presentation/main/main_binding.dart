import 'package:get/get.dart';
import 'package:voice_to_talk/core/matrix_service.dart';
import 'package:voice_to_talk/feature/application/auth_app_service.dart';
import 'package:voice_to_talk/feature/application/chat_app_service.dart';
import 'package:voice_to_talk/feature/presentation/main/main_logic.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MainLogic());
    Get.lazyPut(() => AuthAppService());
    Get.lazyPut(() => ChatAppService());
    Get.lazyPut(() => MatrixService());
  }
}
