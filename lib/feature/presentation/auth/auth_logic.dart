import 'package:flutter/cupertino.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:voice_to_talk/feature/application/auth_app_service.dart';
import 'package:voice_to_talk/feature/presentation/main/main_ui.dart';

class AuthLogic extends GetxController {
  final AuthAppService _appService = Get.find<AuthAppService>();
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  void login() async {
    EasyLoading.show();
    final data = await _appService.login(
      username: usernameController.text.trim(),
      password: passwordController.text.trim(),
    );
    EasyLoading.dismiss();
    data.fold((l) => EasyLoading.showError(l.toString()), (r) {
      EasyLoading.showSuccess(r);
      Get.offAndToNamed(MainUi.namePath);
    });
  }
}
