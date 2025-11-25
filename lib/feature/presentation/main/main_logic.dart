import 'package:get/get.dart';
import 'package:matrix/matrix.dart';
import 'package:voice_to_talk/core/matrix_service.dart';
import 'package:voice_to_talk/feature/application/auth_app_service.dart';
import 'package:voice_to_talk/feature/application/chat_app_service.dart';
import 'package:voice_to_talk/feature/presentation/auth/auth_ui.dart';
import 'package:voice_to_talk/feature/presentation/main/chat_room/chat_room_ui.dart';

class MainLogic extends GetxController {
  final AuthAppService _appService = Get.find<AuthAppService>();
  final ChatAppService _chatService = Get.find<ChatAppService>();
  final Client clientMatrix = Get.find<MatrixService>().client;

  void logout() async {
    await _appService.logout();
    Get.offAllNamed(AuthUi.namePath);
  }

  Stream<SyncUpdate> streamUpdateEvent() => _chatService.streamUpdateEvent();
  List<Room> getRooms() => _chatService.getRooms();

  void joinRoom(Room room) async {
    if (room.membership != Membership.join) {
      await room.join();
    }
    Get.toNamed(ChatRoomUi.namePath, arguments: room);
  }
}
