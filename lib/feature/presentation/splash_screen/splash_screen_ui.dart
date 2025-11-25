import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:voice_to_talk/feature/presentation/splash_screen/splash_screen_logic.dart';
import 'package:voice_to_talk/utility/constants/color_constant.dart';

class SplashScreenUi extends StatelessWidget {
  static const String namePath = '/splash_screen';
  SplashScreenUi({super.key});
  final logic = Get.find<SplashScreenLogic>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstant.backgroundColor,
      body: Center(child: Image.asset('assets/logo.png', width: 300)),
    );
  }
}
