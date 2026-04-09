import 'package:oura/core/database/database_helper.dart';
import 'package:oura/features/home/data/repositories/category_repository_impl.dart';
import 'package:oura/features/home/domain/usecases/get_categories_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/network/api_client.dart';
import '../../domain/entities/category.dart';
import '../../domain/repositories/i_category_repository.dart';
import '../../data/datasources/category_remote_api.dart';

part 'category_providers.g.dart';

@riverpod
CategoryRemoteApi categoryApi(Ref ref) {
  final client = ref.watch(apiClientProvider);
  return client.getService<CategoryRemoteApi>();
}

@riverpod
ICategoryRepository categoryRepository(Ref ref) {
  final api = ref.watch(categoryApiProvider);
  final db = ref.watch(databaseProvider).requireValue;
  return CategoryRepositoryImpl(api, db);
}

@riverpod
GetCategoriesUseCase getCategoriesUseCase(Ref ref) {
  final repo = ref.watch(categoryRepositoryProvider);
  return GetCategoriesUseCase(repo);
}

@riverpod
Future<List<Category>> getCategories(Ref ref) async {
  final getCategories = ref.watch(getCategoriesUseCaseProvider);
  return await getCategories();
}