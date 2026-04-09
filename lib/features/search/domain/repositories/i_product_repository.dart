import 'package:oura/features/search/domain/entities/product.dart';
import 'package:oura/features/search/domain/entities/product_details.dart';

abstract class IProductRepository {
  Future<List<Product>> getProducts({int skip = 0, int limit = 30});
  Future<List<Product>> searchProducts(String query);
  Future<List<Product>> getProductsByCategory(String category);
  Future<ProductDetailsEntity> getProductDetails(int id);
  
}