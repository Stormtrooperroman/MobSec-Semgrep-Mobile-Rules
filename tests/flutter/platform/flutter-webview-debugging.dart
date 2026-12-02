import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';

void enableDebuggingDirect(AndroidWebViewController controller) {
  // ruleid: flutter-webview-debugging
  controller.enableDebugging(true);
}

void enableDebuggingCast(WebViewController controller) {
  // ruleid: flutter-webview-debugging
  (controller.platform as AndroidWebViewController).enableDebugging(true);
}

void enableDebuggingCascade(AndroidWebViewController controller) {
  // ruleid: flutter-webview-debugging
  controller..enableDebugging(true);
}

void enableDebuggingFinalVariable(AndroidWebViewController controller) {
  final debug = true;
  // ruleid: flutter-webview-debugging
  controller.enableDebugging(debug);
}

void enableDebuggingTypedVariable(AndroidWebViewController controller) {
  bool debug = true;
  // ruleid: flutter-webview-debugging
  controller.enableDebugging(debug);
}

Future<void> inAppWebViewStatic() async {
  // ruleid: flutter-webview-debugging
  await InAppWebViewController.setWebContentsDebuggingEnabled(true);
}

Future<void> inAppWebViewVariable() async {
  var enabled = true;
  // ruleid: flutter-webview-debugging
  await InAppWebViewController.setWebContentsDebuggingEnabled(enabled);
}

Widget legacyWebView() {
  // ruleid: flutter-webview-debugging
  return WebView(
    initialUrl: 'https://example.com',
    debuggingEnabled: true,
  );
}

void disabledDirect(AndroidWebViewController controller) {
  // ok: flutter-webview-debugging
  controller.enableDebugging(false);
}

void disabledVariable(AndroidWebViewController controller) {
  final debug = false;
  // ok: flutter-webview-debugging
  controller.enableDebugging(debug);
}

Future<void> inAppWebViewDisabled() async {
  // ok: flutter-webview-debugging
  await InAppWebViewController.setWebContentsDebuggingEnabled(false);
}

Widget legacyWebViewDisabled() {
  // ok: flutter-webview-debugging
  return WebView(
    initialUrl: 'https://example.com',
    debuggingEnabled: false,
  );
}

Widget legacyWebViewDefault() {
  // ok: flutter-webview-debugging
  return WebView(initialUrl: 'https://example.com');
}