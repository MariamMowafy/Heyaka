import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/theme.dart';
import '../../models/cart_item.dart';
import '../../providers/cart_provider.dart';
import '../../providers/product_provider.dart';
import '../../providers/review_provider.dart';
import '../../utils/constants.dart';
import '../../utils/formatters.dart';
import '../../widgets/product_image_carousel.dart';
import '../../widgets/responsive_layout.dart'; // <--- NEW IMPORT

class ProductDetailScreen extends StatefulWidget {
  final String productId;

  const ProductDetailScreen({
    Key? key,
    required this.productId,
  }) : super(key: key);
  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  String? _selectedColor;
  String? _selectedSize;
  int _quantity = 1;
  bool _showAllReviews = false;

  @override
  void initState() {
    super.initState();
    // Load reviews for this product
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ReviewProvider>(context, listen: false)
          .loadProductReviews(widget.productId);
    });
  }

  @override
  Widget build(BuildContext context) {
    // We remove the Scaffold here and wrap the entire view in ResponsiveLayout
    // The ResponsiveLayout will provide the Scaffold, AppBar, and Sidebar.
    
    // We use a high index (e.g., 99) or the Shop index (e.g., 1) to avoid highlighting 
    // an unexpected item in the sidebar. Let's use 1 assuming it's the Shop index.
    const shopIndex = 1; 

    return ResponsiveLayout(
      currentIndex: shopIndex, // Highlight the Shop button
      child: Consumer<ProductProvider>(
        builder: (context, productProvider, _) {
          final product = productProvider.getProductById(widget.productId);

          if (product == null) {
            return const Center(child: Text('Product not found'));
          }

          return SingleChildScrollView(
            child: Column(
              children: [
                // Product Image Carousel with 4:3 ratio
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: MediaQuery.of(context).size.width < 900 ? 0 : 24,
                    vertical: 16,
                  ),
                  child: ProductImageCarousel(
                    images: product.images,
                    productName: product.name,
                  ),
                ),
                Padding(
                  padding: AppSpacing.p16,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  product.name,
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBoxes.h8,
                                Text(
                                  Formatters.capitalizeFirstLetter(product.type),
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: AppTheme.textLight,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.star_rounded,
                                      color: Colors.amber, size: 18),
                                  const SizedBox(width: 4),
                                  Text(
                                    product.rating.toString(),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                '(${product.reviewsCount} reviews)',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppTheme.textLight,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBoxes.h16,
                      Text(
                        Formatters.formatCurrency(product.price),
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryColor,
                        ),
                      ),
                      SizedBoxes.h16,
                      Text(
                        'Description',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      SizedBoxes.h8,
                      Text(
                        product.description,
                        style: const TextStyle(
                          color: AppTheme.textLight,
                          height: 1.5,
                        ),
                      ),
                      SizedBoxes.h16,
                      // Material Info
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppTheme.backgroundColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              children: [
                                const Icon(Icons.local_florist,
                                    color: AppTheme.primaryColor),
                                const SizedBox(height: 4),
                                const Text(
                                  'Material',
                                  style: TextStyle(fontSize: 12),
                                ),
                                Text(
                                  product.material,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: AppTheme.textLight,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                const Icon(Icons.inventory,
                                    color: AppTheme.primaryColor),
                                const SizedBox(height: 4),
                                const Text(
                                  'Stock',
                                  style: TextStyle(fontSize: 12),
                                ),
                                Text(
                                  '${product.stock} left',
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: AppTheme.textLight,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBoxes.h16,
                      // Color Selection
                      if (product.colors.isNotEmpty)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Available Colors',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            SizedBoxes.h8,
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: product.colors.map((color) {
                                return GestureDetector(
                                  onTap: () {
                                    setState(() => _selectedColor = color);
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: _selectedColor == color
                                            ? AppTheme.primaryColor
                                            : Colors.grey[300]!,
                                        width: 2,
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                      color: _selectedColor == color
                                          ? AppTheme.primaryColor.withOpacity(0.1)
                                          : null,
                                    ),
                                    child: Text(
                                      Formatters.capitalizeFirstLetter(color),
                                      style: TextStyle(
                                        fontWeight: _selectedColor == color
                                            ? FontWeight.bold
                                            : FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                            SizedBoxes.h16,
                          ],
                        ),
                      // Size Selection
                      if (product.sizes.isNotEmpty)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Available Sizes',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            SizedBoxes.h8,
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: product.sizes.map((size) {
                                return GestureDetector(
                                  onTap: () {
                                    setState(() => _selectedSize = size);
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: _selectedSize == size
                                            ? AppTheme.primaryColor
                                            : Colors.grey[300]!,
                                        width: 2,
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                      color: _selectedSize == size
                                          ? AppTheme.primaryColor.withOpacity(0.1)
                                          : null,
                                    ),
                                    child: Text(
                                      Formatters.capitalizeFirstLetter(size),
                                      style: TextStyle(
                                        fontWeight: _selectedSize == size
                                            ? FontWeight.bold
                                            : FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                            SizedBoxes.h16,
                          ],
                        ),
                      // Quantity Selection
                      Row(
                        children: [
                          const Text(
                            'Quantity',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: () {
                              if (_quantity > 1) setState(() => _quantity--);
                            },
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                border: Border.all(color: AppTheme.primaryColor),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Icon(Icons.remove, size: 18),
                            ),
                          ),
                          SizedBoxes.w16,
                          Text(
                            _quantity.toString(),
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBoxes.w16,
                          GestureDetector(
                            onTap: () {
                              if (_quantity < product.stock) {
                                setState(() => _quantity++);
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: AppTheme.primaryColor,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Icon(Icons.add,
                                  size: 18, color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                      SizedBoxes.h16,
                      // Add to Cart Button
                      Consumer<CartProvider>(
                        builder: (context, cartProvider, _) {
                          return ElevatedButton(
                            onPressed: () {
                              if (_selectedColor == null && product.colors.isNotEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Please select a color'),
                                  ),
                                );
                                return;
                              }
                              if (_selectedSize == null && product.sizes.isNotEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Please select a size'),
                                  ),
                                );
                                return;
                              }

                              final cartItem = CartItem(
                                productId: product.id,
                                productName: product.name,
                                price: product.price,
                                quantity: _quantity,
                                color: _selectedColor ?? (product.colors.isNotEmpty ? product.colors.first : 'Default'),
                                size: _selectedSize,
                                image: product.images.first,
                              );

                              cartProvider.addToCart(cartItem);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Added to cart!'),
                                  duration: Duration(seconds: 1),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              minimumSize: const Size(double.infinity, 50),
                            ),
                            child: const Text(
                              'Add to Cart',
                              style: TextStyle(fontSize: 16),
                            ),
                          );
                        },
                      ),
                      SizedBoxes.h24,
                      // Reviews Section
                      Consumer<ReviewProvider>(
                        builder: (context, reviewProvider, _) {
                          final reviews = reviewProvider.productReviews;
                          final visibleReviews = _showAllReviews 
                              ? reviews 
                              : reviews.take(2).toList();
                          final hasMoreReviews = reviews.length > 2;

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (reviews.isNotEmpty) ...[
                                Text(
                                  'Customer Reviews (${reviews.length})',
                                  style: Theme.of(context).textTheme.titleMedium,
                                ),
                                SizedBoxes.h16,
                                ...visibleReviews.map((review) {
                                  return Container(
                                    margin: const EdgeInsets.only(bottom: 12),
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: AppTheme.backgroundColor,
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                        color: Colors.grey[200]!,
                                      ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              review.userName,
                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14,
                                              ),
                                            ),
                                            Row(
                                              children: [
                                                ...List.generate(
                                                  review.rating,
                                                  (index) => const Icon(
                                                    Icons.star_rounded,
                                                    color: Colors.amber,
                                                    size: 14,
                                                  ),
                                                ),
                                                ...List.generate(
                                                  5 - review.rating,
                                                  (index) => const Icon(
                                                    Icons.star_outline,
                                                    color: Colors.grey,
                                                    size: 14,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        SizedBoxes.h8,
                                        Text(
                                          Formatters.formatDate(review.date),
                                          style: const TextStyle(
                                            fontSize: 11,
                                            color: AppTheme.textLight,
                                          ),
                                        ),
                                        SizedBoxes.h8,
                                        Text(
                                          review.comment,
                                          style: const TextStyle(
                                            fontSize: 13,
                                            color: AppTheme.textDark,
                                          ),
                                          maxLines: 3,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  );
                                }).toList(),
                              ] else ...[
                                const Center(
                                  child: Text('No reviews yet'),
                                ),
                              ],
                              if (hasMoreReviews)
                                GestureDetector(
                                  onTap: () {
                                    setState(() => _showAllReviews = !_showAllReviews);
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 12),
                                    child: Text(
                                      _showAllReviews
                                          ? '< Show Less Reviews'
                                          : 'View All Reviews >',
                                      style: const TextStyle(
                                        color: AppTheme.primaryColor,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}