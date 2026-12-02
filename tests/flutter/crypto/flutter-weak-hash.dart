import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:pointycastle/digests/md5.dart';
import 'package:pointycastle/digests/sha1.dart';
import 'package:cryptography/cryptography.dart' as c;
import 'package:pointycastle/export.dart' as pc;
import 'package:crypto/crypto.dart' as crypto;

void main() {
  final data = utf8.encode('hello world');

  // ruleid: flutter-weak-hash
  final h1 = md5.convert(data);

  // ruleid: flutter-weak-hash
  final h2 = sha1.convert(data);

  // ruleid: flutter-weak-hash
  final h3 = MD5Digest().process(data);

  // ruleid: flutter-weak-hash
  final h4 = SHA1Digest().process(data);

  // ruleid: flutter-weak-hash
  final h5 = c.Md5().hash(data);

  // ruleid: flutter-weak-hash
  final h6 = const c.Sha1().hash(data);

  // ruleid: flutter-weak-hash
  final h7 = crypto.md5.convert(data);

  // ruleid: flutter-weak-hash
  final h8 = pc.MD5Digest().process(data);

  // ruleid: flutter-weak-hash
  final h9 = Digest('MD5').process(data);

  // ruleid: flutter-weak-hash
  final h10 = Digest("SHA-1").process(data);

  // ok: flutter-weak-hash
  final ok1 = sha256.convert(data);

  // ok: flutter-weak-hash
  final ok2 = sha512.convert(data);

  // ok: flutter-weak-hash
  final ok3 = c.Sha256().hash(data);

  // ok: flutter-weak-hash
  final ok4 = c.Sha512().hash(data);

  // ok: flutter-weak-hash
  final ok5 = SHA256Digest().process(data);

  // ok: flutter-weak-hash
  final ok6 = Digest('SHA-256').process(data);

  // ok: flutter-weak-hash
  final ok7 = crypto.sha256.convert(data);

  // ok: flutter-weak-hash
  final ok8 = pc.SHA256Digest().process(data);
}