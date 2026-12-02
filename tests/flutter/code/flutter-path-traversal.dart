import 'dart:io';

Future<void> unsafe1(dynamic request) async {
  final input = request.queryParameters['value'];
  // ruleid: flutter-path-traversal
  final file = File(input);
}

Future<void> unsafe2(dynamic request) async {
  final input = request.queryParameters['dir'];
  // ruleid: flutter-path-traversal
  final dir = Directory(input);
}

Future<void> unsafe3(dynamic request) async {
  final input = request.queryParameters['path'];
  // ruleid: flutter-path-traversal
  await FileSystemEntity.delete(input, recursive: true);
}

Future<void> unsafe4(dynamic request) async {
  final input = request.queryParameters['path'];
  // ruleid: flutter-path-traversal
  await FileSystemEntity.isFile(input);
}

Future<void> unsafe5(TextEditingController controller) async {
  final input = controller.text;
  // ruleid: flutter-path-traversal
  final file = File(input);
}

Future<void> unsafe6(TextEditingController controller) async {
  final input = controller.text;
  // ruleid: flutter-path-traversal
  final dir = Directory(input);
}

Future<void> unsafe7(TextEditingController controller) async {
  final input = controller.text;
  // ruleid: flutter-path-traversal
  await FileSystemEntity.type(input);
}

Future<void> unsafe8(dynamic route) async {
  final input = route.settings.arguments;
  // ruleid: flutter-path-traversal
  final file = File(input);
}

Future<void> unsafe9(dynamic route) async {
  final input = route.settings.arguments;
  // ruleid: flutter-path-traversal
  final dir = Directory(input);
}

Future<void> unsafe10(dynamic route) async {
  final input = route.settings.arguments;
  // ruleid: flutter-path-traversal
  await FileSystemEntity.exists(input);
}

Future<void> unsafe11(dynamic request) async {
  final raw = request.queryParameters['path'];
  final input = raw;
  // ruleid: flutter-path-traversal
  final file = File(input);
}

Future<void> unsafe12(dynamic request) async {
  final name = request.queryParameters['name'];
  // ruleid: flutter-path-traversal
  final file = File('/data/$name');
}

Future<void> unsafe13(dynamic request) async {
  final name = request.queryParameters['name'];
  // ruleid: flutter-path-traversal
  final file = File('/data/' + name);
}

Future<void> unsafe14(dynamic route) async {
  final input = route.settings.arguments;
  // ruleid: flutter-path-traversal
  await FileSystemEntity.list(input);
}

Future<void> safe1() async {
  // ok: flutter-path-traversal
  final file = File('/data/config.json');
}

Future<void> safe2() async {
  final path = '/data/config.json';
  // ok: flutter-path-traversal
  final file = File(path);
}

Future<void> safe3(dynamic request) async {
  final input = request.queryParameters['path'];
  final safe = input.canonicalize();
  // ok: flutter-path-traversal
  final file = File(safe);
}

Future<void> safe4(dynamic request) async {
  final input = request.queryParameters['path'];
  final safe = normalize(input);
  // ok: flutter-path-traversal
  final dir = Directory(safe);
}

Future<void> safe5(dynamic route) async {
  final input = route.settings.arguments;
  final safe = validatePath(input);
  // ok: flutter-path-traversal
  final file = File(safe);
}

Future<void> safe6(dynamic request) async {
  final input = request.queryParameters['path'];
  final safe = input.canonicalize();
  // ok: flutter-path-traversal
  await FileSystemEntity.delete(safe, recursive: true);
}
