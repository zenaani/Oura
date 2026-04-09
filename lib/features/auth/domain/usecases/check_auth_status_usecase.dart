import 'package:oura/features/auth/domain/repositories/i_auth_repository.dart';

class CheckAuthStatusUseCase {
  final IAuthRepository repository;
  const CheckAuthStatusUseCase(this.repository);

  Future<bool> call() {
    return repository.checkAuthStatus();
  }
}
