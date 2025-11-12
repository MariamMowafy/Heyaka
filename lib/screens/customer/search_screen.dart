import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/routes.dart';
import '../../config/theme.dart';
import '../../providers/product_provider.dart';
import '../../providers/user_provider.dart';
import '../../utils/formatters.dart';
import '../../widgets/product_card.dart';
import '../../widgets/responsive_layout.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    // --- Dynamic Cross Axis Count ---
    int crossAxisCount;
    if (screenWidth >= 1400) {
      crossAxisCount = 5; // Very large desktop screens
    } else if (screenWidth >= 1200) {
      crossAxisCount = 4; // Large desktop screens
    } else if (screenWidth >= 900) {
      crossAxisCount = 3; // Standard desktop/tablet landscape
    } else {
      crossAxisCount = 2; // Mobile screens
    }

    // --- Dynamic Aspect Ratio ---
    final double childAspectRatio;
    if (screenWidth >= 1200) {
      childAspectRatio = 0.8;
    } else if (screenWidth >= 900) {
      childAspectRatio = 0.75;
    } else {
      childAspectRatio = 0.7;
    }

    return ResponsiveLayout(
      currentIndex: 2,
      child: Scaffold(
        body: Column(
          children: [
            Padding(
              padding: AppSpacing.h16,
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search products...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? GestureDetector(
                          onTap: () {
                            _searchController.clear();
                            Provider.of<ProductProvider>(context, listen: false)
                                .searchProducts('');
                          },
                          child: const Icon(Icons.close),
                        )
                      : null,
                ),
                onChanged: (value) {
                  Provider.of<ProductProvider>(context, listen: false)
                      .searchProducts(value);
                  setState(() {});
                },
              ),
            ),
            Expanded(
              child: Consumer2<ProductProvider, UserProvider>(
                builder: (context, productProvider, userProvider, _) {
                  final results = _searchController.text.isEmpty
                      ? []
                      : productProvider.filteredProducts;

                  if (_searchController.text.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.search,
                            size: 64,
                            color: AppTheme.textLight,
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Start typing to search',
                            style: TextStyle(
                              color: AppTheme.textLight,
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  if (results.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.inbox,
                            size: 64,
                            color: AppTheme.textLight,
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'No products found',
                            style: TextStyle(color: AppTheme.textLight),
                          ),
                        ],
                      ),
                    );
                  }

                  return GridView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: childAspectRatio,
                    ),
                    itemCount: results.length,
                    itemBuilder: (context, index) {
                      final product = results[index];
                      final isWishlisted =
                          userProvider.isInWishlist(product.id);

                      return ProductCard(
                        product: product,
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.productDetail,
                            arguments: product.id,
                          );
                        },
                        onWishlistTap: () {
                          if (isWishlisted) {
                            userProvider.removeFromWishlist(product.id);
                          } else {
                            userProvider.addToWishlist(product.id);
                          }
                        },
                        isWishlisted: isWishlisted,
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}