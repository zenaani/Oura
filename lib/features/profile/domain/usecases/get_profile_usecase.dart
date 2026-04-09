import 'package:oura/features/profile/domain/entities/profile_entity.dart';
import 'package:oura/features/profile/domain/repositories/i_profile_repository.dart';

class GetProfileUseCase {
  final IProfileRepository repository;
  const GetProfileUseCase(this.repository);

  Future<ProfileEntity> call() {
    return repository.getProfile();
  }
}
