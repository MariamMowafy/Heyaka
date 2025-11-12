import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../screens/customer/home_screen.dart';
import '../screens/customer/product_list_screen.dart';
import '../screens/customer/product_detail_screen.dart';
import '../screens/customer/cart_screen.dart';
import '../screens/customer/checkout_screen.dart';
import '../screens/customer/order_history_screen.dart';
import '../screens/customer/order_detail_screen.dart';
import '../screens/customer/wishlist_screen.dart';
import '../screens/customer/search_screen.dart';
import '../screens/customer/account_screen.dart';
import '../screens/admin/admin_login_screen.dart';
import '../screens/admin/admin_dashboard_screen.dart';
import '../screens/admin/admin_orders_screen.dart';
import '../screens/admin/admin_order_detail_screen.dart';
import '../config/routes.dart';

final appRouter = GoRouter(
  initialLocation: AppRoutes.home,
  errorPageBuilder: (context, state) {
    return NoTransitionPage(
      child: Scaffold(
        body: Center(
          child: Text('Page not found: ${state.uri}'),
        ),
      ),
    );
  },
  routes: [
    GoRoute(
      path: AppRoutes.home,
      name: 'home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: AppRoutes.productList,
      name: 'productList',
      builder: (context, state) => const ProductListScreen(),
    ),
    GoRoute(
      path: AppRoutes.productDetail,
      name: 'productDetail',
      builder: (context, state) {
        final productId = state.uri.queryParameters['id'] ?? '';
        return ProductDetailScreen(productId: productId);
      },
    ),
    GoRoute(
      path: AppRoutes.cart,
      name: 'cart',
      builder: (context, state) => const CartScreen(),
    ),
    GoRoute(
      path: AppRoutes.checkout,
      name: 'checkout',
      builder: (context, state) => const CheckoutScreen(),
    ),
    GoRoute(
      path: AppRoutes.orderHistory,
      name: 'orderHistory',
      builder: (context, state) => const OrderHistoryScreen(),
    ),
    GoRoute(
      path: AppRoutes.orderDetail,
      name: 'orderDetail',
      builder: (context, state) {
        final orderId = state.uri.queryParameters['id'] ?? '';
        return OrderDetailScreen(orderId: orderId);
      },
    ),
    GoRoute(
      path: AppRoutes.wishlist,
      name: 'wishlist',
      builder: (context, state) => const WishlistScreen(),
    ),
    GoRoute(
      path: AppRoutes.search,
      name: 'search',
      builder: (context, state) => const SearchScreen(),
    ),
    GoRoute(
      path: AppRoutes.account,
      name: 'account',
      builder: (context, state) => const AccountScreen(),
    ),
    GoRoute(
      path: AppRoutes.adminLogin,
      name: 'adminLogin',
      builder: (context, state) => const AdminLoginScreen(),
    ),
    GoRoute(
      path: AppRoutes.adminDashboard,
      name: 'adminDashboard',
      builder: (context, state) => const AdminDashboardScreen(),
    ),
    GoRoute(
      path: AppRoutes.adminOrders,
      name: 'adminOrders',
      builder: (context, state) => const AdminOrdersScreen(),
    ),
    GoRoute(
      path: AppRoutes.adminOrderDetail,
      name: 'adminOrderDetail',
      builder: (context, state) {
        final orderId = state.uri.queryParameters['id'] ?? '';
        return AdminOrderDetailScreen(orderId: orderId);
      },
    ),
  ],
);
