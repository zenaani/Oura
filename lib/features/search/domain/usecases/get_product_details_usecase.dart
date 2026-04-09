import 'package:oura/features/search/domain/entities/product_details.dart';
import 'package:oura/features/search/domain/repositories/i_product_repository.dart';

class GetProductDetailsUseCase {
  final IProductRepository repository;
  const GetProductDetailsUseCase(this.repository);

  Future<ProductDetailsEntity> call({required int id}) {
    return repository.getProductDetails(id);
  }
}
