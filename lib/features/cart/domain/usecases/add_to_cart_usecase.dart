import 'package:oura/features/cart/domain/repositories/i_cart_repository.dart';

class AddToCartUseCase {
  final ICartRepository repository;
  const AddToCartUseCase(this.repository);

  Future<void> call({required int userId, required int productId, required int quantity}) {
    return repository.addToCart(userId, productId, quantity);
  }
}
