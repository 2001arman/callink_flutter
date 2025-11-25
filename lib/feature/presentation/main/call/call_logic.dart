import 'package:get/get.dart' hide navigator;
import 'package:matrix/matrix.dart' as matrix;
import 'package:flutter_webrtc/flutter_webrtc.dart';

import 'package:voice_to_talk/core/call_service.dart';
import 'package:voice_to_talk/core/matrix_service.dart';
import 'package:voice_to_talk/feature/presentation/main/call/call_state.dart';

class CallLogic extends GetxController {
  final CallService callService = Get.find<MatrixService>().callService;

  CallState state = CallState();

  // Renderers
  final RTCVideoRenderer localRenderer = RTCVideoRenderer();
  final RTCVideoRenderer remoteRenderer = RTCVideoRenderer();

  @override
  void onReady() async {
    await localRenderer.initialize();
    await remoteRenderer.initialize();

    if (callService.session != null) {
      callService.attachRenderers(local: localRenderer, remote: remoteRenderer);
      state.name.value = callService.session!.room.getLocalizedDisplayname();
      state.isCalling.value = callService.isMeCalling;
      listenToCallSession();
    }
    super.onReady();
  }

  @override
  void onClose() {
    localRenderer.dispose();
    remoteRenderer.dispose();
    super.onClose();
  }

  bool get isVideoCall =>
      state.isLocalCameraOn.value || state.isRemoteCameraOn.value;

  Future<void> answerCall() async {
    final session = callService.session;
    if (session == null) return;

    if (session.state == matrix.CallState.kConnected ||
        session.state == matrix.CallState.kConnecting) {
      return;
    }

    try {
      state.status.value = "Connecting";
      state.isConnected.value = true;
      listenToCallSession();
      await session.answer();
    } catch (e) {
      Get.log("❌ Failed to answer call: $e");
    }
  }

  void reject() async {
    final session = callService.session;
    if (session == null) return;

    try {
      await session.reject();
      Get.back();
    } catch (e) {
      Get.log("❌ Failed to reject call: $e");
    }
  }

  Future<void> attachRemoteRenderers() async {
    final session = callService.session;
    if (session == null) return;

    final remoteStream = session.remoteUserMediaStream?.stream;
    if (remoteStream != null && remoteStream.getVideoTracks().isNotEmpty) {
      state.isRemoteCameraOn.value = true;
      remoteRenderer.srcObject = remoteStream;
    } else {
      state.isRemoteCameraOn.value = false;
    }
  }

  Future<void> attachLocalRenderers() async {
    final session = callService.session;
    if (session == null) return;

    final localStream = session.localUserMediaStream?.stream;
    if (localStream != null && localStream.getVideoTracks().isNotEmpty) {
      state.isLocalCameraOn.value = true;
      localRenderer.srcObject = localStream;
    } else {
      state.isLocalCameraOn.value = false;
    }
  }

  void listenToCallSession() {
    final session = callService.session;
    if (session == null) return;
    session.onCallEventChanged.stream.listen((callStateChange) async {
      // event ketika camera remote aktif atau inactive
      if (callStateChange == matrix.CallStateChange.kFeedsChanged) {
        attachRemoteRenderers();
      }
    });

    session.onCallStateChanged.stream.listen((callState) async {
      state.status.value = callState.name;

      switch (callState) {
        case matrix.CallState.kConnecting:
          state.isConnecting = true;
          break;
        case matrix.CallState.kConnected:
          state.isConnected.value = true;
          state.status.value = "Connected";
          attachRemoteRenderers();
          attachLocalRenderers();
          state.isConnecting = false;
          break;

        case matrix.CallState.kEnded:
          if (state.isConnecting) break;
          state.status.value = "Ended";
          Get.back();
          break;

        default:
          break;
      }
    });
  }

  Future<void> hangUp() async {
    await callService.sendHangup();
  }

  void toggleMicrophone() async {
    final isEnabled = await callService.toggleMicrophone();
    state.isMute.value = !isEnabled;
  }

  void toggleCamera() async {
    final toggle = await callService.toggleCamera();
    attachLocalRenderers();
    state.isLocalCameraOn.value = toggle;
  }

  void switchCamera() async {
    await callService.switchCamera();
  }
}
