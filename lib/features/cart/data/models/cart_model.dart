import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/cart_entity.dart';

part 'cart_model.freezed.dart';
part 'cart_model.g.dart';

@freezed
abstract class CartItemModel with _$CartItemModel {
  const factory CartItemModel({
    required int id,
    required String title,
    required double price,
    required int quantity,
    required double total,
    required String thumbnail,
  }) = _CartItemModel;

  factory CartItemModel.fromJson(Map<String, dynamic> json) => _$CartItemModelFromJson(json);
}

@freezed
abstract class CartModel with _$CartModel {
  const factory CartModel({
    required int id,
    required List<CartItemModel> products,
    required double total,
    required int totalQuantity,
  }) = _CartModel;

  factory CartModel.fromJson(Map<String, dynamic> json) => _$CartModelFromJson(json);
}

@freezed
abstract class CartResponseModel with _$CartResponseModel {
  const factory CartResponseModel({
    required List<CartModel> carts,
  }) = _CartResponseModel;

  factory CartResponseModel.fromJson(Map<String, dynamic> json) => _$CartResponseModelFromJson(json);
}

extension CartItemModelX on CartItemModel {
  CartItemEntity toEntity() {
    return CartItemEntity(
      id: id,
      title: title,
      price: price,
      quantity: quantity,
      total: total,
      thumbnail: thumbnail,
    );
  }
}

extension CartModelX on CartModel {
  CartEntity toEntity() {
    return CartEntity(
      id: id,
      products: products.map((p) => p.toEntity()).toList(),
      total: total,
      totalQuantity: totalQuantity,
    );
  }
}