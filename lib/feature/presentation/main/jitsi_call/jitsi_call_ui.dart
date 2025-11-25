import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:voice_to_talk/feature/presentation/main/jitsi_call/jitsi_call_logic.dart';

class JitsiCallUi extends StatelessWidget {
  JitsiCallUi({super.key});
  static const String namePath = '/jitsi_call_page';
  final logic = Get.find<JitsiCallLogic>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: InAppWebView(
          initialUrlRequest: URLRequest(url: WebUri.uri(Uri.parse(logic.url))),
          initialSettings: InAppWebViewSettings(
            javaScriptEnabled: true,
            mediaPlaybackRequiresUserGesture: false,
            useHybridComposition: true,
            allowsInlineMediaPlayback: true,
          ),
          onWebViewCreated: logic.onWebViewCreated,
          onLoadStart: logic.onLoadStart,
          onPermissionRequest: logic.onPermissionRequest,
        ),
      ),
    );
  }
}
