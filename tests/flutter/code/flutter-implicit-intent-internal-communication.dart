import 'package:android_intent_plus/android_intent.dart';

void implicitAction() {
  // ruleid: flutter-implicit-intent-internal-communication
  final intent = AndroidIntent(action: 'com.example.app.INTERNAL_ACTION');
  intent.launch();
}

void implicitActionWithExtras() {
  // ruleid: flutter-implicit-intent-internal-communication
  final intent = AndroidIntent(
    action: 'com.example.app.INTERNAL_ACTION',
    arguments: <String, dynamic>{'token': 'value'},
  );
  intent.launch();
}

void implicitActionWithData() {
  // ruleid: flutter-implicit-intent-internal-communication
  AndroidIntent(
    action: 'action_view',
    data: 'content://com.example.app.provider/items/1',
  ).launch();
}

void implicitBroadcast() {
  // ruleid: flutter-implicit-intent-internal-communication
  final intent = AndroidIntent(
    arguments: <String, dynamic>{'id': 1},
    action: 'com.example.app.INTERNAL_BROADCAST',
  );
  intent.sendBroadcast();
}

void explicitPackage() {
  // ok: flutter-implicit-intent-internal-communication
  final intent = AndroidIntent(
    action: 'com.example.app.INTERNAL_ACTION',
    package: 'com.example.app',
  );
  intent.launch();
}

void explicitComponent() {
  // ok: flutter-implicit-intent-internal-communication
  final intent = AndroidIntent(
    action: 'action_view',
    componentName: 'com.example.app.InternalActivity',
  );
  intent.launch();
}

void explicitPackageAndComponent() {
  // ok: flutter-implicit-intent-internal-communication
  final intent = AndroidIntent(
    action: 'action_main',
    package: 'com.example.app',
    componentName: 'com.example.app.MainActivity',
  );
  intent.launch();
}

void explicitComponentArgsFirst() {
  // ok: flutter-implicit-intent-internal-communication
  AndroidIntent(
    arguments: <String, dynamic>{'id': 1},
    componentName: 'com.example.app.InternalReceiver',
    action: 'com.example.app.INTERNAL_BROADCAST',
  ).sendBroadcast();
}