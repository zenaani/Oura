import 'package:oura/core/database/database_helper.dart';
import 'package:oura/core/secure_storage/secure_storage_helper.dart';
import 'package:oura/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:oura/features/profile/domain/usecases/get_profile_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/api_client.dart';
import '../../domain/entities/profile_entity.dart';
import '../../domain/repositories/i_profile_repository.dart';
import '../../data/datasources/profile_remote_api.dart';

part 'profile_providers.g.dart';

@riverpod
ProfileRemoteApi profileApi(Ref ref) {
  final client = ref.watch(apiClientProvider);
  return client.getService<ProfileRemoteApi>();
}


@riverpod
IProfileRepository profileRepository(Ref ref) {
  final api = ref.watch(profileApiProvider);
  final secureStorageHelper = ref.watch(secureStorageHelperProvider);
  final database = ref.watch(databaseProvider).requireValue;
  return ProfileRepositoryImpl(api, secureStorageHelper, database);
}

@riverpod
GetProfileUseCase getProfileUseCase(Ref ref) {
  final repo = ref.watch(profileRepositoryProvider);
  return GetProfileUseCase(repo);
}

@riverpod
Future<ProfileEntity> getProfile(Ref ref) async {
  final getProfile = ref.watch(getProfileUseCaseProvider);
  return await getProfile();
}