import '../models/admin_analytics.dart';
import 'order_service.dart';

class AnalyticsService {
  static final AnalyticsService _instance = AnalyticsService._internal();

  factory AnalyticsService() {
    return _instance;
  }

  AnalyticsService._internal();

  final _orderService = OrderService();

  Future<AdminAnalytics> getAnalytics() async {
    final orders = await _orderService.getOrders();

    double totalSales = 0;
    int deliveredCount = 0;
    int pendingCount = 0;
    final productSales = <String, dynamic>{};

    for (final order in orders) {
      totalSales += order.total;
      if (order.status == 'delivered') {
        deliveredCount++;
      } else if (order.status == 'pending') {
        pendingCount++;
      }

      for (final item in order.items) {
        if (productSales.containsKey(item.productName)) {
          productSales[item.productName]['quantity'] += item.quantity;
          productSales[item.productName]['total'] += item.price * item.quantity;
        } else {
          productSales[item.productName] = {
            'quantity': item.quantity,
            'total': item.price * item.quantity,
          };
        }
      }
    }

    final topProducts = productSales.entries
        .map((e) => {
              'name': e.key,
              'quantity': e.value['quantity'],
              'total': e.value['total'],
            })
        .toList()
      ..sort((a, b) => (b['quantity'] as int).compareTo(a['quantity'] as int));

    final ordersByStatus = {
      'pending': orders.where((o) => o.status == 'pending').length,
      'processing': orders.where((o) => o.status == 'processing').length,
      'shipped': orders.where((o) => o.status == 'shipped').length,
      'delivered': orders.where((o) => o.status == 'delivered').length,
    };

    return AdminAnalytics(
      totalSales: totalSales,
      totalOrders: orders.length,
      deliveredOrders: deliveredCount,
      pendingOrders: pendingCount,
      topProducts: topProducts.take(5).toList(),
      ordersByStatus: ordersByStatus.entries
          .map((e) => {'status': e.key, 'count': e.value})
          .toList(),
    );
  }
}
