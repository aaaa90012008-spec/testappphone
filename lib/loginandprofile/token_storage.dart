import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenStorage {
  static final _storage = FlutterSecureStorage();

  static Future saveTokens(String access, String refresh) async {
    await _storage.write(key: "accessToken", value: access);
    await _storage.write(key: "refreshToken", value: refresh);
  }

  static Future<String?> getAccessToken() async {
    return await _storage.read(key: "accessToken");
  }

  static Future<String?> getRefreshToken() async {
    return await _storage.read(key: "refreshToken");
  }

  static Future logout() async {
    await _storage.deleteAll();
  }
}
