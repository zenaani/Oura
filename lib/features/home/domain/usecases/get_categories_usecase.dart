import 'package:oura/features/home/domain/entities/category.dart';
import 'package:oura/features/home/domain/repositories/i_category_repository.dart';

class GetCategoriesUseCase {
  final ICategoryRepository repository;
  const GetCategoriesUseCase(this.repository);

  Future<List<Category>> call() {
    return repository.getCategories();
  }
}
