import 'package:matrix/matrix.dart';
abstract class ChatInterface {
  Stream<SyncUpdate> streamUpdateEvent();

  List<Room> getRooms();
}
