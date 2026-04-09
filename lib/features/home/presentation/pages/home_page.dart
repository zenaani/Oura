import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:oura/features/auth/presentation/providers/auth_controller.dart';
import 'package:oura/features/search/presentation/providers/product_providers.dart';
import 'package:oura/features/home/presentation/widgets/organisms/custom_banner_slider.dart';
import 'package:oura/features/home/presentation/widgets/organisms/category_horizontal_list.dart';
import 'package:oura/features/search/presentation/widgets/organism/product_grid.dart';
import 'package:oura/l10n/app_localizations.dart';



class CategoryPage extends ConsumerWidget {
  const CategoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoryProductsAsync = ref.watch(filteredProductsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context)!.navHome,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              ref.read(authControllerProvider.notifier).logout();
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(filteredProductsProvider);
        },
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [

            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: CustomBannerSlider(),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 8.0),
                child: Text(
                  AppLocalizations.of(context)!.categories,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),


            const SliverToBoxAdapter(child: CategoryHorizontalList()),

            const SliverToBoxAdapter(child: SizedBox(height: 8)),


            ProductGrid(productsAsyncValue: categoryProductsAsync),
          ],
        ),
      ),
    );
  }
}
