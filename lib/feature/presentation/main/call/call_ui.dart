import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:voice_to_talk/feature/presentation/main/call/call_logic.dart';

class CallUi extends StatelessWidget {
  static const String namePath = '/call_page';
  CallUi({super.key});

  final logic = Get.find<CallLogic>();
  final state = Get.find<CallLogic>().state;

  @override
  Widget build(BuildContext context) {
    Widget containerIcon({
      required Color color,
      required IconData icon,
      required VoidCallback onTap,
    }) {
      return GestureDetector(
        onTap: onTap,
        child: Container(
          width: 55,
          height: 55,
          decoration: BoxDecoration(shape: BoxShape.circle, color: color),
          child: Icon(icon, color: Colors.white, size: 28),
        ),
      );
    }

    Widget answeredButtons() {
      return Obx(
        () => Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            containerIcon(
              color: Colors.greenAccent,
              icon: state.isMute.value ? Icons.mic_off : Icons.mic,
              onTap: logic.toggleMicrophone,
            ),

            containerIcon(
              color: Colors.greenAccent,
              icon: state.isLocalCameraOn.value
                  ? Icons.videocam
                  : Icons.videocam_off,
              onTap: logic.toggleCamera,
            ),

            if (logic.isVideoCall && state.isLocalCameraOn.value)
              containerIcon(
                color: Colors.greenAccent,
                icon: Icons.cameraswitch,
                onTap: logic.switchCamera,
              ),

            containerIcon(
              color: Colors.red,
              icon: Icons.call_end,
              onTap: logic.hangUp,
            ),
          ],
        ),
      );
    }

    Widget incomingButtons() {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Reject
          GestureDetector(
            onTap: logic.reject,
            child: Container(
              width: 55,
              height: 55,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.red,
              ),
              child: const Icon(Icons.call_end, color: Colors.white, size: 28),
            ),
          ),

          GestureDetector(
            onTap: logic.answerCall,
            child: Container(
              width: 55,
              height: 55,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.green,
              ),
              child: const Icon(Icons.call, color: Colors.white, size: 28),
            ),
          ),
        ],
      );
    }

    Widget nameAndStatus({bool center = false}) {
      return SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: Column(
            mainAxisAlignment: center
                ? MainAxisAlignment.center
                : MainAxisAlignment.start,
            children: [
              const SizedBox(height: 50),
              Text(
                state.name.value,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                state.status.value,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 17, color: Colors.white),
              ),
            ],
          ),
        ),
      );
    }

    Widget buildVideoLayout() {
      return Stack(
        children: [
          // remote video
          Positioned.fill(
            child: Obx(() {
              final width = logic.remoteRenderer.videoWidth;
              final height = logic.remoteRenderer.videoHeight;

              if (!state.isRemoteCameraOn.value) {
                return const SizedBox.shrink();
              }

              if (width == 0 || height == 0) {
                return RTCVideoView(
                  logic.remoteRenderer,
                  objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitContain,
                );
              }

              final aspectRatio = width / height;

              return Center(
                child: AspectRatio(
                  aspectRatio: aspectRatio,
                  child: RTCVideoView(
                    logic.remoteRenderer,
                    objectFit:
                        RTCVideoViewObjectFit.RTCVideoViewObjectFitContain,
                  ),
                ),
              );
            }),
          ),

          // local video
          Positioned(
            top: 20,
            right: 20,
            child: Obx(
              () => SizedBox(
                width: 120,
                height: 180,
                child: state.isLocalCameraOn.value
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: RTCVideoView(logic.localRenderer, mirror: true),
                      )
                    : const SizedBox(),
              ),
            ),
          ),
        ],
      );
    }

    return Scaffold(
      body: Stack(
        children: [
          Obx(() => logic.isVideoCall ? buildVideoLayout() : nameAndStatus()),

          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 60),
              child: Obx(
                () => state.isConnected.value || state.isCalling.value
                    ? answeredButtons()
                    : incomingButtons(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
