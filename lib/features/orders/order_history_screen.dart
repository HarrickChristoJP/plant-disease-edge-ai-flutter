import 'package:flutter/material.dart';
import '../../models/order_model.dart';

class OrderHistoryScreen extends StatelessWidget {
  final List<OrderModel> orders = [
    OrderModel(
      id: 'ORD-001',
      total: 540,
      status: 'Delivered',
      date: DateTime.now().subtract(Duration(days: 2)),
    ),
    OrderModel(
      id: 'ORD-002',
      total: 1200,
      status: 'Processing',
      date: DateTime.now().subtract(Duration(days: 1)),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Order History'),
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          return Card(
            margin: EdgeInsets.all(12),
            child: ListTile(
              title: Text(order.id),
              subtitle: Text(
                '${order.status} • ${order.date.toLocal().toString().split(' ')[0]}',
              ),
              trailing: Text(
                '₹${order.total}',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
