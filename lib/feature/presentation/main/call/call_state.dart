import 'package:get/get.dart';

class CallState {
  RxBool isMute = false.obs;
  RxBool isConnected = false.obs;
  bool isConnecting = false;
  RxBool isCalling = false.obs;
  RxString status = "".obs;
  RxString name = "".obs;

  RxBool isLocalCameraOn = false.obs;
  RxBool isRemoteCameraOn = false.obs;
}
