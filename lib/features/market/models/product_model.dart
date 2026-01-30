class Product {
  final String id;
  final String name;
  final double price;
  final String unit;
  final String farmer;
  final String category;
  final double rating;
  final int reviewCount;
  final String image;
  final String? badge;
  bool isFavorite;
  final String description;
  final int stock;
  final String deliveryTime;
  final double farmerRating;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.unit,
    required this.farmer,
    required this.category,
    required this.rating,
    required this.reviewCount,
    required this.image,
    this.badge,
    this.isFavorite = false,
    required this.description,
    required this.stock,
    required this.deliveryTime,
    required this.farmerRating,
  });
}

class CartItem {
  final String id;
  final String name;
  final double price;
  final String unit;
  final String image;
  int quantity;

  CartItem({
    required this.id,
    required this.name,
    required this.price,
    required this.unit,
    required this.image,
    this.quantity = 1,
  });

  double get totalPrice => price * quantity;
}

class Order {
  final String id;
  final String customerName;
  final String address;
  final double totalAmount;
  final String status;
  final DateTime orderDate;
  final List<CartItem> items;
  final String? paymentMethod;
  final String? deliveryOption;

  Order({
    required this.id,
    required this.customerName,
    required this.address,
    required this.totalAmount,
    required this.status,
    required this.orderDate,
    required this.items,
    this.paymentMethod,
    this.deliveryOption,
  });
}

class Category {
  final String name;
  final String icon;
  final String color;

  Category({
    required this.name,
    required this.icon,
    required this.color,
  });
}