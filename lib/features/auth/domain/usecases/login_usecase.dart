import 'package:oura/features/auth/domain/entities/auth_token.dart';
import 'package:oura/features/auth/domain/repositories/i_auth_repository.dart';

class LoginUseCase {
  final IAuthRepository repository;
  const LoginUseCase(this.repository);

  Future<AuthToken> call({required String username, required String password}) {
    return repository.login(username, password);
  }
}