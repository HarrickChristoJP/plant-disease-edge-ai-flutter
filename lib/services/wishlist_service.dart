import 'package:flutter/foundation.dart';

class WishlistService extends ChangeNotifier {
  final Set<Map<String, dynamic>> _wishlist = {};

  bool isWishlisted(String productId) {
    return _wishlist.any((p) => p['id'] == productId);
  }

  void toggleWishlist(Map<String, dynamic> product) {
    final exists = _wishlist.any((p) => p['id'] == product['id']);
    if (exists) {
      _wishlist.removeWhere((p) => p['id'] == product['id']);
    } else {
      _wishlist.add(product);
    }
    notifyListeners();
  }

  List<Map<String, dynamic>> get items => _wishlist.toList();

  void clearWishlist() {
    _wishlist.clear();
    notifyListeners();
  }

  // Optional: Get wishlist count
  int get count => _wishlist.length;

  // Optional: Remove item by ID
  void removeById(String productId) {
    _wishlist.removeWhere((p) => p['id'] == productId);
    notifyListeners();
  }

  // Optional: Check if wishlist contains specific product
  bool containsProduct(String productId) {
    return _wishlist.any((p) => p['id'] == productId);
  }
}