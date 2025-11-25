import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';

class JitsiCallLogic extends GetxController {
  InAppWebViewController? controller;
  late String url;

  @override
  void onInit() {
    url = Get.arguments;
    super.onInit();
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  void onWebViewCreated(InAppWebViewController ctrl) => controller = ctrl;

  void onLoadStart(controller, url) {
    Get.log("cek url dong ${url?.path}");
    if (url?.path == "/projects/jitsi-meet/" || url?.path == "/") {
      Get.back();
    }
  }

  Future<PermissionResponse> onPermissionRequest(ctrl, request) async {
    return PermissionResponse(
      resources: request.resources,
      action: PermissionResponseAction.GRANT,
    );
  }
}
