import 'package:oura/core/secure_storage/secure_storage_helper.dart';
import 'package:oura/core/network/api_client.dart';
import 'package:oura/features/auth/data/datasources/auth_remote_api.dart';
import 'package:oura/features/auth/data/respositories/auth_repository_impl.dart';
import 'package:oura/features/auth/domain/repositories/i_auth_repository.dart';
import 'package:oura/features/auth/domain/usecases/login_usecase.dart';
import 'package:oura/features/auth/domain/usecases/logout_usecase.dart';
import 'package:oura/features/auth/domain/usecases/check_auth_status_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_providers.g.dart';

@riverpod
AuthRemoteApi authRemoteApi(Ref ref) {
  final client = ref.watch(apiClientProvider);
  return client.getService<AuthRemoteApi>();
}

@riverpod
IAuthRepository authRepository(Ref ref) {
  final api = ref.watch(authRemoteApiProvider);
  final secureStorage = ref.watch(secureStorageHelperProvider);
  return AuthRepositoryImpl(api, secureStorage);
}

@riverpod
LoginUseCase loginUseCase(Ref ref) {
  final repo = ref.watch(authRepositoryProvider);
  return LoginUseCase(repo);
}

@riverpod
LogoutUseCase logoutUseCase(Ref ref) {
  final repo = ref.watch(authRepositoryProvider);
  return LogoutUseCase(repo);
}

@riverpod
CheckAuthStatusUseCase checkAuthStatusUseCase(Ref ref) {
  final repo = ref.watch(authRepositoryProvider);
  return CheckAuthStatusUseCase(repo);
}
