import 'package:flutter/material.dart';

class CartItem {
  final String id;
  final String name;
  final String image;
  final double price;
  final String unit;
  final String category;
  final String? farmer;
  final double? rating;
  final int? reviews;
  int quantity;

  CartItem({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.unit,
    this.category = 'crops',
    this.farmer,
    this.rating,
    this.reviews,
    this.quantity = 1,
  });

  double get totalPrice => price * quantity;
  String get formattedPrice => '₹${price.toStringAsFixed(2)}';
  String get formattedTotal => '₹${totalPrice.toStringAsFixed(2)}';
  
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'image': image,
      'price': price,
      'unit': unit,
      'category': category,
      'farmer': farmer,
      'rating': rating,
      'reviews': reviews,
      'quantity': quantity,
    };
  }
}

class CartService extends ChangeNotifier {
  // 🔴 FIXED: Use private list with getter
  final List<CartItem> _items = [];
  
  List<CartItem> get items => List.unmodifiable(_items);
  
  double get cartTotal {
    return _items.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  bool get isEmpty => _items.isEmpty;
  bool get isNotEmpty => _items.isNotEmpty;
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);
  int get uniqueItemCount => _items.length;
  String get formattedCartTotal => '₹${cartTotal.toStringAsFixed(2)}';

  // 🔴 FIXED: Improved addItem with quantity handling
  void addItem(CartItem item) {
    final existingIndex = _items.indexWhere((i) => i.id == item.id);
    
    if (existingIndex != -1) {
      // 🔴 FIXED: Add the new quantity to existing item
      _items[existingIndex].quantity += item.quantity;
    } else {
      _items.add(item);
    }
    
    notifyListeners();
  }

  // 🔴 FIXED: Added missing increase/decrease methods
  void increaseQuantity(String id) {
    final index = _items.indexWhere((item) => item.id == id);
    if (index >= 0) {
      _items[index].quantity++;
      notifyListeners();
    }
  }

  void decreaseQuantity(String id) {
    final index = _items.indexWhere((item) => item.id == id);
    if (index >= 0) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
      } else {
        _items.removeAt(index);
      }
      notifyListeners();
    }
  }

  void removeItem(String id) {
    _items.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
  
  void updateQuantity(String id, int newQuantity) {
    if (newQuantity < 1) {
      removeItem(id);
      return;
    }
    
    final index = _items.indexWhere((item) => item.id == id);
    if (index != -1) {
      _items[index].quantity = newQuantity;
      notifyListeners();
    }
  }

  // 🔴 ADDED: Check if item exists in cart
  bool containsItem(String id) {
    return _items.any((item) => item.id == id);
  }

  // 🔴 ADDED: Get item quantity
  int getItemQuantity(String id) {
    final index = _items.indexWhere((item) => item.id == id);
    return index >= 0 ? _items[index].quantity : 0;
  }
}