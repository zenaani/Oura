import 'package:oura/features/search/domain/entities/product.dart';
import 'package:oura/features/search/domain/repositories/i_product_repository.dart';

class GetProductsUseCase {
  final IProductRepository repository;
  const GetProductsUseCase(this.repository);

  Future<List<Product>> call({int skip = 0, int limit = 30}) {
    return repository.getProducts(skip: skip, limit: limit);
  }
}