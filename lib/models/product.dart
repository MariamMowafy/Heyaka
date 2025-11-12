class Product {
  final String id;
  final String name;
  final String type;
  final double price;
  final List<String> images;
  final String description;
  final List<String> colors;
  final List<String> sizes;
  final String material;
  final int stock;
  final double rating;
  final int reviewsCount;

  Product({
    required this.id,
    required this.name,
    required this.type,
    required this.price,
    required this.images,
    required this.description,
    required this.colors,
    required this.sizes,
    required this.material,
    required this.stock,
    required this.rating,
    required this.reviewsCount,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String,
      name: json['name'] as String,
      type: json['type'] as String,
      price: (json['price'] as num).toDouble(),
      images: List<String>.from(json['images'] as List),
      description: json['description'] as String,
      colors: List<String>.from(json['colors'] as List),
      sizes: List<String>.from(json['sizes'] as List),
      material: json['material'] as String,
      stock: json['stock'] as int,
      rating: (json['rating'] as num).toDouble(),
      reviewsCount: json['reviewsCount'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'price': price,
      'images': images,
      'description': description,
      'colors': colors,
      'sizes': sizes,
      'material': material,
      'stock': stock,
      'rating': rating,
      'reviewsCount': reviewsCount,
    };
  }
}
