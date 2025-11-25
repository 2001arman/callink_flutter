import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:voice_to_talk/core/app_route.dart';
import 'package:voice_to_talk/core/matrix_service.dart';
import 'package:voice_to_talk/utility/constants/color_constant.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Get.putAsync(() => MatrixService().init(), permanent: true);
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      navigatorKey: Get.key,
      getPages: AppRoute.routes,
      initialRoute: AppRoute.initialRoute,
      builder: (context, child) {
        child = EasyLoading.init()(context, child);
        return MediaQuery(data: MediaQuery.of(context), child: child);
      },
      theme: ThemeData(
        scaffoldBackgroundColor: ColorConstant.backgroundColor,
        useMaterial3: true,
      ),
    );
  }
}
