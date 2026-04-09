// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'secure_storage_helper.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(secureStorage)
final secureStorageProvider = SecureStorageProvider._();

final class SecureStorageProvider
    extends
        $FunctionalProvider<
          FlutterSecureStorage,
          FlutterSecureStorage,
          FlutterSecureStorage
        >
    with $Provider<FlutterSecureStorage> {
  SecureStorageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'secureStorageProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$secureStorageHash();

  @$internal
  @override
  $ProviderElement<FlutterSecureStorage> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FlutterSecureStorage create(Ref ref) {
    return secureStorage(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FlutterSecureStorage value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FlutterSecureStorage>(value),
    );
  }
}

String _$secureStorageHash() => r'a4f75721472cf77465bf47f759c90de5ca30856e';

@ProviderFor(secureStorageHelper)
final secureStorageHelperProvider = SecureStorageHelperProvider._();

final class SecureStorageHelperProvider
    extends
        $FunctionalProvider<
          SecureStorageHelper,
          SecureStorageHelper,
          SecureStorageHelper
        >
    with $Provider<SecureStorageHelper> {
  SecureStorageHelperProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'secureStorageHelperProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$secureStorageHelperHash();

  @$internal
  @override
  $ProviderElement<SecureStorageHelper> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SecureStorageHelper create(Ref ref) {
    return secureStorageHelper(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SecureStorageHelper value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SecureStorageHelper>(value),
    );
  }
}

String _$secureStorageHelperHash() =>
    r'2c0e6f9238c4bf860ae668464499be80d831ddeb';
