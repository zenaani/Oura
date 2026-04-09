import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oura/features/search/presentation/providers/product_providers.dart';
import 'package:oura/features/search/presentation/widgets/organism/expandable_product_specs.dart';
import 'package:oura/features/search/presentation/widgets/organism/product_bottom_nav.dart';
import 'package:oura/features/search/presentation/widgets/organism/product_detail_header.dart';
import 'package:oura/features/search/presentation/widgets/organism/product_image_gallery.dart';
import 'package:oura/features/search/presentation/widgets/organism/product_reviews.dart';

class ProductDetailsPage extends ConsumerWidget {
  final int productId;

  const ProductDetailsPage({super.key, required this.productId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productAsyncValue = ref.watch(getProductDetailsProvider(productId));
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Oura', style: TextStyle(fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: theme.colorScheme.onSurface, size: 20),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      bottomNavigationBar: productAsyncValue.maybeWhen(
        data: (product) => ProductBottomNav(product: product),
        orElse: () => const SizedBox.shrink(),
      ),
      body: productAsyncValue.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, color: theme.colorScheme.error, size: 48),
              const SizedBox(height: 16),
              Text(
                'Failed to load product details.',
                style: TextStyle(color: theme.colorScheme.error),
              ),
            ],
          ),
        ),
        data: (product) => SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProductImageGallery(images: product.images),

              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ProductDetailsHeader(product: product),
                    const SizedBox(height: 24),

                    ExpandableProductSpecs(product: product),
                    const SizedBox(height: 16),

                    ProductReviews(product: product),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}