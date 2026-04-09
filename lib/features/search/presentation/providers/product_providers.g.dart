// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(productApi)
final productApiProvider = ProductApiProvider._();

final class ProductApiProvider
    extends
        $FunctionalProvider<
          ProductRemoteApi,
          ProductRemoteApi,
          ProductRemoteApi
        >
    with $Provider<ProductRemoteApi> {
  ProductApiProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productApiProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$productApiHash();

  @$internal
  @override
  $ProviderElement<ProductRemoteApi> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ProductRemoteApi create(Ref ref) {
    return productApi(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProductRemoteApi value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProductRemoteApi>(value),
    );
  }
}

String _$productApiHash() => r'aafde6518cb812330dd6bee86055fb88044839a8';

@ProviderFor(productRepository)
final productRepositoryProvider = ProductRepositoryProvider._();

final class ProductRepositoryProvider
    extends
        $FunctionalProvider<
          IProductRepository,
          IProductRepository,
          IProductRepository
        >
    with $Provider<IProductRepository> {
  ProductRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$productRepositoryHash();

  @$internal
  @override
  $ProviderElement<IProductRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  IProductRepository create(Ref ref) {
    return productRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IProductRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IProductRepository>(value),
    );
  }
}

String _$productRepositoryHash() => r'a951e57abdb4cd3bd2beeb9927cd71183069657e';

@ProviderFor(getProductsUseCase)
final getProductsUseCaseProvider = GetProductsUseCaseProvider._();

final class GetProductsUseCaseProvider
    extends
        $FunctionalProvider<
          GetProductsUseCase,
          GetProductsUseCase,
          GetProductsUseCase
        >
    with $Provider<GetProductsUseCase> {
  GetProductsUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getProductsUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getProductsUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetProductsUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetProductsUseCase create(Ref ref) {
    return getProductsUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetProductsUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetProductsUseCase>(value),
    );
  }
}

String _$getProductsUseCaseHash() =>
    r'cc48b3b8f09db7fde4e1f5b6e7caaf1bbaf8be90';

@ProviderFor(searchProductsUseCase)
final searchProductsUseCaseProvider = SearchProductsUseCaseProvider._();

final class SearchProductsUseCaseProvider
    extends
        $FunctionalProvider<
          SearchProductsUseCase,
          SearchProductsUseCase,
          SearchProductsUseCase
        >
    with $Provider<SearchProductsUseCase> {
  SearchProductsUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'searchProductsUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$searchProductsUseCaseHash();

  @$internal
  @override
  $ProviderElement<SearchProductsUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SearchProductsUseCase create(Ref ref) {
    return searchProductsUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SearchProductsUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SearchProductsUseCase>(value),
    );
  }
}

String _$searchProductsUseCaseHash() =>
    r'507df6150e271f91280e5c0cb550191298b0da18';

@ProviderFor(getProductsByCategoryUseCase)
final getProductsByCategoryUseCaseProvider =
    GetProductsByCategoryUseCaseProvider._();

final class GetProductsByCategoryUseCaseProvider
    extends
        $FunctionalProvider<
          GetProductsByCategoryUseCase,
          GetProductsByCategoryUseCase,
          GetProductsByCategoryUseCase
        >
    with $Provider<GetProductsByCategoryUseCase> {
  GetProductsByCategoryUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getProductsByCategoryUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getProductsByCategoryUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetProductsByCategoryUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetProductsByCategoryUseCase create(Ref ref) {
    return getProductsByCategoryUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetProductsByCategoryUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetProductsByCategoryUseCase>(value),
    );
  }
}

String _$getProductsByCategoryUseCaseHash() =>
    r'3cd10a5dd93d3de067f1c36a4ae791eb3134d80a';

@ProviderFor(getProductDetailsUseCase)
final getProductDetailsUseCaseProvider = GetProductDetailsUseCaseProvider._();

final class GetProductDetailsUseCaseProvider
    extends
        $FunctionalProvider<
          GetProductDetailsUseCase,
          GetProductDetailsUseCase,
          GetProductDetailsUseCase
        >
    with $Provider<GetProductDetailsUseCase> {
  GetProductDetailsUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getProductDetailsUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getProductDetailsUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetProductDetailsUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetProductDetailsUseCase create(Ref ref) {
    return getProductDetailsUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetProductDetailsUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetProductDetailsUseCase>(value),
    );
  }
}

String _$getProductDetailsUseCaseHash() =>
    r'e5fc41237c6c72af4961467008332dfc7f6861a4';

@ProviderFor(SelectedCategory)
final selectedCategoryProvider = SelectedCategoryProvider._();

final class SelectedCategoryProvider
    extends $NotifierProvider<SelectedCategory, String> {
  SelectedCategoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedCategoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedCategoryHash();

  @$internal
  @override
  SelectedCategory create() => SelectedCategory();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$selectedCategoryHash() => r'8a4451629d067c6db826dff6965f59187169d278';

abstract class _$SelectedCategory extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(filteredProducts)
final filteredProductsProvider = FilteredProductsProvider._();

final class FilteredProductsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Product>>,
          List<Product>,
          FutureOr<List<Product>>
        >
    with $FutureModifier<List<Product>>, $FutureProvider<List<Product>> {
  FilteredProductsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'filteredProductsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$filteredProductsHash();

  @$internal
  @override
  $FutureProviderElement<List<Product>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Product>> create(Ref ref) {
    return filteredProducts(ref);
  }
}

String _$filteredProductsHash() => r'773474a7ac4908c4ecce66362f22a1d80b5870ea';

@ProviderFor(getProductDetails)
final getProductDetailsProvider = GetProductDetailsFamily._();

final class GetProductDetailsProvider
    extends
        $FunctionalProvider<
          AsyncValue<ProductDetailsEntity>,
          ProductDetailsEntity,
          FutureOr<ProductDetailsEntity>
        >
    with
        $FutureModifier<ProductDetailsEntity>,
        $FutureProvider<ProductDetailsEntity> {
  GetProductDetailsProvider._({
    required GetProductDetailsFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'getProductDetailsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$getProductDetailsHash();

  @override
  String toString() {
    return r'getProductDetailsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<ProductDetailsEntity> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ProductDetailsEntity> create(Ref ref) {
    final argument = this.argument as int;
    return getProductDetails(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is GetProductDetailsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$getProductDetailsHash() => r'37eb0b690609ae9ff34090058ea6e851477d29ba';

final class GetProductDetailsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<ProductDetailsEntity>, int> {
  GetProductDetailsFamily._()
    : super(
        retry: null,
        name: r'getProductDetailsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  GetProductDetailsProvider call(int id) =>
      GetProductDetailsProvider._(argument: id, from: this);

  @override
  String toString() => r'getProductDetailsProvider';
}

@ProviderFor(HomeProductsController)
final homeProductsControllerProvider = HomeProductsControllerProvider._();

final class HomeProductsControllerProvider
    extends $AsyncNotifierProvider<HomeProductsController, List<Product>> {
  HomeProductsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeProductsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeProductsControllerHash();

  @$internal
  @override
  HomeProductsController create() => HomeProductsController();
}

String _$homeProductsControllerHash() =>
    r'f12af413e8d79842a39356b927e7525b0869c2fb';

abstract class _$HomeProductsController extends $AsyncNotifier<List<Product>> {
  FutureOr<List<Product>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Product>>, List<Product>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Product>>, List<Product>>,
              AsyncValue<List<Product>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
