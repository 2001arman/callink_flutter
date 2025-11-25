import 'package:flutter/material.dart';
import 'package:matrix/matrix.dart';

class ChatRoomState {
  int count = 0;
  late final Future<Timeline> timelineFuture;
  final GlobalKey<AnimatedListState> listKey = GlobalKey<AnimatedListState>();
  TextEditingController textChatController = TextEditingController();
}
