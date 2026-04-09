import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oura/features/search/presentation/providers/product_providers.dart';
import 'package:oura/features/search/presentation/widgets/atom/custom_search_bar.dart';
import 'package:oura/features/search/presentation/widgets/organism/product_grid.dart';
import 'package:oura/l10n/app_localizations.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      ref.read(homeProductsControllerProvider.notifier).loadMore();
    }
  }

  void _showFilterBottomSheet(BuildContext context, WidgetRef ref) {
    final currentLimit = ref.read(homeProductsControllerProvider.notifier).limit;
    int selectedLimit = currentLimit;
    final theme = Theme.of(context);

    showModalBottomSheet(
      context: context,
      backgroundColor: theme.colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (_) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 32.0, horizontal: 16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text(
                      AppLocalizations.of(context)!.limitItemsPerPage,
                      style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ...[10, 20, 30].map((limitOption) {
                    return RadioListTile<int>(
                      activeColor: theme.colorScheme.primary,
                      title: Text('$limitOption items', style: theme.textTheme.bodyLarge),
                      value: limitOption,
                      groupValue: selectedLimit,
                      onChanged: (value) {
                        if (value != null) {
                          setModalState(() => selectedLimit = value);
                          ref.read(homeProductsControllerProvider.notifier).updateLimit(value);
                          Navigator.pop(context);
                        }
                      },
                    );
                  }),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final homeProductsAsync = ref.watch(homeProductsControllerProvider);
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context)!.navSearch,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(70),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: CustomSearchBar(
              onChanged: (value) {
                ref.read(homeProductsControllerProvider.notifier).search(value);
              },
              onFilterTap: () => _showFilterBottomSheet(context, ref),
            ),
          ),
        ),
      ),
      body: RefreshIndicator(
        color: theme.colorScheme.primary,
        onRefresh: () async {
          ref.invalidate(homeProductsControllerProvider);
        },
        child: CustomScrollView(
          controller: _scrollController,
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            ProductGrid(productsAsyncValue: homeProductsAsync),
          ]
        ),
      ),
    );
  }
}
