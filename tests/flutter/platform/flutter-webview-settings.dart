import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';

void javaScriptMode(WebViewController controller) {
  // ruleid: flutter-webview-settings
  controller.setJavaScriptMode(JavaScriptMode.unrestricted);
}

void javaScriptModeDisabled(WebViewController controller) {
  // ruleid: flutter-webview-settings
  controller.setJavaScriptMode(JavaScriptMode.disabled);
}

void javaScriptModeCascade() {
  // ruleid: flutter-webview-settings
  final controller = WebViewController()..setJavaScriptMode(JavaScriptMode.unrestricted);
}

void allowFileAccess(AndroidWebViewController controller) {
  // ruleid: flutter-webview-settings
  controller.setAllowFileAccess(true);
}

void allowFileAccessCast(WebViewController controller) {
  // ruleid: flutter-webview-settings
  (controller.platform as AndroidWebViewController).setAllowFileAccess(false);
}

void allowContentAccess(AndroidWebViewController controller) {
  // ruleid: flutter-webview-settings
  controller.setAllowContentAccess(true);
}

Widget legacyWebView() {
  // ruleid: flutter-webview-settings
  return WebView(
    initialUrl: 'https://example.com',
    javascriptMode: JavascriptMode.unrestricted,
  );
}

void inAppJavaScript() {
  // ruleid: flutter-webview-settings
  final settings = InAppWebViewSettings(javaScriptEnabled: true);
}

void inAppAllowFileAccess() {
  // ruleid: flutter-webview-settings
  final settings = InAppWebViewSettings(allowFileAccess: true, useShouldOverrideUrlLoading: true);
}

void inAppAllowContentAccess() {
  // ruleid: flutter-webview-settings
  final settings = InAppWebViewSettings(allowContentAccess: false);
}

void inAppAllowFileAccessFromFileURLs() {
  // ruleid: flutter-webview-settings
  final settings = InAppWebViewSettings(allowFileAccessFromFileURLs: true);
}

void inAppAllowUniversalAccessFromFileURLs() {
  // ruleid: flutter-webview-settings
  final settings = InAppWebViewSettings(
    useShouldOverrideUrlLoading: true,
    allowUniversalAccessFromFileURLs: true,
  );
}

void inAppLegacyOptions() {
  // ruleid: flutter-webview-settings
  final options = InAppWebViewOptions(javaScriptEnabled: true);
}

void inAppLegacyAndroidOptions() {
  // ruleid: flutter-webview-settings
  final options = AndroidInAppWebViewOptions(allowFileAccessFromFileURLs: true);
}

void unrelatedControllerMethod(WebViewController controller) {
  // ok: flutter-webview-settings
  controller.loadRequest(Uri.parse('https://example.com'));
}

void unrelatedSettings() {
  // ok: flutter-webview-settings
  final settings = InAppWebViewSettings(useShouldOverrideUrlLoading: true);
}

void unrelatedClassWithSameParameter() {
  // ok: flutter-webview-settings
  final config = MyConfig(javaScriptEnabled: true);
}

void unrelatedNavigation(WebViewController controller) {
  // ok: flutter-webview-settings
  controller.setNavigationDelegate(NavigationDelegate());
}