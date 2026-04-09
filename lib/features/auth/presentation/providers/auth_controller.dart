import 'package:oura/features/auth/presentation/providers/auth_providers.dart';
import 'package:oura/features/cart/presentation/providers/cart_providers.dart';
import 'package:oura/features/profile/presentation/providers/profile_providers.dart';
import 'package:oura/core/database/database_helper.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_controller.g.dart';

@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  @override
  FutureOr<bool> build() async {
    final checkAuthStatus = ref.watch(checkAuthStatusUseCaseProvider);

    await Future.delayed(const Duration(milliseconds: 1500));

    return await checkAuthStatus();
  }

  Future<void> login(String username, String password) async {
    state = const AsyncLoading<bool>().copyWithPrevious(state);

    state = await AsyncValue.guard(() async {
      final loginUseCase = ref.read(loginUseCaseProvider);
      await loginUseCase(username: username, password: password);
      return true;
    });
  }

  Future<void> logout() async {
    state = const AsyncLoading<bool>().copyWithPrevious(state);

    state = await AsyncValue.guard(() async {
      final logoutUseCase = ref.read(logoutUseCaseProvider);
      await logoutUseCase();

      final db = await ref.read(databaseProvider.future);
      await db.delete('cart_cache');

      ref.invalidate(cartControllerProvider);
      ref.invalidate(getProfileProvider);

      return false;
    });
  }
}