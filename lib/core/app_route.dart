import 'package:get/route_manager.dart';
import 'package:voice_to_talk/feature/presentation/auth/auth_binding.dart';
import 'package:voice_to_talk/feature/presentation/auth/auth_ui.dart';
import 'package:voice_to_talk/feature/presentation/main/call/call_binding.dart';
import 'package:voice_to_talk/feature/presentation/main/call/call_ui.dart';
import 'package:voice_to_talk/feature/presentation/main/chat_room/chat_room_binding.dart';
import 'package:voice_to_talk/feature/presentation/main/chat_room/chat_room_ui.dart';
import 'package:voice_to_talk/feature/presentation/main/jitsi_call/jitsi_call_binding.dart';
import 'package:voice_to_talk/feature/presentation/main/jitsi_call/jitsi_call_ui.dart';
import 'package:voice_to_talk/feature/presentation/main/main_binding.dart';
import 'package:voice_to_talk/feature/presentation/main/main_ui.dart';
import 'package:voice_to_talk/feature/presentation/splash_screen/splash_screen_binding.dart';
import 'package:voice_to_talk/feature/presentation/splash_screen/splash_screen_ui.dart';

class AppRoute {
  static const String initialRoute = SplashScreenUi.namePath;

  static final routes = [
    GetPage(
      name: SplashScreenUi.namePath,
      page: () => SplashScreenUi(),
      binding: SplashScreenBinding(),
    ),
    GetPage(
      name: AuthUi.namePath,
      page: () => AuthUi(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: MainUi.namePath,
      page: () => MainUi(),
      binding: MainBinding(),
    ),
    GetPage(
      name: ChatRoomUi.namePath,
      page: () => ChatRoomUi(),
      binding: ChatRoomBinding(),
    ),
    GetPage(
      name: CallUi.namePath,
      page: () => CallUi(),
      binding: CallBinding(),
    ),
    GetPage(
      name: JitsiCallUi.namePath,
      page: () => JitsiCallUi(),
      binding: JitsiCallBinding(),
    ),
  ];
}
