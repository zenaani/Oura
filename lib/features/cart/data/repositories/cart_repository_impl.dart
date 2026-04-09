import 'dart:convert';
import 'package:sqflite/sqflite.dart';

import '../../domain/repositories/i_cart_repository.dart';
import '../../domain/entities/cart_entity.dart';
import '../datasources/cart_remote_api.dart';
import '../models/cart_model.dart';

class CartRepositoryImpl implements ICartRepository {
  final CartRemoteApi remoteApi;
  final Database database;

  CartRepositoryImpl(this.remoteApi, this.database);

  @override
  Future<CartEntity> getCartByUserId(int userId) async {
    try {
      final response = await remoteApi.fetchUserCart(userId);
      
      if (response.isSuccessful && response.body != null) {
        final List<dynamic> data = response.body['carts'];
        
        if (data.isEmpty) {

          await database.delete('cart_cache', where: 'userId = ?', whereArgs: [userId]);
          return const CartEntity(id: 0, products: [], total: 0, totalQuantity: 0);
        }
        
        final model = CartModel.fromJson(data.first as Map<String, dynamic>);
        

        await database.insert(
          'cart_cache',
          {
            'userId': userId,
            'cart_data': jsonEncode(model.toJson()),
          },
          conflictAlgorithm: ConflictAlgorithm.replace,
        );

        return model.toEntity();
      } else {
        throw Exception('Failed to fetch cart: ${response.statusCode}');
      }
    } catch (e) {
      print('Network failed, attempting to load cart from cache: $e');
    }


    try {
      final localData = await database.query(
        'cart_cache',
        where: 'userId = ?',
        whereArgs: [userId],
      );

      if (localData.isNotEmpty) {

        final cartDataStr = localData.first['cart_data'] as String;
        final model = CartModel.fromJson(jsonDecode(cartDataStr));
        return model.toEntity();
      }
    } catch (e) {
      print('Cache read failed: $e');
    }


    return const CartEntity(id: 0, products: [], total: 0, totalQuantity: 0);
  }

  @override
  Future<void> addToCart(int userId, int productId, int quantity) async {
    try {
      final body = {
        'userId': userId,
        'products': [ {'id': productId, 'quantity': quantity} ]
      };
      
      final response = await remoteApi.addToCart(body);
      
      if (!response.isSuccessful) {
        throw Exception('Failed to add to remote cart: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error while adding to cart: $e');
    }
  }

  @override
  Future<void> updateQuantity(int cartId, int productId, int quantity) async {
    try {
      final body = {
        'merge': true, 
        'products': [ {'id': productId, 'quantity': quantity} ]
      };
      
      final response = await remoteApi.updateCartQuantity(cartId, body);
      
      if (!response.isSuccessful) {
        throw Exception('Failed to update remote cart: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error while updating cart: $e');
    }
  }

  @override
  Future<void> clearCart(int cartId) async {
    try {
      final response = await remoteApi.deleteCart(cartId);
      
      if (response.isSuccessful) {

        await database.delete('cart_cache');
      } else {
        throw Exception('Failed to clear remote cart: ${response.statusCode}');
      }
    } catch (e) {

      await database.delete('cart_cache');
      throw Exception('Network error while clearing cart: $e');
    }
  }
}