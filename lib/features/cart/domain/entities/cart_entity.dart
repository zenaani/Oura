import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart_entity.freezed.dart';

@freezed
abstract class CartItemEntity with _$CartItemEntity {
  const factory CartItemEntity({
    required int id,
    required String title,
    required double price,
    required int quantity,
    required double total,
    required String thumbnail,
  }) = _CartItemEntity;
}

@freezed
abstract class CartEntity with _$CartEntity {
  const factory CartEntity({
    required int id,
    required List<CartItemEntity> products,
    required double total,
    required int totalQuantity,
  }) = _CartEntity;
}