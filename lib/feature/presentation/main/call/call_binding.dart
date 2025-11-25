import 'package:get/get.dart';
import 'package:voice_to_talk/core/matrix_service.dart';
import 'package:voice_to_talk/feature/presentation/main/call/call_logic.dart';

class CallBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CallLogic());
    Get.lazyPut(() => MatrixService());
  }
}
