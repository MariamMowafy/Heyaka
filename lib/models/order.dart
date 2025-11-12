class OrderItem {
  final String productId;
  final String productName;
  final int quantity;
  final double price;
  final String color;
  final String? size;

  OrderItem({
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.price,
    required this.color,
    this.size,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      productId: json['productId'] as String,
      productName: json['productName'] as String,
      quantity: json['quantity'] as int,
      price: (json['price'] as num).toDouble(),
      color: json['color'] as String,
      size: json['size'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'productName': productName,
      'quantity': quantity,
      'price': price,
      'color': color,
      'size': size,
    };
  }
}

class Order {
  final String id;
  final String userId;
  final List<OrderItem> items;
  final double total;
  final String status;
  final String shippingAddress;
  final DateTime createdDate;
  final DateTime? deliveryDate;
  final DateTime? shippedDate;

  Order({
    required this.id,
    required this.userId,
    required this.items,
    required this.total,
    required this.status,
    required this.shippingAddress,
    required this.createdDate,
    this.deliveryDate,
    this.shippedDate,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] as String,
      userId: json['userId'] as String,
      items: (json['items'] as List)
          .map((e) => OrderItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num).toDouble(),
      status: json['status'] as String,
      shippingAddress: json['shippingAddress'] as String,
      createdDate: DateTime.parse(json['createdDate'] as String),
      deliveryDate: json['deliveryDate'] != null
          ? DateTime.parse(json['deliveryDate'] as String)
          : null,
      shippedDate: json['shippedDate'] != null
          ? DateTime.parse(json['shippedDate'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'items': items.map((e) => e.toJson()).toList(),
      'total': total,
      'status': status,
      'shippingAddress': shippingAddress,
      'createdDate': createdDate.toIso8601String(),
      'deliveryDate': deliveryDate?.toIso8601String(),
      'shippedDate': shippedDate?.toIso8601String(),
    };
  }
}
