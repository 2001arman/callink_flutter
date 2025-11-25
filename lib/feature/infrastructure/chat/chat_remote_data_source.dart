import 'package:get/get.dart';
import 'package:matrix/matrix.dart';
import 'package:voice_to_talk/core/matrix_service.dart';
import 'package:voice_to_talk/feature/domain/chat/interface/chat_interface.dart';

class ChatRemoteDataSource implements ChatInterface {
  final Client _clientMatrix = Get.find<MatrixService>().client;
  @override
  Stream<SyncUpdate> streamUpdateEvent() => _clientMatrix.onSync.stream;

  @override
  List<Room> getRooms() => _clientMatrix.rooms;
}
