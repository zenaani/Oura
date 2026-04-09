import 'package:oura/features/cart/domain/repositories/i_cart_repository.dart';

class UpdateCartQuantityUseCase {
  final ICartRepository repository;
  const UpdateCartQuantityUseCase(this.repository);

  Future<void> call({required int cartId, required int productId, required int quantity}) {
    return repository.updateQuantity(cartId, productId, quantity);
  }
}
