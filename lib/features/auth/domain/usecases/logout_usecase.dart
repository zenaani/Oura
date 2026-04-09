import 'package:oura/features/auth/domain/repositories/i_auth_repository.dart';

class LogoutUseCase {
  final IAuthRepository repository;
  const LogoutUseCase(this.repository);

  Future<void> call() {
    return repository.logout();
  }
}
