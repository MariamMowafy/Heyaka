import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'config/theme.dart';
import 'providers/product_provider.dart';
import 'providers/cart_provider.dart';
import 'providers/order_provider.dart';
import 'providers/review_provider.dart';
import 'providers/auth_provider.dart';
import 'providers/user_provider.dart';
import 'providers/analytics_provider.dart';
import 'providers/ui_provider.dart';
import 'screens/customer/home_screen.dart';
import 'screens/customer/product_list_screen.dart';
import 'screens/customer/product_detail_screen.dart';
import 'screens/customer/cart_screen.dart';
import 'screens/customer/checkout_screen.dart';
import 'screens/customer/order_history_screen.dart';
import 'screens/customer/order_detail_screen.dart';
import 'screens/customer/wishlist_screen.dart';
import 'screens/customer/search_screen.dart';
import 'screens/customer/account_screen.dart';
import 'screens/admin/admin_login_screen.dart';
import 'screens/admin/admin_dashboard_screen.dart';
import 'screens/admin/admin_orders_screen.dart';
import 'screens/admin/admin_order_detail_screen.dart';
import 'config/routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => OrderProvider()),
        ChangeNotifierProvider(create: (_) => ReviewProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => AnalyticsProvider()),
        ChangeNotifierProvider(create: (_) => UiProvider()),
      ],
      child: MaterialApp(
        title: 'Heyaka Stitchery',
        theme: AppTheme.lightTheme,
        debugShowCheckedModeBanner: false,
        initialRoute: AppRoutes.home,
        onGenerateRoute: (settings) {
          final Widget page;
          switch (settings.name) {
            case AppRoutes.home:
              page = const HomeScreen();
              break;
            case AppRoutes.productList:
              page = const ProductListScreen();
              break;
            case AppRoutes.productDetail:
              final productId = settings.arguments as String;
              page = ProductDetailScreen(productId: productId);
              break;
            case AppRoutes.cart:
              page = const CartScreen();
              break;
            case AppRoutes.checkout:
              page = const CheckoutScreen();
              break;
            case AppRoutes.orderHistory:
              page = const OrderHistoryScreen();
              break;
            case AppRoutes.orderDetail:
              final orderId = settings.arguments as String;
              page = OrderDetailScreen(orderId: orderId);
              break;
            case AppRoutes.wishlist:
              page = const WishlistScreen();
              break;
            case AppRoutes.search:
              page = const SearchScreen();
              break;
            case AppRoutes.adminLogin:
              page = const AdminLoginScreen();
              break;
            case AppRoutes.adminDashboard:
              page = const AdminDashboardScreen();
              break;
            case AppRoutes.adminOrders:
              page = const AdminOrdersScreen();
              break;
            case AppRoutes.adminOrderDetail:
              final orderId = settings.arguments as String;
              page = AdminOrderDetailScreen(orderId: orderId);
              break;
            default:
              // Fallback to the home screen if no route matches
              page = const HomeScreen();
              break;
          }

          return MaterialPageRoute(        
            builder: (_) => page,  
            settings: settings,
          );
        },
      ),
    );
  }
}
