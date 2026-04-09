import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:oura/core/database/database_helper.dart';
import 'package:oura/features/auth/presentation/providers/auth_controller.dart';
import 'package:oura/features/auth/presentation/providers/on_boarding_controller.dart';
import 'package:oura/shared/widgets/organisms/app_navigation_shell.dart';
import 'package:oura/features/cart/presentation/pages/cart_page.dart';
import 'package:oura/features/home/presentation/pages/home_page.dart';
import 'package:oura/features/auth/presentation/pages/on_boarding_page.dart';
import 'package:oura/features/cart/presentation/pages/payment_page.dart';
import 'package:oura/features/profile/presentation/pages/profile_page.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:oura/features/search/presentation/pages/search_page.dart';
import 'package:oura/features/auth/presentation/pages/login_page.dart';
import 'package:oura/features/auth/presentation/pages/splash_page.dart';
import 'package:oura/features/search/presentation/pages/product_details_page.dart';
part 'app_router.g.dart';


final _rootNavigatorKey = GlobalKey<NavigatorState>();

@riverpod
GoRouter router(Ref ref) {
  final authStateNotifier = ValueNotifier<AsyncValue<bool>>(const AsyncLoading());
  final onboardingNotifier = ValueNotifier<AsyncValue<bool>>(const AsyncLoading());
  final databaseNotifier = ValueNotifier<AsyncValue>(const AsyncLoading());

  ref.listen(authControllerProvider, (_, next) {
    authStateNotifier.value = next;
  });
  
  ref.listen(onboardingControllerProvider, (_, next) {
    onboardingNotifier.value = next;
  });

  ref.listen(databaseProvider, (_, next) {
    databaseNotifier.value = next;
  });

  return GoRouter(
    initialLocation: '/splash',
    navigatorKey: _rootNavigatorKey,

    refreshListenable: Listenable.merge([authStateNotifier, onboardingNotifier, databaseNotifier]),

    redirect: (context, state) {
      final authState = authStateNotifier.value;
      final onboardingState = onboardingNotifier.value;
      final databaseState = databaseNotifier.value;


      if (authState.isLoading || onboardingState.isLoading || databaseState.isLoading) return null;

      final isAuthenticated = authState.value ?? false;
      final hasSeenOnboarding = onboardingState.value ?? false;
      
      final isGoingToLogin = state.uri.toString() == '/login';
      final isSplash = state.uri.toString() == '/splash';
      final isGoingToOnboarding = state.uri.toString() == '/onboarding';


      if (!hasSeenOnboarding) {
        return isGoingToOnboarding ? null : '/onboarding';
      }


      if (!isAuthenticated) {
        return isGoingToLogin ? null : '/login';
      }


      if (isAuthenticated && (isGoingToLogin || isSplash || isGoingToOnboarding)) {
        return '/explore';
      }

      return null;
    },

    routes: [
      GoRoute(
        path: '/onboarding',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: '/splash',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: '/login',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const LoginPage(),
      ),


      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {

          return AppNavigationShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/explore',
                builder: (context, state) => const CategoryPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/categories',
                builder: (context, state) => const HomePage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/cart',
                builder: (context, state) => const CartPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const ProfilePage(),
              ),
            ],
          ),
        ],
      ),


      GoRoute(
        path: '/product/:id',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final id = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
          return ProductDetailsPage(productId: id);
        },
      ),
      GoRoute(
        path: '/payment',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const PaymentPage(),
      ),
    ],
  );
}
