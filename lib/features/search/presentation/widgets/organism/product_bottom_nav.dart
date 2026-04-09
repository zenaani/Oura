import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oura/features/cart/domain/entities/cart_entity.dart';
import 'package:oura/features/cart/presentation/providers/cart_providers.dart';
import 'package:oura/shared/widgets/atoms/primary_button.dart';

class ProductBottomNav extends ConsumerWidget {
  final dynamic product;

  const ProductBottomNav({super.key, required this.product});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: theme.dividerColor.withOpacity(0.1),
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: PrimaryButton(
            label: product.stock > 0 ? 'Add To Cart' : 'Out of Stock',
            onPressed: product.stock > 0
                ? () {
                    final cartItem = CartItemEntity(
                      id: product.id,
                      title: product.title,
                      price: product.price,
                      quantity: 1,
                      total: product.price,
                      thumbnail: product.images.first,
                    );

                    ref.read(cartControllerProvider.notifier).addToCart(cartItem);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${product.title} added to cart!'),
                        duration: const Duration(seconds: 2),
                        behavior: SnackBarBehavior.floating,
                        backgroundColor: theme.colorScheme.secondary,
                      ),
                    );
                  }
                : null,
          ),
        ),
      ),
    );
  }
}