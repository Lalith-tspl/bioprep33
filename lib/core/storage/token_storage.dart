import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenStorage {
  static const _storage = FlutterSecureStorage();

  static const _accessToken = 'access_token';
  static const _refreshToken = 'refresh_token';

  static Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await _storage.write(key: _accessToken, value: accessToken);
    await _storage.write(key: _refreshToken, value: refreshToken);
  }

  static Future<String?> getAccessToken() =>
      _storage.read(key: _accessToken);

  static Future<String?> getRefreshToken() =>
      _storage.read(key: _refreshToken);

  static Future<void> clear() => _storage.deleteAll();
}
