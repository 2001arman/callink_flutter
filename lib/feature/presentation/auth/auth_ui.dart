import 'package:flutter/material.dart';
import 'package:get/instance_manager.dart';
import 'package:voice_to_talk/feature/presentation/auth/auth_logic.dart';
import 'package:voice_to_talk/utility/constants/color_constant.dart';
import 'package:voice_to_talk/utility/widgets/custom_text_form_field.dart';
import 'package:voice_to_talk/utility/widgets/my_button.dart';

class AuthUi extends StatelessWidget {
  static const String namePath = '/auth_page';
  AuthUi({super.key});
  final logic = Get.find<AuthLogic>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstant.backgroundColor,
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 20),
          Image.asset('assets/logo.png', width: 150),
          Text(
            'Login to Arman',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          CustomTextFormField(
            controller: logic.usernameController,
            title: "Username",
            elevation: 1,
            backgroundColor: ColorConstant.greyContainerColor,
          ),
          CustomTextFormField(
            controller: logic.passwordController,
            title: "Password",
            elevation: 1,
            isPassword: true,
            backgroundColor: ColorConstant.greyContainerColor,
          ),
          const SizedBox(height: 30),
          MyButton(
            text: 'Sign In',
            ontTap: logic.login,
            textColor: Colors.white,
          ),
        ],
      ),
    );
  }
}
