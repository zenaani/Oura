import '../entities/cart_entity.dart';

abstract class ICartRepository {
  Future<CartEntity> getCartByUserId(int userId);
  Future<void> addToCart(int userId, int productId, int quantity);
  Future<void> updateQuantity(int cartId, int productId, int quantity);
  Future<void> clearCart(int cartId);
}