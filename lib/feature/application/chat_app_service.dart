import 'package:matrix/matrix.dart';
import 'package:voice_to_talk/feature/domain/chat/interface/chat_interface.dart';
import 'package:voice_to_talk/feature/infrastructure/chat/chat_remote_data_source.dart';

class ChatAppService {
  final ChatInterface _chatData = ChatRemoteDataSource();

  Stream<SyncUpdate> streamUpdateEvent() => _chatData.streamUpdateEvent();
  List<Room> getRooms() => _chatData.getRooms();
}
