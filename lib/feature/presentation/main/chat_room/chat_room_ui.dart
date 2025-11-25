import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matrix/matrix.dart';
import 'package:voice_to_talk/feature/presentation/main/chat_room/chat_room_logic.dart';
import 'package:voice_to_talk/utility/constants/color_constant.dart';
import 'package:voice_to_talk/utility/utils/date_formatter.dart';
import 'package:voice_to_talk/utility/widgets/custom_text_form_field.dart';

class ChatRoomUi extends StatelessWidget {
  static const String namePath = '/chat_room_ui';
  ChatRoomUi({super.key});
  final logic = Get.find<ChatRoomLogic>();
  final state = Get.find<ChatRoomLogic>().state;

  @override
  Widget build(BuildContext context) {
    Widget avatarWidget() {
      return Container(
        width: 20,
        height: 20,
        padding: const EdgeInsets.all(4),
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
        ),
        child: ClipOval(child: Image.asset('assets/user.png')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          logic.room.getLocalizedDisplayname(),
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        foregroundColor: Colors.white,
        backgroundColor: ColorConstant.backgroundColor,
        actions: [
          IconButton(
            onPressed: () => logic.startGroupCall(),
            icon: Icon(Icons.groups),
          ),
          IconButton(
            onPressed: () => logic.setupCall(isVideoCall: true),
            icon: Icon(Icons.video_call_outlined),
          ),
          IconButton(
            onPressed: () => logic.setupCall(isVideoCall: false),
            icon: Icon(Icons.call),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: FutureBuilder<Timeline>(
                future: state.timelineFuture,
                builder: (context, snapshot) {
                  final timeline = snapshot.data;
                  if (timeline == null) {
                    return const Center(
                      child: CircularProgressIndicator.adaptive(),
                    );
                  }
                  state.count = timeline.events.length;
                  return Column(
                    children: [
                      Center(
                        child: TextButton(
                          onPressed: timeline.requestHistory,
                          child: Text(
                            'Load more...',
                            style: TextStyle(color: ColorConstant.blueColor),
                          ),
                        ),
                      ),
                      Expanded(
                        child: AnimatedList(
                          key: state.listKey,
                          reverse: true,
                          initialItemCount: timeline.events.length,
                          itemBuilder: (context, i, animation) {
                            final event = timeline.events[i];
                            final sender = event.senderFromMemoryOrFallback;

                            // Skip relationship events
                            if (event.relationshipEventId != null) {
                              return const SizedBox();
                            }

                            return ScaleTransition(
                              scale: animation,
                              child: Opacity(
                                opacity: event.status.isSent ? 1 : 0.5,
                                child: ListTile(
                                  leading: avatarWidget(),
                                  title: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          sender.calcDisplayname(),
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        DateFormatter.format(
                                          event.originServerTs,
                                        ),
                                        style: TextStyle(
                                          color:
                                              ColorConstant.secondaryWhiteColor,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                  subtitle: Text(
                                    event.getDisplayEvent(timeline).body,
                                    style: TextStyle(
                                      color: ColorConstant.secondaryWhiteColor,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 10,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: CustomTextFormField(
                      controller: state.textChatController,
                      backgroundColor: ColorConstant.greyContainerColor,
                      hintText: "Type a message...",
                    ),
                  ),
                  GestureDetector(
                    onTap: logic.send,
                    child: Container(
                      margin: EdgeInsets.only(left: 10),
                      width: 40,
                      height: 40,
                      padding: EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: ColorConstant.blueColor,
                      ),
                      child: Icon(
                        Icons.send_outlined,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
