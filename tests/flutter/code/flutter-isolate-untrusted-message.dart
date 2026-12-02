import 'dart:isolate';

Future<void> unsafe1(dynamic request) async {
  final input = request.queryParameters['value'];
  // ruleid: flutter-isolate-untrusted-message
  await Isolate.spawn(worker, input);
}

Future<void> unsafe2(TextEditingController controller) async {
  final input = controller.text;
  // ruleid: flutter-isolate-untrusted-message
  await Isolate.spawn(worker, input);
}

Future<void> unsafe3(TextEditingController controller) async {
  // ruleid: flutter-isolate-untrusted-message
  await Isolate.spawn(worker, controller.text);
}

Future<void> unsafe4(dynamic route) async {
  final input = route.settings.arguments;
  // ruleid: flutter-isolate-untrusted-message
  await Isolate.spawn(worker, input);
}

void unsafe5(dynamic request, SendPort port) {
  final input = request.queryParameters['value'];
  // ruleid: flutter-isolate-untrusted-message
  port.send(input);
}

void unsafe6(TextEditingController controller, SendPort port) {
  final input = controller.text;
  // ruleid: flutter-isolate-untrusted-message
  port.send(input);
}

void unsafe7(dynamic route, SendPort port) {
  final input = route.settings.arguments;
  // ruleid: flutter-isolate-untrusted-message
  port.send(input);
}

Future<void> unsafe8(dynamic request) async {
  final raw = request.queryParameters['cmd'];
  final input = raw;
  // ruleid: flutter-isolate-untrusted-message
  await Isolate.spawn(worker, input);
}

Future<void> unsafe9(dynamic request) async {
  final cmd = request.queryParameters['cmd'];
  // ruleid: flutter-isolate-untrusted-message
  await Isolate.spawn(worker, 'prefix-$cmd');
}

Future<void> unsafe10(dynamic route) async {
  final arg = route.settings.arguments;
  // ruleid: flutter-isolate-untrusted-message
  await Isolate.spawn(worker, 'cmd:' + arg);
}

Future<void> unsafe11(TextEditingController controller, SendPort port) {
  final input = controller.text;
  // ruleid: flutter-isolate-untrusted-message
  port.send({'value': input});
}

Future<void> unsafe12(dynamic request, SendPort port) {
  final input = request.queryParameters['value'];
  // ruleid: flutter-isolate-untrusted-message
  port.send([input]);
}

Future<void> unsafe13(dynamic request, TextEditingController controller) async {
  final q = request.queryParameters['q'];
  final t = controller.text;
  // ruleid: flutter-isolate-untrusted-message
  await Isolate.spawn(worker, '$q$t');
}

Future<void> unsafe14(dynamic route) async {
  final input = route.settings.arguments;
  // ruleid: flutter-isolate-untrusted-message
  await Isolate.spawn(worker, input, debugName: 'worker');
}

void unsafe15(dynamic route, SendPort port) {
  final input = route.settings.arguments;
  // ruleid: flutter-isolate-untrusted-message
  Isolate.exit(port, input);
}

Future<void> unsafe16(TextEditingController controller) async {
  final input = controller.text;
  // ruleid: flutter-isolate-untrusted-message
  await Isolate.spawnUri(Uri.parse('pkg:app/worker.dart'), [], input);
}

Future<void> safe1() async {
  // ok: flutter-isolate-untrusted-message
  await Isolate.spawn(worker, 'static-value');
}

void safe2(SendPort port) {
  // ok: flutter-isolate-untrusted-message
  port.send({'value': 'static'});
}

Future<void> safe3(dynamic request) async {
  final input = request.queryParameters['value'];
  final safe = validate(input);
  // ok: flutter-isolate-untrusted-message
  await Isolate.spawn(worker, safe);
}

void safe4(TextEditingController controller, SendPort port) {
  final input = controller.text;
  final safe = sanitize(input);
  // ok: flutter-isolate-untrusted-message
  port.send(safe);
}

Future<void> safe5(dynamic route) async {
  final raw = route.settings.arguments;
  final id = int.tryParse(raw?.toString() ?? '');
  if (id == null) return;
  // ok: flutter-isolate-untrusted-message
  await Isolate.spawn(worker, id);
}

void safe6(dynamic route, SendPort port) {
  final input = route.settings.arguments;
  final safe = mySchema.parse(input);
  // ok: flutter-isolate-untrusted-message
  port.send(safe);
}

Future<void> safe7(dynamic request) async {
  final input = request.queryParameters['value'];
  final safe = sanitize(input);
  // ok: flutter-isolate-untrusted-message
  await Isolate.spawn(worker, 'prefix-$safe');
}

void safe8(TextEditingController controller, SendPort port) {
  final input = controller.text;
  final safe = validate(input);
  // ok: flutter-isolate-untrusted-message
  port.send({'value': safe});
}

void safe9(dynamic request, SendPort port) {
  final input = request.queryParameters['value'];
  // ok: flutter-isolate-untrusted-message
  print('User input: $input');
  port.send('static');
}

Future<void> safe10(dynamic route) async {
  final entry = route.settings.arguments;
  // ok: flutter-isolate-untrusted-message
  await Isolate.spawn(entry, 'static-message');
}

void safe11(dynamic route, SendPort port) {
  final raw = route.settings.arguments;
  final id = int.tryParse(raw?.toString() ?? '');
  if (id == null) return;
  // ok: flutter-isolate-untrusted-message
  Isolate.exit(port, id);
}

Future<void> safe12(TextEditingController controller) async {
  final input = controller.text;
  final safe = validate(input);
  // ok: flutter-isolate-untrusted-message
  await Isolate.spawnUri(Uri.parse('pkg:app/worker.dart'), [], safe);
}