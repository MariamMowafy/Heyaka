import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/theme.dart';
import '../../models/order.dart';
import '../../providers/order_provider.dart';
import '../../utils/constants.dart';
import '../../utils/formatters.dart';
import '../../widgets/custom_app_bar.dart';

class OrderDetailScreen extends StatelessWidget {
  final String orderId;

  const OrderDetailScreen({
    Key? key,
    required this.orderId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Order Details',
        showBackButton: true,
      ),
      body: Consumer<OrderProvider>(
        builder: (context, orderProvider, _) {
          final order = orderProvider.getOrderById(orderId);

          if (order == null) {
            return const Center(child: Text('Order not found'));
          }

          return SingleChildScrollView(
            child: Padding(
              padding: AppSpacing.p16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBoxes.h16,
                  // Order Header
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: Decorations.cardDecoration,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Order #${order.id}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  Formatters.formatDate(order.createdDate),
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppTheme.textLight,
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: _getStatusColor(order.status)
                                    .withOpacity(0.1),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                Formatters.formatOrderStatus(order.status),
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: _getStatusColor(order.status),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBoxes.h24,
                  // Order Items
                  Text(
                    'Items',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  SizedBoxes.h8,
                  Container(
                    decoration: Decorations.cardDecoration,
                    child: Column(
                      children: order.items.asMap().entries.map((entry) {
                        final item = entry.value;
                        final isLast = entry.key == order.items.length - 1;
                        return Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.productName,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBoxes.h8,
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Qty: ${item.quantity}',
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color: AppTheme.textLight,
                                            ),
                                          ),
                                          Text(
                                            'Color: ${Formatters.capitalizeFirstLetter(item.color)}',
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color: AppTheme.textLight,
                                            ),
                                          ),
                                          if (item.size != null)
                                            Text(
                                              'Size: ${item.size}',
                                              style: const TextStyle(
                                                fontSize: 12,
                                                color: AppTheme.textLight,
                                              ),
                                            ),
                                        ],
                                      ),
                                      Text(
                                        Formatters.formatCurrency(
                                          item.price * item.quantity,
                                        ),
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            if (!isLast) const Divider(height: 1),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                  SizedBoxes.h24,
                  // Shipping Address
                  Text(
                    'Shipping Address',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  SizedBoxes.h8,
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: Decorations.cardDecoration,
                    child: Row(
                      children: [
                        const Icon(Icons.location_on,
                            color: AppTheme.primaryColor),
                        SizedBoxes.w16,
                        Expanded(
                          child: Text(
                            order.shippingAddress,
                            style: const TextStyle(
                              color: AppTheme.textLight,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBoxes.h24,
                  // Order Summary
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
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Subtotal'),
                            Text(
                              Formatters.formatCurrency(order.total - 5.00),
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
                        const Divider(),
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
                              Formatters.formatCurrency(order.total),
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
                  // Timeline
                  Text(
                    'Status Timeline',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  SizedBoxes.h16,
                  _buildTimeline(order),
                  SizedBoxes.h24,
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTimeline(Order order) {
    return Container(
      decoration: Decorations.cardDecoration,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        children: [
          _buildTimelineItem(
            'Ordered',
            Formatters.formatDateTime(order.createdDate),
            true,
            true,
          ),
          if (order.status != 'pending')
            _buildTimelineItem(
              'Processing',
              'In progress',
              true,
              order.status != 'processing',
            ),
          if (order.status == 'shipped' || order.status == 'delivered')
            _buildTimelineItem(
              'Shipped',
              order.shippedDate != null
                  ? Formatters.formatDateTime(order.shippedDate!)
                  : 'In transit',
              true,
              order.status == 'delivered',
            ),
          if (order.status == 'delivered')
            _buildTimelineItem(
              'Delivered',
              order.deliveryDate != null
                  ? Formatters.formatDateTime(order.deliveryDate!)
                  : 'Delivered',
              true,
              true,
            ),
        ],
      ),
    );
  }

  Widget _buildTimelineItem(
    String title,
    String subtitle,
    bool showConnector,
    bool isCompleted,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isCompleted
                    ? AppTheme.successColor
                    : AppTheme.textLight.withOpacity(0.3),
              ),
              child: isCompleted
                  ? const Icon(Icons.check,
                      size: 14, color: Colors.white)
                  : null,
            ),
            if (showConnector)
              Container(
                width: 2,
                height: 40,
                color: isCompleted ? AppTheme.successColor : Colors.grey[300],
              ),
          ],
        ),
        SizedBoxes.w16,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppTheme.textLight,
                ),
              ),
              SizedBoxes.h16,
            ],
          ),
        ),
      ],
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'pending':
        return AppTheme.warningColor;
      case 'processing':
        return Colors.blue;
      case 'shipped':
        return Colors.purple;
      case 'delivered':
        return AppTheme.successColor;
      default:
        return AppTheme.textLight;
    }
  }
}
