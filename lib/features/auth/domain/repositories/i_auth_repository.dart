import 'package:oura/features/auth/domain/entities/auth_token.dart';

abstract class IAuthRepository {
  Future<AuthToken> login(String username, String password);
  Future<void> logout();
  Future<bool> checkAuthStatus();
}