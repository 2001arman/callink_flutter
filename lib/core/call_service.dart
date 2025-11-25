import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart' hide navigator;
import 'package:matrix/matrix.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart' hide MediaDevices;
import 'package:flutter_webrtc/flutter_webrtc.dart' as webrtc_impl;
import 'package:voice_to_talk/feature/presentation/main/call/call_ui.dart';
// ignore: implementation_imports
import 'package:webrtc_interface/src/mediadevices.dart';

class CallService implements WebRTCDelegate {
  late final Client client;
  late final VoIP voip;
  bool isMeCalling = false;
  bool connecting = false;

  CallSession? session;
  MediaStream? localStream;
  MediaStream? remoteStream;

  AudioPlayer? _ringtone;

  RTCVideoRenderer? localRenderer;
  RTCVideoRenderer? remoteRenderer;

  bool isMicEnabled = true;

  CallService(this.client) {
    voip = VoIP(client, this);
  }

  void attachRenderers({
    required RTCVideoRenderer local,
    required RTCVideoRenderer remote,
  }) {
    localRenderer = local;
    remoteRenderer = remote;
  }

  Future<void> hangUp({bool clear = false}) async {
    Get.log("CallService hangUp() called");

    await stopRingtone();

    if (!clear) return;
    isMeCalling = false;
    Get.log("CallService Cleaning WebRTC");

    try {
      await session?.pc?.close();
    } catch (_) {}

    session = null;

    localStream?.getTracks().forEach((t) => t.stop());
    await localStream?.dispose();
    localStream = null;

    remoteStream?.getTracks().forEach((t) => t.stop());
    await remoteStream?.dispose();
    remoteStream = null;

    // localRenderer?.srcObject = null;
    // remoteRenderer?.srcObject = null;

    Get.log("CallService All cleaned up");
  }

  @override
  bool get canHandleNewCall =>
      voip.currentCID == null && voip.currentGroupCID == null;

  @override
  Future<RTCPeerConnection> createPeerConnection(
    Map<String, dynamic> configuration, [
    Map<String, dynamic> constraints = const {},
  ]) {
    return webrtc_impl.createPeerConnection(configuration, constraints);
  }

  Future<void> _prepareLocalStream(CallSession session) async {
    if (localStream != null) return;

    final stream = await navigator.mediaDevices.getUserMedia({
      'audio': true,
      'video': false,
    });

    localStream = stream;

    final pc = session.pc;
    if (pc != null) {
      for (var track in stream.getTracks()) {
        await pc.addTrack(track, stream);
      }
    }

    Get.log("Local audio stream prepared and tracks added");
  }

  @override
  Future<void> handleNewCall(CallSession session) async {
    this.session = session;
    Get.log(
      " CallService Incoming call from ${session.remoteUserId} ${session.state} ${session.isOutgoing} isMe $isMeCalling",
    );

    session.onCallStateChanged.stream.listen((state) async {
      Get.log(
        "CallService Call state changed to $state ${session.callHasEnded}",
      );

      if (state == CallState.kInviteSent) {
        isMeCalling = true;
        if (Get.currentRoute != CallUi.namePath) {
          Get.toNamed(CallUi.namePath);
        }
        await playRingtone();
      }

      if (state == CallState.kConnecting) {
        await stopRingtone();
        if (connecting == false) {
          await _prepareLocalStream(session);
          await session.answer();
        }
        connecting = true;
        Get.log("CallService Call Connecting with ${session.remoteUserId}");
      }

      if (state == CallState.kConnected) {
        Get.log("CallService Call CONNECTED with ${session.remoteUserId}");
        connecting = false;
        Get.log(
          "CallService Voice call answered with Unified Plan using addTrack",
        );
      }

      if (state == CallState.kEnding) {
        Get.log("CallService Call ENDING");
      }
      if (state == CallState.kEnded) {
        Get.log('Call reached kEnded ');
      }
    });

    if (session.remoteUserId != null &&
        session.state == CallState.kRinging &&
        session.isOutgoing == false &&
        isMeCalling == false) {
      if (Get.currentRoute != CallUi.namePath) {
        Get.toNamed(CallUi.namePath);
      }
      connecting = true;
    }
  }

  @override
  Future<void> handleMissedCall(CallSession session) async {
    Get.log("CallService Missed call");
  }

  @override
  Future<void> handleCallEnded(CallSession session) async {
    Get.log("CallService Call ended");
    if (connecting) return;
    isMeCalling = false;
    this.session = session;
    await hangUp(clear: true);
  }

  @override
  Future<void> registerListeners(CallSession session) async {
    this.session = session;

    final pc = session.pc;
    if (pc == null) return;

    pc.onAddStream = (stream) {
      Get.log("CallService Remote stream added");

      remoteStream = stream;
      if (remoteRenderer != null) {
        remoteRenderer!.srcObject = stream;
      }
    };

    pc.onConnectionState = (state) {
      Get.log("CallService PC State: $state");
    };
  }

  @override
  MediaDevices get mediaDevices => webrtc_impl.navigator.mediaDevices;

  @override
  bool get isWeb => kIsWeb;

  @override
  EncryptionKeyProvider? get keyProvider => null;

  @override
  Future<void> playRingtone() async {
    _ringtone = AudioPlayer();
    _ringtone!.play(AssetSource("phone.ogg"));
  }

  @override
  Future<void> stopRingtone() async {
    await _ringtone?.stop();
    _ringtone = null;
  }

  @override
  Future<void> handleGroupCallEnded(GroupCallSession groupCall) {
    throw UnimplementedError();
  }

  @override
  Future<void> handleNewGroupCall(GroupCallSession groupCall) {
    throw UnimplementedError();
  }

  /// Send hangup event to Matrix (does NOT clean up local resources).
  Future<void> sendHangup() async {
    if (session == null) {
      Get.log('callService session sendHangup session null');
      return;
    }

    // Guard: don't send if already ending/ended
    if (session!.state == CallState.kEnding ||
        session!.state == CallState.kEnded) {
      Get.log('callService session sendHangup ${session!.state}');
      return;
    }

    try {
      await session!.hangup(reason: CallErrorCode.userHangup);
    } catch (e, st) {
      Get.log('callService sendHangup failed: $e\n$st');
    }
  }

  Future<bool> toggleMicrophone() async {
    if (session == null) return isMicEnabled;

    final newState = !isMicEnabled;

    await session!.setMicrophoneMuted(!newState);

    isMicEnabled = newState;

    return isMicEnabled;
  }

  bool isCameraEnabled = true;
  Future<bool> toggleCamera() async {
    if (session == null) return isCameraEnabled;

    // When camera is enabled, we *mute* the video (turn off camera)
    if (isCameraEnabled) {
      await session!.setLocalVideoMuted(true);
      isCameraEnabled = false;
    } else {
      await session!.setLocalVideoMuted(false);
      isCameraEnabled = true;
    }

    return isCameraEnabled;
  }

  Future<void> switchCamera() async {
    try {
      if (session == null) return;
      final track = session?.localUserMediaStream?.stream?.getVideoTracks();

      if (track == null) return;

      await Helper.switchCamera(track.first);

      return;
    } catch (e) {
      Get.log("Failed to switch camera: $e");
    }
  }

  as() {
    // voip.fetchOrCreateGroupCall('groupCallId', room, CallBackend.fromJson(json), application, scope)
  }
}
