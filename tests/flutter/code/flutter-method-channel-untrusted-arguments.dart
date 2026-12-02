import 'package:flutter/services.dart';

Future<void> unsafe1(dynamic request, MethodChannel channel) async {
  final input = request.queryParameters['value'];
  // ruleid: flutter-method-channel-untrusted-arguments
  await channel.invokeMethod('execute', input);
}

Future<void> unsafe2(TextEditingController controller, MethodChannel channel) async {
  final input = controller.text;
  // ruleid: flutter-method-channel-untrusted-arguments
  await channel.invokeMethod('execute', input);
}

Future<void> unsafe3(TextEditingController controller, MethodChannel channel) async {
  // ruleid: flutter-method-channel-untrusted-arguments
  await channel.invokeMethod('execute', controller.text);
}

Future<void> unsafe4(dynamic route, MethodChannel channel) async {
  final input = route.settings.arguments;
  // ruleid: flutter-method-channel-untrusted-arguments
  await channel.invokeMethod('execute', input);
}

Future<void> unsafe5(dynamic message, MethodChannel channel) async {
  final input = message.message;
  // ruleid: flutter-method-channel-untrusted-arguments
  await channel.invokeMethod('execute', input);
}

Future<void> unsafe6(dynamic request, MethodChannel channel) async {
  final raw = request.queryParameters['cmd'];
  final input = raw;
  // ruleid: flutter-method-channel-untrusted-arguments
  await channel.invokeMethod('execute', input);
}

Future<void> unsafe7(dynamic request, MethodChannel channel) async {
  final cmd = request.queryParameters['cmd'];
  // ruleid: flutter-method-channel-untrusted-arguments
  await channel.invokeMethod('execute', 'prefix-$cmd');
}

Future<void> unsafe8(dynamic route, MethodChannel channel) async {
  final arg = route.settings.arguments;
  // ruleid: flutter-method-channel-untrusted-arguments
  await channel.invokeMethod('execute', 'cmd:' + arg);
}

Future<void> unsafe9(TextEditingController controller, MethodChannel channel) async {
  final input = controller.text;
  // ruleid: flutter-method-channel-untrusted-arguments
  await channel.invokeMethod('execute', {'value': input});
}

Future<void> unsafe10(dynamic message, MethodChannel channel) async {
  final input = message.message;
  // ruleid: flutter-method-channel-untrusted-arguments
  await channel.invokeMethod('execute', [input]);
}

Future<void> unsafe11(dynamic request, TextEditingController controller, MethodChannel channel) async {
  final q = request.queryParameters['q'];
  final t = controller.text;
  // ruleid: flutter-method-channel-untrusted-arguments
  await channel.invokeMethod('execute', '$q$t');
}

Future<void> unsafe12(dynamic request, MethodChannel channel) async {
  final input = request.queryParameters['value'];
  // ruleid: flutter-method-channel-untrusted-arguments
  await channel.invokeMethodSilently('execute', input);
}

Future<void> unsafe13(dynamic route, MethodChannel channel) async {
  final input = route.settings.arguments;
  // ruleid: flutter-method-channel-untrusted-arguments
  await channel.invokeListMethod('execute', input);
}

Future<void> unsafe14(TextEditingController controller, MethodChannel channel) async {
  final input = controller.text;
  // ruleid: flutter-method-channel-untrusted-arguments
  await channel.invokeMapMethod('execute', input);
}

Future<void> safe1(MethodChannel channel) async {
  // ok: flutter-method-channel-untrusted-arguments
  await channel.invokeMethod('execute', 'static-value');
}

Future<void> safe2(MethodChannel channel) async {
  // ok: flutter-method-channel-untrusted-arguments
  await channel.invokeMethod('execute', {'value': 'static'});
}

Future<void> safe3(dynamic request, MethodChannel channel) async {
  final input = request.queryParameters['value'];
  final safe = validate(input);
  // ok: flutter-method-channel-untrusted-arguments
  await channel.invokeMethod('execute', safe);
}

Future<void> safe4(TextEditingController controller, MethodChannel channel) async {
  final input = controller.text;
  final safe = sanitize(input);
  // ok: flutter-method-channel-untrusted-arguments
  await channel.invokeMethod('execute', safe);
}

Future<void> safe5(dynamic route, MethodChannel channel) async {
  final input = route.settings.arguments;
  final safe = mySchema.parse(input);
  // ok: flutter-method-channel-untrusted-arguments
  await channel.invokeMethod('execute', safe);
}

Future<void> safe6(dynamic route, MethodChannel channel) async {
  final raw = route.settings.arguments;
  final id = int.tryParse(raw?.toString() ?? '');
  if (id == null) return;
  // ok: flutter-method-channel-untrusted-arguments
  await channel.invokeMethod('execute', id);
}

Future<void> safe7(dynamic request, MethodChannel channel) async {
  final input = request.queryParameters['value'];
  final safe = sanitize(input);
  // ok: flutter-method-channel-untrusted-arguments
  await channel.invokeMethod('execute', 'prefix-$safe');
}

Future<void> safe8(TextEditingController controller, MethodChannel channel) async {
  final input = controller.text;
  final safe = validate(input);
  // ok: flutter-method-channel-untrusted-arguments
  await channel.invokeMethod('execute', {'value': safe});
}

Future<void> safe9(dynamic request, MethodChannel channel) async {
  final input = request.queryParameters['value'];
  // ok: flutter-method-channel-untrusted-arguments
  print('User input: $input');
  await channel.invokeMethod('execute', 'static');
}

Future<void> safe10(dynamic request, MethodChannel channel) async {
  final input = request.queryParameters['value'];
  final safe = validate(input);
  // ok: flutter-method-channel-untrusted-arguments
  await channel.invokeMethodSilently('execute', safe);
}

Future<void> safe11(dynamic route, MethodChannel channel) async {
  final input = route.settings.arguments;
  final safe = sanitize(input);
  // ok: flutter-method-channel-untrusted-arguments
  await channel.invokeListMethod('execute', safe);
}

Future<void> safe12(TextEditingController controller, MethodChannel channel) async {
  final input = controller.text;
  final safe = validate(input);
  // ok: flutter-method-channel-untrusted-arguments
  await channel.invokeMapMethod('execute', safe);
}

Future<void> safe13(dynamic route, MethodChannel channel) async {
  final method = route.settings.arguments;
  // ok: flutter-method-channel-untrusted-arguments
  await channel.invokeMethod(method, {'value': 'static'});
}
