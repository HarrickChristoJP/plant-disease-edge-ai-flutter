import 'package:flutter/material.dart';

class MarketConstants {
  // Categories
  static const List<Map<String, dynamic>> categories = [
    {'name': 'All Products', 'icon': 'all_inclusive', 'color': 'blue'},
    {'name': 'Crops', 'icon': 'eco', 'color': 'green'},
    {'name': 'Fertilizers', 'icon': 'grass', 'color': 'orange'},
    {'name': 'Pesticides', 'icon': 'bug_report', 'color': 'red'},
    {'name': 'Seeds', 'icon': 'spa', 'color': 'purple'},
    {'name': 'Tools', 'icon': 'build', 'color': 'brown'},
  ];

  // Sample Products
  static const List<Map<String, dynamic>> sampleProducts = [
    {
      'id': '1',
      'name': 'Organic Tomatoes',
      'price': 45.0,
      'unit': 'kg',
      'farmer': 'Green Valley Farms',
      'category': 'Crops',
      'rating': 4.5,
      'reviewCount': 128,
      'image': 'https://images.unsplash.com/photo-1546470427-e212b7d31075?w=400',
      'badge': 'Premium',
      'isFavorite': false,
      'description': 'Fresh organic tomatoes grown with sustainable farming practices',
      'stock': 150,
      'deliveryTime': '1-2 days',
      'farmerRating': 4.8,
    },
    {
      'id': '2',
      'name': 'Fresh Potatoes',
      'price': 30.0,
      'unit': 'kg',
      'farmer': 'Root Harvest Co.',
      'category': 'Crops',
      'rating': 4.2,
      'reviewCount': 95,
      'image': 'https://images.unsplash.com/photo-1518977676601-b53f82aba655?w=400',
      'badge': 'Local',
      'isFavorite': true,
      'description': 'Premium quality potatoes from local farms',
      'stock': 200,
      'deliveryTime': '1-2 days',
      'farmerRating': 4.6,
    },
    {
      'id': '3',
      'name': 'NPK Fertilizer',
      'price': 450.0,
      'unit': 'bag',
      'farmer': 'AgroChem Solutions',
      'category': 'Fertilizers',
      'rating': 4.4,
      'reviewCount': 76,
      'image': 'https://images.unsplash.com/photo-1586773860418-d37222d8fce3?w=400',
      'badge': 'Best Seller',
      'isFavorite': false,
      'description': 'Balanced NPK fertilizer for optimal plant growth',
      'stock': 50,
      'deliveryTime': '2-3 days',
      'farmerRating': 4.5,
    },
  ];

  // Sort Options
  static const List<String> sortOptions = [
    'Most Popular',
    'Price: Low to High',
    'Price: High to Low',
    'Highest Rated',
  ];

  // Price Ranges
  static const List<String> priceRanges = [
    'All Prices',
    'Under ₹100',
    '₹100 - ₹500',
    '₹500 - ₹1000',
    'Over ₹1000',
  ];

  // Badge Colors
  static Color getBadgeColor(String badge) {
    switch (badge) {
      case 'Premium': return Colors.purple;
      case 'Organic': return Colors.green;
      case 'Best Seller': return Colors.orange;
      case 'Local': return Colors.blue;
      case 'Eco-Friendly': return Colors.teal;
      default: return Colors.green;
    }
  }

  // Helper to get Color from string
  static Color getColorFromString(String colorName) {
    switch (colorName) {
      case 'blue': return Colors.blue;
      case 'green': return Colors.green;
      case 'orange': return Colors.orange;
      case 'red': return Colors.red;
      case 'purple': return Colors.purple;
      case 'brown': return Colors.brown;
      case 'teal': return Colors.teal;
      default: return Colors.grey;
    }
  }

  // Helper to get IconData from string
  static IconData getIconFromString(String iconName) {
    switch (iconName) {
      case 'all_inclusive': return Icons.all_inclusive;
      case 'eco': return Icons.eco;
      case 'grass': return Icons.grass;
      case 'bug_report': return Icons.bug_report;
      case 'spa': return Icons.spa;
      case 'build': return Icons.build;
      default: return Icons.category;
    }
  }
}