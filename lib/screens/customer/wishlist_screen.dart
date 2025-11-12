import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/routes.dart';
import '../../config/theme.dart';
import '../../providers/product_provider.dart';
import '../../providers/user_provider.dart';
import '../../widgets/product_card.dart';
import '../../widgets/responsive_layout.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({Key? key}) : super(key: key);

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
      currentIndex: 3,
      child: Scaffold(
        body: Consumer2<ProductProvider, UserProvider>(
          builder: (context, productProvider, userProvider, _) {
            final wishlistIds = userProvider.currentUser?.wishlist ?? [];
            final wishlistProducts = productProvider.allProducts
                .where((p) => wishlistIds.contains(p.id))
                .toList();

            if (wishlistProducts.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.favorite_border,
                      size: 64,
                      color: AppTheme.textLight,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Your wishlist is empty',
                      style: TextStyle(fontSize: 16, color: AppTheme.textLight),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () =>
                          Navigator.pushNamed(context, AppRoutes.productList),
                      child: const Text('Start Shopping'),
                    ),
                  ],
                ),
              );
            }

            return GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: childAspectRatio,
              ),
              itemCount: wishlistProducts.length,
              itemBuilder: (context, index) {
                final product = wishlistProducts[index];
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
                    userProvider.removeFromWishlist(product.id);
                  },
                  isWishlisted: true,
                );
              },
            );
          },
        ),
      ),
    );
  }
}
