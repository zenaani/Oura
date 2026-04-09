import 'package:flutter/material.dart';
import 'package:oura/features/search/presentation/widgets/atom/review_progress_bar.dart';
import 'package:oura/features/search/presentation/widgets/molecule/review_tile.dart';

class ProductReviews extends StatelessWidget {
  final dynamic product;

  const ProductReviews({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    Map<int, int> ratingCounts = {5: 0, 4: 0, 3: 0, 2: 0, 1: 0};
    for (var review in product.reviews) {
      int r = review.rating.round().clamp(1, 5);
      ratingCounts[r] = (ratingCounts[r] ?? 0) + 1;
    }
    final int totalReviews = product.reviews.length;
    double getPct(int star) => totalReviews == 0 ? 0.0 : ratingCounts[star]! / totalReviews;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Rating and Reviews',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFFFE082), width: 1.5),
          ),
          child: Row(
            children: [
              Column(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFFFFC107), width: 2),
                    ),
                    child: Center(
                      child: Text(
                        product.rating.toString(),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFFFC107),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${product.reviews.length} reviews',
                    style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant, fontSize: 12),
                  ),
                  Row(
                    children: List.generate(
                      5,
                      (index) => Icon(
                        index < product.rating.floor() ? Icons.star : Icons.star_border,
                        color: const Color(0xFFFFC107),
                        size: 12,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  children: [
                    ReviewProgressBar(label: '5 Star', percentage: getPct(5)),
                    const SizedBox(height: 4),
                    ReviewProgressBar(label: '4 Star', percentage: getPct(4)),
                    const SizedBox(height: 4),
                    ReviewProgressBar(label: '3 Star', percentage: getPct(3)),
                    const SizedBox(height: 4),
                    ReviewProgressBar(label: '2 Star', percentage: getPct(2)),
                    const SizedBox(height: 4),
                    ReviewProgressBar(label: '1 Star', percentage: getPct(1)),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        if (product.reviews.isEmpty)
          const Text('No reviews yet.')
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: product.reviews.length,
            separatorBuilder: (context, index) => const Divider(height: 40),
            itemBuilder: (context, index) {
              return ReviewTile(review: product.reviews[index]);
            },
          ),
      ],
    );
  }
}