import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oura/features/home/presentation/providers/category_providers.dart';
import 'package:oura/features/search/presentation/providers/product_providers.dart';
import 'package:oura/features/home/presentation/widgets/atoms/cateory_chip.dart';

class CategoryHorizontalList extends ConsumerWidget {
  const CategoryHorizontalList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final categoriesAsyncValue = ref.watch(getCategoriesProvider);
    final selectedCategory = ref.watch(selectedCategoryProvider);

    return SizedBox(
      height: 50,
      child: categoriesAsyncValue.when(

        data: (categories) {
          if (categories.isEmpty) {
            return const Center(child: Text('No categories found.'));
          }
          
          return ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];
              return CategoryChip(
                label: category.name,

                isSelected: selectedCategory == category.slug, 
                onTap: () {

                  ref.read(selectedCategoryProvider.notifier).setCategory(category.slug);
                },
              );
            },
          );
        },
        

        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        

        error: (error, stack) => Center(
          child: Text(
            'Failed to load categories',
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        ),
      ),
    );
  }
}