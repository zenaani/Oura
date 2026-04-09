import 'dart:io';

import 'package:oura/core/errors/auth_exception.dart';
import 'package:oura/core/secure_storage/secure_storage_helper.dart';
import 'package:oura/features/auth/data/datasources/auth_remote_api.dart';
import 'package:oura/features/auth/data/models/auth_model.dart';
import 'package:oura/features/auth/domain/entities/auth_token.dart';
import 'package:oura/features/auth/domain/repositories/i_auth_repository.dart';


class AuthRepositoryImpl implements IAuthRepository {
  final AuthRemoteApi remoteApi;
  final SecureStorageHelper secureStorage;
  const AuthRepositoryImpl(this.remoteApi, this.secureStorage);

  @override
  Future<AuthToken> login(String username, String password) async {
    try {
      final response = await remoteApi.login({'username': username, 'password': password});
      if(response.isSuccessful && response.body != null) {
        final model = AuthModel.fromJson(response.body as Map<String, dynamic>);
        await secureStorage.saveTokens(accessToken: model.accessToken, refreshToken: model.refreshToken);
        return model.toEntity();
      } else {

        throw AuthException('Invalid username or password.');
      }
    } on SocketException {
      throw AuthException('Network error. Please check your connection and try again.');
    } catch (e) {

      if (e is AuthException) rethrow;
      throw AuthException('An error occurred during login: $e');
    }
  }

  @override
  Future<void> logout() async {
    try {
      await secureStorage.deleteTokens();
    } catch (e) {
      throw AuthException('Failed to securely log out. Please try again.');
    }
  }
  

  @override
  Future<bool> checkAuthStatus() async {
    try {
      final token = await secureStorage.getRefreshToken();
      return token != null;
    } catch (e) {

      return false;
    }
  }
}