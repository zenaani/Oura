import 'dart:async';

import 'package:oura/core/database/database_helper.dart';
import 'package:oura/features/search/data/repositories/product_repository_impl.dart';
import 'package:oura/features/search/domain/entities/product_details.dart';
import 'package:oura/features/search/domain/usecases/get_products_usecase.dart';
import 'package:oura/features/search/domain/usecases/search_products_usecase.dart';
import 'package:oura/features/search/domain/usecases/get_products_by_category_usecase.dart';
import 'package:oura/features/search/domain/usecases/get_product_details_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/network/api_client.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/i_product_repository.dart';
import '../../data/datasources/product_remote_api.dart';

part 'product_providers.g.dart';

@riverpod
ProductRemoteApi productApi(Ref ref) {
  final client = ref.watch(apiClientProvider);
  return client.getService<ProductRemoteApi>();
}

@riverpod
IProductRepository productRepository(Ref ref) {
  final api = ref.watch(productApiProvider);
  final db = ref.watch(databaseProvider).requireValue;
  return ProductRepositoryImpl(api, db);
}

@riverpod
GetProductsUseCase getProductsUseCase(Ref ref) {
  final repo = ref.watch(productRepositoryProvider);
  return GetProductsUseCase(repo);
}

@riverpod
SearchProductsUseCase searchProductsUseCase(Ref ref) {
  final repo = ref.watch(productRepositoryProvider);
  return SearchProductsUseCase(repo);
}

@riverpod
GetProductsByCategoryUseCase getProductsByCategoryUseCase(Ref ref) {
  final repo = ref.watch(productRepositoryProvider);
  return GetProductsByCategoryUseCase(repo);
}

@riverpod
GetProductDetailsUseCase getProductDetailsUseCase(Ref ref) {
  final repo = ref.watch(productRepositoryProvider);
  return GetProductDetailsUseCase(repo);
}

@riverpod
class SelectedCategory extends _$SelectedCategory {
  @override
  String build() => '';

  void setCategory(String slug) {
    state = slug;
  }
}

@riverpod
Future<List<Product>> filteredProducts(Ref ref) async {
  final category = ref.watch(selectedCategoryProvider);

  if (category.isEmpty) {
    final getProducts = ref.watch(getProductsUseCaseProvider);
    return await getProducts();
  } else {
    final getByCategory = ref.watch(getProductsByCategoryUseCaseProvider);
    return await getByCategory(category: category);
  }
}

@riverpod
Future<ProductDetailsEntity> getProductDetails(Ref ref, int id) async {
  final getDetails = ref.watch(getProductDetailsUseCaseProvider);
  return await getDetails(id: id);
}

@riverpod
class HomeProductsController extends _$HomeProductsController {
  Timer? _debounceTimer;
  int _currentSkip = 0;
  int _limit = 30;
  bool _hasReachedMax = false;
  bool _isFetchingMore = false;
  String _currentQuery = '';

  int get limit => _limit;

  @override
  FutureOr<List<Product>> build() async {
    ref.onDispose(() => _debounceTimer?.cancel());
    return await _fetchInitialProducts();
  }

  Future<void> updateLimit(int newLimit) async {
    if (_limit == newLimit) return;
    _limit = newLimit;
    _currentQuery = '';
    _debounceTimer?.cancel();

    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _fetchInitialProducts());
  }

  Future<List<Product>> _fetchInitialProducts() async {
    final getProducts = ref.watch(getProductsUseCaseProvider);
    _currentSkip = 0;
    _hasReachedMax = false;

    final products = await getProducts(skip: _currentSkip, limit: _limit);
    if (products.length < _limit) {
      _hasReachedMax = true;
    }
    return products;
  }

  void search(String query) {
    _currentQuery = query;
    _debounceTimer?.cancel();

    _debounceTimer = Timer(const Duration(milliseconds: 500), () async {
      state = const AsyncLoading();

      state = await AsyncValue.guard(() async {
        if (query.trim().isEmpty) {
          return await _fetchInitialProducts();
        } else {
          final searchProducts = ref.read(searchProductsUseCaseProvider);
          _hasReachedMax = true;
          return await searchProducts(query: query.trim());
        }
      });
    });
  }

  Future<void> loadMore() async {
    if (_isFetchingMore || _hasReachedMax || !state.hasValue) return;
    if (_currentQuery.trim().isNotEmpty) return;

    _isFetchingMore = true;
    _currentSkip += _limit;

    try {
      final getProducts = ref.read(getProductsUseCaseProvider);
      final newProducts = await getProducts(skip: _currentSkip, limit: _limit);

      if (newProducts.isEmpty || newProducts.length < _limit) {
        _hasReachedMax = true;
      }

      state = AsyncData([...state.value!, ...newProducts]);
    } catch (e) {
      _currentSkip -= _limit;
    } finally {
      _isFetchingMore = false;
    }
  }
}
