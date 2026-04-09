import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:oura/core/network/connectivity_provider.dart';
import 'package:oura/features/search/presentation/widgets/atom/product_card_skeleton.dart';
import 'package:oura/features/search/presentation/widgets/atom/product_card.dart';
import '../../../domain/entities/product.dart';

class ProductGrid extends ConsumerWidget {
  final AsyncValue<List<Product>> productsAsyncValue;

  const ProductGrid({
    super.key,
    required this.productsAsyncValue,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isConnected = ref.watch(connectivityStatusProvider).value ?? true;

    return productsAsyncValue.when(
      data: (products) {
        if (products.isEmpty) {
          return const SliverFillRemaining(
            child: Center(child: Text('No products found.')),
          );
        }

        return SliverPadding(
          padding: const EdgeInsets.all(16.0),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.55, 
              crossAxisSpacing: 16,
              mainAxisSpacing: 24, 
            ),
            delegate: SliverChildBuilderDelegate((context, index) {
              final product = products[index];
              return ProductCard(
                product: product,
                onTap: () {
                  if (isConnected) {
                    context.push('/product/${product.id}');
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Product details are not available offline.'),
                        duration: Duration(seconds: 2),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  }
                },
              );
            }, childCount: products.length),
          ),
        );
      },
      loading: () => SliverPadding(
        padding: const EdgeInsets.all(16.0),
        sliver: SliverGrid(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.55, 
            crossAxisSpacing: 16,
            mainAxisSpacing: 24, 
          ),
          delegate: SliverChildBuilderDelegate((context, index) {
            return const ProductCardSkeleton();
          }, childCount: 6), 
        ),
      ),
      error: (error, stack) => SliverFillRemaining(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, color: Colors.red, size: 48),
              const SizedBox(height: 16),
              Text(
                'Failed to load products',
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
