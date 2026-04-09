import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:oura/core/secure_storage/secure_storage_helper.dart';

part 'on_boarding_controller.g.dart';

@Riverpod(keepAlive: true)
class OnboardingController extends _$OnboardingController {
  @override
  FutureOr<bool> build() async {
    final secureStorage = ref.watch(secureStorageHelperProvider);
    return await secureStorage.hasSeenOnboarding();
  }

  Future<void> completeOnboarding() async {
    state = const AsyncLoading<bool>().copyWithPrevious(state);
    state = await AsyncValue.guard(() async {
      final secureStorage = ref.read(secureStorageHelperProvider);
      await secureStorage.markOnboardingSeen();
      return true;
    });
  }
}
