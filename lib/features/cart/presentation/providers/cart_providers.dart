import 'dart:async';
import 'dart:convert';
import 'package:oura/core/database/database_helper.dart';
import 'package:oura/features/cart/data/repositories/cart_repository_impl.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sqflite/sqflite.dart';

import '../../../../core/network/api_client.dart';
import '../../domain/entities/cart_entity.dart';
import '../../domain/repositories/i_cart_repository.dart';
import '../../data/datasources/cart_remote_api.dart';

part 'cart_providers.g.dart';

@riverpod
CartRemoteApi cartApi(Ref ref) {
  final client = ref.watch(apiClientProvider);
  return client.getService<CartRemoteApi>();
}

@riverpod
ICartRepository cartRepository(Ref ref) {
  final api = ref.watch(cartApiProvider);
  final db = ref.watch(databaseProvider).requireValue;
  return CartRepositoryImpl(api, db);
}

@riverpod
class CartController extends _$CartController {
  final int _testUserId = 1;

  @override
  FutureOr<CartEntity> build() async {
    return await _loadLocalCart();
  }

  Future<CartEntity> _loadLocalCart() async {
    final db = ref.read(databaseProvider).requireValue;

    try {
      final localData = await db.query(
        'cart_cache',
        where: 'userId = ?',
        whereArgs: [_testUserId],
      );

      if (localData.isNotEmpty) {
        final cartDataStr = localData.first['cart_data'] as String;
        final map = jsonDecode(cartDataStr) as Map<String, dynamic>;

        final products = (map['products'] as List)
            .map(
              (p) => CartItemEntity(
                id: p['id'],
                title: p['title'],
                price: (p['price'] as num).toDouble(),
                quantity: p['quantity'],
                total: (p['total'] as num).toDouble(),
                thumbnail: p['thumbnail'],
              ),
            )
            .toList();

        return CartEntity(
          id: map['id'],
          products: products,
          total: (map['total'] as num).toDouble(),
          totalQuantity: map['totalQuantity'],
        );
      }
    } catch (e) {}

    return const CartEntity(id: 0, products: [], total: 0, totalQuantity: 0);
  }

  Future<void> _saveLocalCart(CartEntity cart) async {
    final db = ref.read(databaseProvider).requireValue;

    final cartJson = {
      'id': cart.id,
      'products': cart.products
          .map(
            (p) => {
              'id': p.id,
              'title': p.title,
              'price': p.price,
              'quantity': p.quantity,
              'total': p.total,
              'thumbnail': p.thumbnail,
            },
          )
          .toList(),
      'total': cart.total,
      'totalQuantity': cart.totalQuantity,
    };

    await db.insert('cart_cache', {
      'userId': _testUserId,
      'cart_data': jsonEncode(cartJson),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> addToCart(CartItemEntity newItem) async {
    final currentCart = await future;
    final previousState = state;

    final existingItemIndex = currentCart.products.indexWhere(
      (p) => p.id == newItem.id,
    );

    List<CartItemEntity> updatedProducts;

    if (existingItemIndex >= 0) {
      final existingItem = currentCart.products[existingItemIndex];
      final updatedItem = existingItem.copyWith(
        quantity: existingItem.quantity + newItem.quantity,
        total: existingItem.total + newItem.total,
      );
      updatedProducts = List.from(currentCart.products)
        ..[existingItemIndex] = updatedItem;
    } else {
      updatedProducts = List.from(currentCart.products)..add(newItem);
    }

    final newTotal = updatedProducts.fold(0.0, (sum, item) => sum + item.total);
    final newTotalQuantity = updatedProducts.fold(
      0,
      (sum, item) => sum + item.quantity,
    );

    final updatedState = currentCart.copyWith(
      products: updatedProducts,
      total: newTotal,
      totalQuantity: newTotalQuantity,
    );
    state = AsyncData(updatedState);

    try {
      await _saveLocalCart(updatedState);
    } catch (e) {
      state = previousState;
    }
  }

  Future<void> updateQuantity(int productId, int newQuantity) async {
    final currentCart = await future;

    if (newQuantity <= 0) {
      return removeItem(productId);
    }

    final updatedProducts = currentCart.products.map((item) {
      if (item.id == productId) {
        return item.copyWith(
          quantity: newQuantity,
          total: item.price * newQuantity,
        );
      }
      return item;
    }).toList();

    final newTotal = updatedProducts.fold(0.0, (sum, item) => sum + item.total);
    final newTotalQuantity = updatedProducts.fold(
      0,
      (sum, item) => sum + item.quantity,
    );

    final updatedState = currentCart.copyWith(
      products: updatedProducts,
      total: newTotal,
      totalQuantity: newTotalQuantity,
    );
    state = AsyncData(updatedState);

    try {
      await _saveLocalCart(updatedState);
    } catch (e) {}
  }

  Future<void> removeItem(int productId) async {
    final currentCart = await future;
    
    final updatedProducts = currentCart.products
        .where((item) => item.id != productId)
        .toList();

    final newTotal = updatedProducts.fold(0.0, (sum, item) => sum + item.total);
    final newTotalQuantity = updatedProducts.fold(
      0,
      (sum, item) => sum + item.quantity,
    );

    final updatedState = currentCart.copyWith(
      products: updatedProducts,
      total: newTotal,
      totalQuantity: newTotalQuantity,
    );
    state = AsyncData(updatedState);

    try {
      await _saveLocalCart(updatedState);
    } catch (e) {}
  }

  Future<void> clearCart() async {
    final currentCart = await future;

    final updatedState = currentCart.copyWith(
      products: [],
      total: 0.0,
      totalQuantity: 0,
    );
    state = AsyncData(updatedState);

    try {
      final db = ref.read(databaseProvider).requireValue;
      await db.delete(
        'cart_cache',
        where: 'userId = ?',
        whereArgs: [_testUserId],
      );
    } catch (e) {}
  }
}
