class AdminAnalytics {
  final double totalSales;
  final int totalOrders;
  final int deliveredOrders;
  final int pendingOrders;
  final List<Map<String, dynamic>> topProducts;
  final List<Map<String, dynamic>> ordersByStatus;

  AdminAnalytics({
    required this.totalSales,
    required this.totalOrders,
    required this.deliveredOrders,
    required this.pendingOrders,
    required this.topProducts,
    required this.ordersByStatus,
  });
}
