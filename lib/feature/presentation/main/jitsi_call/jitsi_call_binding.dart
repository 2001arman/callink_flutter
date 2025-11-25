import 'package:get/get.dart';
import 'package:voice_to_talk/feature/presentation/main/jitsi_call/jitsi_call_logic.dart';

class JitsiCallBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => JitsiCallLogic());
  }
}
