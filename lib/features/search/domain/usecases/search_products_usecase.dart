import 'package:oura/features/search/domain/entities/product.dart';
import 'package:oura/features/search/domain/repositories/i_product_repository.dart';

class SearchProductsUseCase {
  final IProductRepository repository;
  const SearchProductsUseCase(this.repository);

  Future<List<Product>> call({required String query}) {
    return repository.searchProducts(query);
  }
}
