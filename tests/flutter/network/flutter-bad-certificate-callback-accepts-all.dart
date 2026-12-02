void unsafeNetwork(dynamic client, dynamic controller) {
  // ruleid: flutter-bad-certificate-callback-accepts-all
  client.badCertificateCallback = (cert, host, port) => true;

}