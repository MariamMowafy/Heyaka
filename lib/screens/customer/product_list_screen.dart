import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/routes.dart';
import '../../config/theme.dart';
import '../../providers/product_provider.dart';
import '../../providers/user_provider.dart';
import '../../utils/constants.dart';
import '../../utils/formatters.dart';
import '../../widgets/product_card.dart';
import '../../widgets/filter_bottom_sheet.dart';
import '../../widgets/responsive_layout.dart';

// Assuming AppSpacing and SizedBoxes are defined elsewhere
class AppSpacing {
  static const h16 = EdgeInsets.symmetric(horizontal: 16.0);
}

class SizedBoxes {
  static const h16 = SizedBox(height: 16.0);
  static const w8 = SizedBox(width: 8.0);
  static const h24 = SizedBox(height: 24.0);
}


class ProductListScreen extends StatefulWidget {
  const ProductListScreen({Key? key}) : super(key: key);

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  String? _selectedType;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 900;
    
    // --- Dynamic Cross Axis Count ---
    int crossAxisCount;
    if (screenWidth >= 1400) {
      crossAxisCount = 5; 
    } else if (screenWidth >= 1200) {
      crossAxisCount = 4;
    } else if (screenWidth >= 900) {
      crossAxisCount = 3;
    } else {
      crossAxisCount = 2;
    }
    
    // --- Refined Dynamic Aspect Ratio (Ensures enough height) ---
    final double childAspectRatio;
    if (screenWidth >= 1200) {
      childAspectRatio = 0.95; // Wide screens
    } else if (screenWidth >= 900) {
      childAspectRatio = 0.77; // Mid-desktop (Sidebar open requires more height)
    } else {
      childAspectRatio = 0.65; // Mobile
    }

    return ResponsiveLayout(
      currentIndex: 1,
      child: Scaffold(
        body: Column(
          children: [
            // Filter bar
            Container(
              padding: EdgeInsets.all(isMobile ? 12 : 16),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: Colors.grey[200]!,
                    width: 1,
                  ),
                ),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'All Products',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton.icon(
                      onPressed: _showFilterBottomSheet,
                      icon: const Icon(Icons.filter_list),
                      label: const Text('Filter'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.accentColor,
                        foregroundColor: AppTheme.primaryColor,
                      ),
                    ),
                ],
              ),
              ),
            ),
            Expanded(
            child: Consumer2<ProductProvider, UserProvider>(
              builder: (context, productProvider, userProvider, _) {
                if (productProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (productProvider.error != null) {
            return Center(child: Text('Error: ${productProvider.error}'));
          }

          final products = _selectedType == null
              ? productProvider.allProducts
              : productProvider.allProducts
                  .where((p) => p.type == _selectedType)
                  .toList();

          return ListView(
            padding: AppSpacing.h16,
            children: [
              SizedBoxes.h16,
              if (_selectedType != null)
                Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Filtered: ${Formatters.capitalizeFirstLetter(_selectedType!)}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBoxes.w8,
                      GestureDetector(
                        onTap: () => setState(() => _selectedType = null),
                        child: const Icon(Icons.close, size: 16),
                      ),
                    ],
                  ),
                ),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: childAspectRatio, // Use dynamic ratio
                ),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  final isWishlisted = userProvider.isInWishlist(product.id);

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
              ),
              SizedBoxes.h24,
            ],
          );
                },
              ),
            ),
        ],
      ),
      ),
    );
  }

  void _showFilterBottomSheet() {
    final productProvider =
        Provider.of<ProductProvider>(context, listen: false);
    final types = productProvider.getProductTypes();

    showModalBottomSheet(
      context: context,
      builder: (context) => FilterBottomSheet(
        productTypes: types,
        selectedType: _selectedType,
        onTypeSelected: (type) {
          setState(() => _selectedType = type);
        },
      ),
    );
  }
}