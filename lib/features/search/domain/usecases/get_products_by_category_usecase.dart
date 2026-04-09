import 'package:oura/features/search/domain/entities/product.dart';
import 'package:oura/features/search/domain/repositories/i_product_repository.dart';

class GetProductsByCategoryUseCase {
  final IProductRepository repository;
  const GetProductsByCategoryUseCase(this.repository);

  Future<List<Product>> call({required String category}) {
    return repository.getProductsByCategory(category);
  }
}
