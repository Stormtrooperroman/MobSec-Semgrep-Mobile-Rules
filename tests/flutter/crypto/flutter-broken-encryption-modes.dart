import 'package:pointycastle/export.dart';
import 'package:encrypt/encrypt.dart' as enc;

void ecb(Uint8List key) {
  // ruleid: flutter-broken-encryption-modes
  final a = enc.AES(enc.Key(key), mode: enc.AESMode.ecb);

  // ruleid: flutter-broken-encryption-modes
  final b = ECBBlockCipher(AESEngine());

  // ruleid: flutter-broken-encryption-modes
  final c = BlockCipher('AES/ECB');
}

void good(Uint8List key, Uint8List nonce) {

  // ok: flutter-broken-encryption-modes
  final a = enc.AES(enc.Key(key), mode: enc.AESMode.gcm);
}