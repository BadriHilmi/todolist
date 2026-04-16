import 'package:flutter_secure_storage/flutter_secure_storage.dart';

 const storage = FlutterSecureStorage();

Future<void> saveToken(String token) async {
  await storage.write(key: 'jwt_token', value: token);
}

Future<void> deleteToken() async {
  await storage.deleteAll();
}

Future<String?> readToken() async {
  return await storage.read(key: 'jwt_token');
}

