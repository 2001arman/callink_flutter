import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matrix/matrix.dart';
import 'package:voice_to_talk/core/matrix_service.dart';
import 'package:voice_to_talk/feature/presentation/main/chat_room/chat_room_state.dart';
import 'package:voice_to_talk/feature/presentation/main/jitsi_call/jitsi_call_ui.dart';

class ChatRoomLogic extends GetxController {
  late Room room;
  ChatRoomState state = ChatRoomState();
  final Client clientMatrix = Get.find<MatrixService>().client;
  final VoIP _voIP = Get.find<MatrixService>().voip;

  @override
  void onInit() {
    room = Get.arguments;
    initTimeline();
    super.onInit();
  }

  @override
  void dispose() {
    state.textChatController.dispose();
    super.dispose();
  }

  void initTimeline() {
    state.timelineFuture = room.getTimeline(
      onInsert: (i) {
        state.listKey.currentState?.insertItem(i);
        state.count++;
      },
      onRemove: (i) {
        state.count--;
        state.listKey.currentState?.removeItem(i, (_, __) => const ListTile());
      },
    );
  }

  void send() {
    room.sendTextEvent(state.textChatController.text.trim());
    state.textChatController.clear();
  }

  Future<void> setupCall({required bool isVideoCall}) async {
    await _voIP.inviteToCall(
      room,
      isVideoCall ? CallType.kVideo : CallType.kVoice,
      deviceId: clientMatrix.deviceID,
    );
  }

  Future<void> startGroupCall() async {
    try {
      String matrixRoomId = room.id
          .replaceAll(RegExp(r'[^A-Za-z0-9]'), '')
          .toLowerCase();

      final jitsiRoom = matrixRoomId;
      final jitsiUrl =
          "https://meet.engagemedia.org/$jitsiRoom#config.disableDeepLinking=true";

      String transactionId = clientMatrix.generateUniqueTransactionId();
      await clientMatrix.sendMessage(room.id, "m.room.message", transactionId, {
        "msgtype": "m.text",
        "body": "Group call started: $jitsiUrl",
        "jitsi_url": jitsiUrl,
      });

      Get.toNamed(JitsiCallUi.namePath, arguments: jitsiUrl);
    } catch (e) {
      Get.log('error bro $e');
    }
  }
}
