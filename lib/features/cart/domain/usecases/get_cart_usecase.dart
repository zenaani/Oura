import 'package:oura/features/cart/domain/entities/cart_entity.dart';
import 'package:oura/features/cart/domain/repositories/i_cart_repository.dart';

class GetCartUseCase {
  final ICartRepository repository;
  const GetCartUseCase(this.repository);

  Future<CartEntity> call(int userId) {
    return repository.getCartByUserId(userId);
  }
}
