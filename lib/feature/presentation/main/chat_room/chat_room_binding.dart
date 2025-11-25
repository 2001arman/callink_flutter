import 'package:get/get.dart';
import 'package:voice_to_talk/feature/presentation/main/chat_room/chat_room_logic.dart';

class ChatRoomBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ChatRoomLogic());
  }
}
