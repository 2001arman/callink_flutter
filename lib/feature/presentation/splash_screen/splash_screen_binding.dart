import 'package:get/get.dart';
import 'package:voice_to_talk/feature/application/auth_app_service.dart';
import 'package:voice_to_talk/feature/presentation/splash_screen/splash_screen_logic.dart';

class SplashScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SplashScreenLogic());
    Get.lazyPut(() => AuthAppService());
  }
}
