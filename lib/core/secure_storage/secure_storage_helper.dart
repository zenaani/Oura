import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'secure_storage_helper.g.dart';

@Riverpod(keepAlive: true)
FlutterSecureStorage secureStorage(Ref ref) {
  return const FlutterSecureStorage();
}

class SecureStorageHelper {
  static const _accessTokenKey = 'access_token';
  static const _refreshTokenKey = 'refresh_token';
  static const _onboardingKey = 'has_seen_onboarding';
  final FlutterSecureStorage _storage;

  SecureStorageHelper(this._storage);

  Future<void> saveTokens({required String accessToken, required String refreshToken}) async {
    await _storage.write(key: _accessTokenKey, value: accessToken);
    await _storage.write(key: _refreshTokenKey, value: refreshToken);
  }
  Future<String?> getAccessToken() async => await _storage.read(key: _accessTokenKey);
  
  Future<String?> getRefreshToken() async => await _storage.read(key: _refreshTokenKey);

  Future<void> markOnboardingSeen() async {
    await _storage.write(key: _onboardingKey, value: 'true');
  }

  Future<bool> hasSeenOnboarding() async {
    final value = await _storage.read(key: _onboardingKey);
    return value == 'true';
  }

  Future<void> deleteTokens() async {
    await _storage.delete(key: _accessTokenKey);
    await _storage.delete(key: _refreshTokenKey);
  }
  
}

@Riverpod(keepAlive: true)
SecureStorageHelper secureStorageHelper(Ref ref) {
  return SecureStorageHelper(ref.watch(secureStorageProvider));
}