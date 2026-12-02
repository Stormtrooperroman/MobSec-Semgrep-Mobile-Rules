import 'package:pointycastle/export.dart';
import 'package:dart_des/dart_des.dart';
import 'package:encrypt/encrypt.dart' as enc;

void bad(Uint8List key, Uint8List iv) {
  // ruleid: flutter-broken-cipher-class
  final a = DESEngine();

  // ruleid: flutter-broken-cipher-class
  final b = DESedeEngine();

  // ruleid: flutter-broken-cipher-class
  final c = RC4Engine();

  // ruleid: flutter-broken-cipher-class
  final d = BlowfishEngine();

  // ruleid: flutter-broken-cipher-class
  final e = DES(key: key, mode: DESMode.CBC, iv: iv);

  // ruleid: flutter-broken-cipher-class
  final f = DES3(key: key, mode: DESMode.CBC, iv: iv);

  // ruleid: flutter-broken-cipher-string
  final g = BlockCipher('DES/CBC');

  // ruleid: flutter-broken-cipher-string
  final h = StreamCipher("RC4");

  // ruleid: flutter-broken-cipher-string
  final i = BlockCipher('Blowfish/CTR');
}


void good(Uint8List key, Uint8List nonce) {
  // ok: flutter-broken-cipher-class
  final a = AESEngine();

  // ok: flutter-broken-cipher-string
  final b = BlockCipher('AES/GCM');

  // ok: flutter-broken-cipher-string
  final c = StreamCipher('ChaCha20/20');

}