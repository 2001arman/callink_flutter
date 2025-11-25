import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matrix/matrix.dart';
import 'package:voice_to_talk/feature/presentation/main/main_logic.dart';
import 'package:voice_to_talk/utility/constants/color_constant.dart';
import 'package:voice_to_talk/utility/utils/date_formatter.dart';

class MainUi extends StatelessWidget {
  static const String namePath = '/main_page';
  MainUi({super.key});
  final logic = Get.find<MainLogic>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstant.backgroundColor,
      appBar: AppBar(
        title: Text(
          'Chats',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: ColorConstant.backgroundColor,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4.0),
          child: Container(color: Color(0xFF151F2C), height: 3),
        ),
        actions: [
          IconButton(
            onPressed: logic.logout,
            icon: Icon(Icons.logout),
            color: ColorConstant.secondaryWhiteColor,
          ),
        ],
      ),
      body: StreamBuilder(
        stream: logic.streamUpdateEvent(),
        builder: (context, _) => ListView.builder(
          itemCount: logic.getRooms().length,
          padding: EdgeInsets.symmetric(vertical: 12),
          itemBuilder: (context, i) {
            Room room = logic.getRooms()[i];
            return ListTile(
              leading: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white, // optional background
                ),
                child: room.avatar == null
                    ? Image.asset('assets/user.png')
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(50),
                        child: Image.network(
                          room.avatar!
                              // ignore: deprecated_member_use
                              .getThumbnail(
                                logic.clientMatrix,
                                width: 56,
                                height: 56,
                              )
                              .toString(),
                        ),
                      ),
              ),
              title: Row(
                children: [
                  Expanded(
                    child: Text(
                      room.getLocalizedDisplayname(),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (room.lastEvent?.originServerTs != null)
                    Text(
                      DateFormatter.format(room.lastEvent!.originServerTs),
                      style: TextStyle(
                        color: ColorConstant.blueTextColor,
                        fontSize: 13,
                      ),
                    ),
                ],
              ),
              subtitle: Row(
                children: [
                  Expanded(
                    child: Text(
                      room.membership == Membership.invite
                          ? "📩 Permintaan pesan baru"
                          : room.lastEvent?.body ?? 'No messages',
                      style: TextStyle(
                        color: ColorConstant.secondaryWhiteColor,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (room.notificationCount > 0)
                    Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: ColorConstant.blueColor,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        room.notificationCount.toString(),
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 10,
                        ),
                      ),
                    ),
                ],
              ),
              onTap: () => logic.joinRoom(room),
            );
          },
        ),
      ),
    );
  }
}
