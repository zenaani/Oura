// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(cartApi)
final cartApiProvider = CartApiProvider._();

final class CartApiProvider
    extends $FunctionalProvider<CartRemoteApi, CartRemoteApi, CartRemoteApi>
    with $Provider<CartRemoteApi> {
  CartApiProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cartApiProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cartApiHash();

  @$internal
  @override
  $ProviderElement<CartRemoteApi> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CartRemoteApi create(Ref ref) {
    return cartApi(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CartRemoteApi value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CartRemoteApi>(value),
    );
  }
}

String _$cartApiHash() => r'd68cf5d0c0c48b2c7eb71c07a9dcc30cef2cc0e9';

@ProviderFor(cartRepository)
final cartRepositoryProvider = CartRepositoryProvider._();

final class CartRepositoryProvider
    extends
        $FunctionalProvider<ICartRepository, ICartRepository, ICartRepository>
    with $Provider<ICartRepository> {
  CartRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cartRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cartRepositoryHash();

  @$internal
  @override
  $ProviderElement<ICartRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ICartRepository create(Ref ref) {
    return cartRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ICartRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ICartRepository>(value),
    );
  }
}

String _$cartRepositoryHash() => r'099f209759f34f9dac16e82d4d6c0ccbfd67821e';

@ProviderFor(CartController)
final cartControllerProvider = CartControllerProvider._();

final class CartControllerProvider
    extends $AsyncNotifierProvider<CartController, CartEntity> {
  CartControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cartControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cartControllerHash();

  @$internal
  @override
  CartController create() => CartController();
}

String _$cartControllerHash() => r'b8dabd8b1ce640afa3473ccaa5a514a77ab4458b';

abstract class _$CartController extends $AsyncNotifier<CartEntity> {
  FutureOr<CartEntity> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<CartEntity>, CartEntity>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<CartEntity>, CartEntity>,
              AsyncValue<CartEntity>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
