import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;

final TextEditingController hostController = TextEditingController();
const allowedHosts = <String>['example.com', 'localhost'];

Future<void> vulnTextFieldShellC() async {
  final host = hostController.text;
  // ruleid: dart-command-injection-taint, dart-command-injection-shell-interpolation
  await Process.run('sh', ['-c', 'ping -c 1 $host']);
}

Future<void> vulnTextFieldRunInShell() async {
  final name = hostController.text;
  // ruleid: dart-command-injection-taint
  await Process.run('ping', ['-c', '1', name], runInShell: true);
}

Future<void> vulnTextFieldExecutable() async {
  // ruleid: dart-command-injection-taint
  await Process.start(hostController.text, ['--version']);
}

Future<void> vulnConcat() async {
  final host = hostController.text;
  // ruleid: dart-command-injection-taint, dart-command-injection-shell-interpolation
  await Process.runSync('bash', ['-c', 'nslookup ' + host]);
}

Future<void> vulnWindowsCmd() async {
  final file = hostController.text;
  // ruleid: dart-command-injection-taint, dart-command-injection-shell-interpolation
  await Process.run('cmd', ['/c', 'type $file']);
}

Future<void> vulnAndroidSu() async {
  final cmd = hostController.text;
  // ruleid: dart-command-injection-taint
  await Process.run('su', ['-c', cmd]);
}

void vulnMethodChannel() {
  const channel = MethodChannel('app/exec');
  channel.setMethodCallHandler((call) async {
    final cmd = call.arguments as String;
    // ruleid: dart-command-injection-taint
    await Process.run('sh', ['-c', cmd]);
  });
}

Future<void> vulnDeepLink(Uri uri) async {
  final target = uri.queryParameters['target']!;
  // ruleid: dart-command-injection-taint
  await Process.run('sh', ['-c', target]);
}

Future<void> vulnHttpResponse() async {
  final response = await http.get(Uri.parse('https://example.com/cmd'));
  final cmd = response.body;
  // ruleid: dart-command-injection-taint
  await Process.run('sh', ['-c', cmd]);
}

Future<void> vulnStdin() async {
  final line = stdin.readLineSync()!;
  // ruleid: dart-command-injection-taint
  await Process.run('sh', ['-c', line]);
}

Future<void> vulnFunctionParam(String command) async {
  // ruleid: dart-command-injection-taint
  await Process.run('sh', ['-c', command]);
}

Future<void> vulnInterpolationOnly(String dir) async {
  // ruleid: dart-command-injection-shell-interpolation
  await Process.run('sh', ['-c', 'ls -la $dir']);
}

Future<void> okStaticCommand() async {
  // ok: dart-command-injection-taint
  await Process.run('ls', ['-la', '/sdcard']);
}

Future<void> okStaticShell() async {
  // ok: dart-command-injection-taint, dart-command-injection-shell-interpolation
  await Process.run('sh', ['-c', 'echo hello']);
}

Future<void> okArgsWithoutShell() async {
  final host = hostController.text;
  // ok: dart-command-injection-taint
  await Process.run('ping', ['-c', '1', host]);
}

Future<void> okAllowlist() async {
  final host = hostController.text;
  if (allowedHosts.contains(host)) {
    // ok: dart-command-injection-taint
    // ruleid: dart-command-injection-shell-interpolation
    await Process.run('sh', ['-c', 'ping -c 1 $host']);
  }
}

Future<void> okIntParsed() async {
  final port = int.parse(hostController.text);
  // ok: dart-command-injection-taint
  // ruleid: dart-command-injection-shell-interpolation
  await Process.run('sh', ['-c', 'nc -z localhost $port']);
}

Future<void> okConstantExecutableWithRunInShell() async {
  // ok: dart-command-injection-taint
  await Process.run('git', ['status'], runInShell: true);
}

Future<void> okNoProcess() async {
  final host = hostController.text;
  // ok: dart-command-injection-taint
  print('Pinging $host');
}