import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/routes.dart';
import '../../config/theme.dart';
import '../../models/order.dart';
import '../../providers/cart_provider.dart';
import '../../providers/order_provider.dart';
import '../../providers/user_provider.dart';
import '../../utils/constants.dart';
import '../../utils/formatters.dart';
import '../../widgets/custom_app_bar.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({Key? key}) : super(key: key);

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  late TextEditingController _addressController;
  bool _agreeToTerms = false;

  @override
  void initState() {
    super.initState();
    final user = Provider.of<UserProvider>(context, listen: false).currentUser;
    _addressController = TextEditingController(
      text: user?.addresses.first ?? '',
    );
  }

  @override
  void dispose() {
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Checkout',
        showBackButton: true,
      ),
      body: Consumer3<CartProvider, UserProvider, OrderProvider>(
        builder: (context, cartProvider, userProvider, orderProvider, _) {
          if (cartProvider.cart.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.shopping_cart_outlined,
                    size: 64,
                    color: AppTheme.textLight,
                  ),
                  SizedBoxes.h16,
                  const Text('Your cart is empty'),
                  SizedBoxes.h24,
                  ElevatedButton(
                    onPressed: () =>
                        Navigator.pushNamed(context, AppRoutes.productList),
                    child: const Text('Continue Shopping'),
                  ),
                ],
              ),
            );
          }

          final total = cartProvider.getCartTotal() + 5.00;

          return SingleChildScrollView(
            child: Padding(
              padding: AppSpacing.p16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBoxes.h16,
                  Text(
                    'Shipping Address',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  SizedBoxes.h8,
                  TextField(
                    controller: _addressController,
                    decoration: InputDecoration(
                      hintText: 'Enter your shipping address',
                      prefixIcon: const Icon(Icons.location_on),
                    ),
                    maxLines: 3,
                  ),
                  SizedBoxes.h24,
                  Text(
                    'Order Summary',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  SizedBoxes.h8,
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: Decorations.cardDecoration,
                    child: Column(
                      children: [
                        ...cartProvider.cart.asMap().entries.map((entry) {
                          final item = entry.value;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.productName,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      Text(
                                        'Qty: ${item.quantity}',
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: AppTheme.textLight,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Text(
                                  Formatters.formatCurrency(item.total),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                        const Divider(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Subtotal'),
                            Text(
                              Formatters.formatCurrency(
                                cartProvider.getCartTotal(),
                              ),
                            ),
                          ],
                        ),
                        SizedBoxes.h8,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Shipping'),
                            Text(
                              Formatters.formatCurrency(5.00),
                            ),
                          ],
                        ),
                        SizedBoxes.h8,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Total',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              Formatters.formatCurrency(total),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: AppTheme.primaryColor,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBoxes.h24,
                  Text(
                    'Payment Method',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  SizedBoxes.h8,
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppTheme.primaryColor),
                      borderRadius: BorderRadius.circular(8),
                      color: AppTheme.primaryColor.withOpacity(0.05),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.credit_card,
                            color: AppTheme.primaryColor),
                        SizedBoxes.w16,
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Credit/Debit Card',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            Text(
                              'Simulated payment',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppTheme.textLight,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBoxes.h24,
                  Row(
                    children: [
                      Checkbox(
                        value: _agreeToTerms,
                        onChanged: (value) {
                          setState(() => _agreeToTerms = value ?? false);
                        },
                      ),
                      Expanded(
                        child: const Text(
                          'I agree to the terms and conditions',
                          style: TextStyle(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  SizedBoxes.h24,
                  ElevatedButton(
                    onPressed: _agreeToTerms
                        ? () {
                            _placeOrder(
                              context,
                              cartProvider,
                              userProvider,
                              orderProvider,
                              total,
                            );
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: const Text('Place Order'),
                  ),
                  SizedBoxes.h24,
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _placeOrder(
    BuildContext context,
    CartProvider cartProvider,
    UserProvider userProvider,
    OrderProvider orderProvider,
    double total,
  ) {
    final orderId = 'ORD${DateTime.now().millisecondsSinceEpoch}';
    final user = userProvider.currentUser;

    final items = cartProvider.cart.map((cartItem) {
      return OrderItem(
        productId: cartItem.productId,
        productName: cartItem.productName,
        quantity: cartItem.quantity,
        price: cartItem.price,
        color: cartItem.color,
        size: cartItem.size,
      );
    }).toList();

    final order = Order(
      id: orderId,
      userId: user?.id ?? 'user_001',
      items: items,
      total: total,
      status: 'pending',
      shippingAddress: _addressController.text,
      createdDate: DateTime.now(),
    );

    orderProvider.addOrder(order).then((_) {
      cartProvider.clearCart();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Order placed successfully!'),
          duration: Duration(seconds: 2),
        ),
      );
      Navigator.pushNamed(
        context,
        AppRoutes.orderDetail,
        arguments: orderId,
      );
    });
  }
}
