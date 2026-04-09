
import 'package:oura/features/cart/domain/repositories/i_cart_repository.dart';

class ClearCartUseCase {
  final ICartRepository repository;
  const ClearCartUseCase(this.repository);

  Future<void> call(int cartId) {
    return repository.clearCart(cartId);
  }
}
