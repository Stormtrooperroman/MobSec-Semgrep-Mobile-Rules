import 'dart:io';
import 'package:flutter/services.dart';

Future<void> unsafe1(dynamic request) async {
  final input = request.queryParameters['value'];
  // ruleid: flutter-process-run-untrusted-input
  await Process.run(input, []);
}

Future<void> unsafe2(dynamic request) async {
  final arg = request.queryParameters['arg'];
  // ruleid: flutter-process-run-untrusted-input
  await Process.run('ls', [arg]);
}

Future<void> unsafe3(dynamic request) async {
  final cmd = request.queryParameters['cmd'];
  // ruleid: flutter-process-run-untrusted-input
  Process.runSync(cmd, []);
}

Future<void> unsafe4(dynamic request) async {
  final cmd = request.queryParameters['cmd'];
  // ruleid: flutter-process-run-untrusted-input
  await Process.start(cmd, []);
}

Future<void> unsafe5(TextEditingController controller) async {
  final input = controller.text;
  // ruleid: flutter-process-run-untrusted-input
  await Process.run(input, []);
}

Future<void> unsafe6(TextEditingController controller) async {
  final arg = controller.text;
  // ruleid: flutter-process-run-untrusted-input
  await Process.run('sh', ['-c', arg]);
}

Future<void> unsafe7(TextEditingController controller) async {
  final cmd = controller.text;
  // ruleid: flutter-process-run-untrusted-input
  Process.runSync(cmd, []);
}

Future<void> unsafe8(TextEditingController controller) async {
  final cmd = controller.text;
  // ruleid: flutter-process-run-untrusted-input
  await Process.start(cmd, []);
}

Future<void> unsafe9(dynamic route) async {
  final arg = route.settings.arguments;
  // ruleid: flutter-process-run-untrusted-input
  await Process.run('echo', [arg]);
}

Future<void> unsafe10(dynamic route) async {
  final cmd = route.settings.arguments;
  // ruleid: flutter-process-run-untrusted-input
  await Process.start(cmd, []);
}

Future<void> unsafe11() async {
  final data = await Clipboard.getData('text/plain');
  final cmd = data?.text ?? '';
  // ruleid: flutter-process-run-untrusted-input
  await Process.run(cmd, []);
}

Future<void> unsafe12() async {
  final data = await Clipboard.getData('text/plain');
  final arg = data?.text ?? '';
  // ruleid: flutter-process-run-untrusted-input
  Process.runSync('sh', ['-c', arg]);
}

Future<void> unsafe13(dynamic request) async {
  final raw = request.queryParameters['cmd'];
  final input = raw;
  // ruleid: flutter-process-run-untrusted-input
  await Process.run(input, []);
}

Future<void> unsafe14(dynamic request) async {
  final arg = request.queryParameters['arg'];
  // ruleid: flutter-process-run-untrusted-input
  await Process.run('echo', ['prefix-$arg']);
}

Future<void> unsafe15(dynamic request) async {
  final cmd = request.queryParameters['cmd'];
  final arg = request.queryParameters['arg'];
  // ruleid: flutter-process-run-untrusted-input
  await Process.run(cmd, [arg]);
}

Future<void> safe1() async {
  // ok: flutter-process-run-untrusted-input
  await Process.run('ls', ['-la']);
}

Future<void> safe2() async {
  final arg = 'fixed-value';
  // ok: flutter-process-run-untrusted-input
  await Process.run('echo', [arg]);
}

Future<void> safe3() async {
  final data = await Clipboard.getData('text/plain');
  final text = data?.text ?? '';
  // ok: flutter-process-run-untrusted-input
  print('Clipboard: $text');
}

Future<void> safe4() async {
  // ok: flutter-process-run-untrusted-input
  await Process.start('dart', ['--version']);
}