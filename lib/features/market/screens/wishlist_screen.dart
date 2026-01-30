import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../services/cart_service.dart';
import '../../../services/wishlist_service.dart';

class WishlistScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final wishlist = Provider.of<WishlistService>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('My Wishlist'),
        backgroundColor: Colors.green,
      ),
      body: wishlist.items.isEmpty
          ? Center(
              child: Text(
                'No items in wishlist ❤️',
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              itemCount: wishlist.items.length,
              itemBuilder: (context, index) {
                final product = wishlist.items[index];

                return ListTile(
                  leading: Image.network(
                    product['image'],
                    width: 40,
                    height: 40,
                    fit: BoxFit.cover,
                  ),
                  title: Text(product['name']),
                  subtitle: Text('₹${product['price']} / ${product['unit']}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.add_shopping_cart, color: Colors.green),
                        onPressed: () {
                          Provider.of<CartService>(context, listen: false).addItem(
                            CartItem(
                              id: product['id'],
                              name: product['name'],
                              image: product['image'],
                              price: product['price'],
                              unit: product['unit'],
                              category: product['category'],
                              farmer: product['farmer'],
                              rating: product['rating'],
                              reviews: product['reviews'],
                              quantity: 1,
                            ),
                          );

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('${product['name']} added to cart')),
                          );
                        },
                      ),
                      IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: () {
                          wishlist.toggleWishlist(product);
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}