import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

// ---------------------------------------------------------------------------
// Sources -> sinks: should be flagged
// ---------------------------------------------------------------------------

Future<void> textFieldToHttpGet(TextEditingController controller) async {
  final url = controller.text;
  // ruleid: flutter-user-controlled-request-url
  await http.get(Uri.parse(url));
}

Future<void> textFieldInline(TextEditingController controller) async {
  // ruleid: flutter-user-controlled-request-url
  await http.post(Uri.parse(controller.text), body: {'a': 'b'});
}

Future<void> queryParamToDio(Uri request, Dio dio) async {
  final target = request.queryParameters['url'];
  // ruleid: flutter-user-controlled-request-url
  await dio.get(target!);
}

Future<void> queryParamToDioPost(Uri request, Dio dio) async {
  final target = request.queryParameters['redirect'];
  // ruleid: flutter-user-controlled-request-url
  await dio.post(target!, data: {'x': 1});
}

Future<void> routeArgsToHttp(RouteSettings route) async {
  final target = route.settings.arguments as String;
  // ruleid: flutter-user-controlled-request-url
  await http.get(Uri.parse(target));
}

Future<void> clipboardToHttp() async {
  final data = await Clipboard.getData('text/plain');
  final url = data?.text ?? '';
  // ruleid: flutter-user-controlled-request-url
  await http.get(Uri.parse(url));
}

Future<void> clipboardInline() async {
  // ruleid: flutter-user-controlled-request-url
  await http.get(Uri.parse((await Clipboard.getData('text/plain'))!.text!));
}

Future<void> textFieldToOpenUrl(TextEditingController controller) async {
  final client = HttpClient();
  // ruleid: flutter-user-controlled-request-url
  await client.openUrl('GET', Uri.parse(controller.text));
}

Future<void> taintThroughStringOps(TextEditingController controller) async {
  final raw = controller.text.trim();
  final url = raw.toLowerCase();
  // ruleid: flutter-user-controlled-request-url
  await http.get(Uri.parse(url));
}

// ---------------------------------------------------------------------------
// Sanitized by function: should NOT be flagged
// ---------------------------------------------------------------------------

Future<void> sanitizedWithValidateUrl(TextEditingController controller) async {
  final url = validateUrl(controller.text);
  // ok: flutter-user-controlled-request-url
  await http.get(Uri.parse(url));
}

Future<void> sanitizedInline(TextEditingController controller) async {
  // ok: flutter-user-controlled-request-url
  await http.get(Uri.parse(validateUrl(controller.text)));
}

// ---------------------------------------------------------------------------
// Sanitized by guard: should NOT be flagged inside the guarded block
// ---------------------------------------------------------------------------

Future<void> schemeCheckGuard(TextEditingController controller) async {
  final uri = Uri.parse(controller.text);
  if (uri.scheme == 'https') {
    // ok: flutter-user-controlled-request-url
    await http.get(uri);
  }
}

Future<void> isSchemeGuard(TextEditingController controller) async {
  final uri = Uri.parse(controller.text);
  if (uri.isScheme('https')) {
    // ok: flutter-user-controlled-request-url
    await http.get(uri);
  }
}

Future<void> allowListGuard(TextEditingController controller) async {
  const allowed = ['https://api.example.com/a', 'https://api.example.com/b'];
  final url = controller.text;
  if (allowed.contains(url)) {
    // ok: flutter-user-controlled-request-url
    await http.get(Uri.parse(url));
  }
}

Future<void> allowListGuardDio(TextEditingController controller, Dio dio) async {
  const allowed = ['https://api.example.com/a'];
  final url = controller.text;
  if (allowed.contains(url)) {
    // ok: flutter-user-controlled-request-url
    await dio.get(url);
  }
}

// ---------------------------------------------------------------------------
// Guard must not leak: use OUTSIDE the guarded block is still flagged
// ---------------------------------------------------------------------------

Future<void> useAfterGuard(TextEditingController controller) async {
  const allowed = ['https://api.example.com/a'];
  final url = controller.text;
  if (allowed.contains(url)) {
    // ok: flutter-user-controlled-request-url
    await http.get(Uri.parse(url));
  }
  // ruleid: flutter-user-controlled-request-url
  await http.get(Uri.parse(url));
}

Future<void> schemeGuardUnrelatedValue(TextEditingController controller) async {
  final uri = Uri.parse(controller.text);
  final other = Uri.parse(controller.text);
  if (uri.scheme == 'https') {
    // `other` was never checked.
    // ruleid: flutter-user-controlled-request-url
    await http.get(other);
  }
}

// ---------------------------------------------------------------------------
// No taint: should NOT be flagged
// ---------------------------------------------------------------------------

Future<void> hardcodedUrl() async {
  // ok: flutter-user-controlled-request-url
  await http.get(Uri.parse('https://api.example.com/v1/items'));
}

Future<void> constantFromConfig(Dio dio) async {
  const base = 'https://api.example.com';
  // ok: flutter-user-controlled-request-url
  await dio.get('$base/health');
}

Future<void> userInputOnlyInBody(TextEditingController controller) async {
  // User input is in the body, not the URL.
  // ok: flutter-user-controlled-request-url
  await http.post(
    Uri.parse('https://api.example.com/search'),
    body: {'q': controller.text},
  );
}

// Stubs so the file is self-contained.
String validateUrl(String input) => input;