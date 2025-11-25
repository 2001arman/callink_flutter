import 'package:get/instance_manager.dart';
import 'package:voice_to_talk/feature/application/auth_app_service.dart';
import 'package:voice_to_talk/feature/presentation/auth/auth_logic.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AuthLogic());
    Get.lazyPut(() => AuthAppService());
  }
}
