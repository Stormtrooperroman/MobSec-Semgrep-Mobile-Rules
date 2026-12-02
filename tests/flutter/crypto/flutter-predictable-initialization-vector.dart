import 'dart:math';
import 'dart:typed_data';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:encrypt/encrypt.dart';

void staticUtf8() {
  // ruleid: flutter-predictable-initialization-vector
  final iv = encrypt.IV.fromUtf8('1234567890123456');
  final encrypter = encrypt.Encrypter(encrypt.AES(key, mode: encrypt.AESMode.cbc));
  encrypter.encrypt(plain, iv: iv);
}

void staticUtf8NoPrefix() {
  // ruleid: flutter-predictable-initialization-vector
  final iv = IV.fromUtf8('1234567890123456');
  Encrypter(AES(key, mode: AESMode.cbc)).encrypt(plain, iv: iv);
}

void staticBase64() {
  // ruleid: flutter-predictable-initialization-vector
  final iv = encrypt.IV.fromBase64('AAAAAAAAAAAAAAAAAAAAAA==');
}

void staticBase16() {
  // ruleid: flutter-predictable-initialization-vector
  final iv = IV.fromBase16('00112233445566778899aabbccddeeff');
}

void zeroFilled() {
  // ruleid: flutter-predictable-initialization-vector
  final iv = encrypt.IV.allZerosOfLength(16);
}

void byteListLiteral() {
  // ruleid: flutter-predictable-initialization-vector
  final iv = IV(Uint8List.fromList([1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16]));
}

void byteListLiteralPrefixed() {
  // ruleid: flutter-predictable-initialization-vector
  final iv = encrypt.IV(Uint8List.fromList([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]));
}

void emptyUint8List() {
  // ruleid: flutter-predictable-initialization-vector
  final iv = IV(Uint8List(16));
}

void insecureRandom() {
  // ruleid: flutter-predictable-initialization-vector
  final iv = IV(Uint8List.fromList(List.generate(16, (_) => Random().nextInt(256))));
}

void seededRandom() {
  // ruleid: flutter-predictable-initialization-vector
  final iv = encrypt.IV(Uint8List.fromList(List.generate(16, (i) => Random(42).nextInt(256))));
}

void insecureRandomVariable() {
  final rnd = Random();
  // ruleid: flutter-predictable-initialization-vector
  final iv = IV(Uint8List.fromList(List.generate(16, (_) => rnd.nextInt(256))));
}

void insecureRandomVariablePrefixed() {
  final rnd = Random(1);
  // ruleid: flutter-predictable-initialization-vector
  final iv = encrypt.IV(Uint8List.fromList(List.generate(16, (_) => rnd.nextInt(256))));
}

void secureRandomFactory() {
  // ok: flutter-predictable-initialization-vector
  final iv = encrypt.IV.fromSecureRandom(16);
}

void secureRandomFactoryNoPrefix() {
  // ok: flutter-predictable-initialization-vector
  final iv = IV.fromSecureRandom(16);
}

void secureRandomFromLength() {
   // ok: flutter-predictable-initialization-vector
  final iv = encrypt.IV.fromLength(16);
}

void secureRandomManual() {
  final rnd = Random.secure();
  // ok: flutter-predictable-initialization-vector
  final iv = IV(Uint8List.fromList(List.generate(16, (_) => rnd.nextInt(256))));
}

void secureRandomInline() {
  // ok: flutter-predictable-initialization-vector
  final iv = IV(Uint8List.fromList(List.generate(16, (_) => Random.secure().nextInt(256))));
}