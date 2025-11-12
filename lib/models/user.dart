class User {
  final String id;
  final String email;
  final String name;
  final List<String> addresses;
  final List<String> wishlist;

  User({
    required this.id,
    required this.email,
    required this.name,
    required this.addresses,
    required this.wishlist,
  });

  User copyWith({
    String? id,
    String? email,
    String? name,
    List<String>? addresses,
    List<String>? wishlist,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      addresses: addresses ?? this.addresses,
      wishlist: wishlist ?? this.wishlist,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'addresses': addresses,
      'wishlist': wishlist,
    };
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      email: json['email'] as String,
      name: json['name'] as String,
      addresses: List<String>.from(json['addresses'] as List? ?? []),
      wishlist: List<String>.from(json['wishlist'] as List? ?? []),
    );
  }
}
