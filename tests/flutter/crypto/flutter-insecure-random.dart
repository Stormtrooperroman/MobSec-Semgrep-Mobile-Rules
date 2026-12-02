import 'dart:math';

void main() {
  // ruleid: flutter-insecure-random
  var rng = Random();

  // ruleid: flutter-insecure-random
  int token = Random().nextInt(100000);

  // ok: flutter-insecure-random
  var secureRng = Random.secure();

  // ok: flutter-insecure-random
  int secureToken = Random.secure().nextInt(100000);

  // ok: flutter-insecure-random
  final random = Random.secure();
  final salt = List.generate(16, (_) => random.nextInt(256));
}
