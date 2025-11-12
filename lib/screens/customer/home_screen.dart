import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/routes.dart';
import '../../config/theme.dart';
import '../../providers/product_provider.dart';
import '../../providers/user_provider.dart';
import '../../widgets/product_card.dart';
import '../../widgets/carousel_banner.dart';
import '../../widgets/responsive_layout.dart';

// Assuming SizedBoxes utility class is defined elsewhere
class SizedBoxes {
  static const h24 = SizedBox(height: 24.0);
  static const h32 = SizedBox(height: 32.0);
  static const h16 = SizedBox(height: 16.0);
  static const h3 = SizedBox(height: 3.0);
  static const w16 = SizedBox(width: 16.0);
}


class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 900;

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
    // The ratio is width / height.
    // We want the height to be relatively smaller (ratio closer to 1.0) on desktop 
    // where the width is large, but taller (ratio closer to 0.6) on mobile.
// In _HomeScreenState build method
// --- Dynamic Aspect Ratio ---
// The ratio is width / height. Lowering this number increases the allocated height.
final double childAspectRatio;
if (screenWidth >= 1200) {
  // Wide screens (where width is ample, so height doesn't need to be excessive)
  childAspectRatio = 0.85; 
} else if (screenWidth >= 900) {
  // Mid-desktop (where sidebar open causes severe overflow). 
  // We drop the ratio significantly to force the necessary height.
  childAspectRatio = 0.70; 
} else {
  // Mobile screens (already worked well)
  childAspectRatio = 0.65;
}


    return ResponsiveLayout(
      currentIndex: 0,
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 12 : 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBoxes.h24,
                // Carousel Banner
                CarouselBanner(
                  onShopNow: () {
                    Navigator.pushNamed(context, AppRoutes.productList);
                  },
                ),
                SizedBoxes.h32,
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.accentColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.local_florist, color: AppTheme.primaryColor),
                      SizedBoxes.w16,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Welcome to Heyaka Stitchery',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              'Handmade with love',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppTheme.textLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBoxes.h24,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Featured Products',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textDark
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, AppRoutes.productList),
                      child: const Text(
                        'See All',
                        style: TextStyle(
                          color: AppTheme.primaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBoxes.h16,
                Consumer2<ProductProvider, UserProvider>(
                  builder: (context, productProvider, userProvider, _) {
                    if (productProvider.isLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (productProvider.error != null) {
                      return Center(child: Text('Error: ${productProvider.error}'));
                    }

                    final products = productProvider.allProducts.take(6).toList();

                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount, 
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        // Apply the dynamic aspect ratio here
                        childAspectRatio: childAspectRatio,
                      ),
                      itemCount: products.length,
                      itemBuilder: (context, index) {
                        final product = products[index];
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
                SizedBoxes.h24,
              ],
            ),
          ),
        ),
      ),
    );
  }
}