import 'package:flutter/material.dart';

class SalesHistoryScreen extends StatefulWidget {
  @override
  _SalesHistoryScreenState createState() => _SalesHistoryScreenState();
}

class _SalesHistoryScreenState extends State<SalesHistoryScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<String> _tabs = ['All', 'Pending', 'Completed', 'Cancelled'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Sales History'),
        backgroundColor: Colors.green,
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white.withOpacity(0.7),
          indicatorColor: Colors.white,
          indicatorWeight: 3,
          tabs: _tabs.map((tab) => Tab(text: tab)).toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildOrderList('All'),
          _buildOrderList('Pending'),
          _buildOrderList('Completed'),
          _buildOrderList('Cancelled'),
        ],
      ),
    );
  }

  Widget _buildOrderList(String status) {
    final orders = _getSampleOrders().where((order) => 
      status == 'All' || order['status'] == status
    ).toList();

    if (orders.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shopping_bag_outlined, size: 64, color: Colors.grey[400]),
            SizedBox(height: 16),
            Text(
              'No $status Orders',
              style: TextStyle(fontSize: 18, color: Colors.grey[600]),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: orders.length,
      itemBuilder: (context, index) {
        final order = orders[index];
        return _buildOrderCard(order);
      },
    );
  }

  Widget _buildOrderCard(Map<String, dynamic> order) {
    Color statusColor = _getStatusColor(order['status']);
    
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Order #${order['id']}',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    order['status'],
                    style: TextStyle(color: statusColor, fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(8),
                    image: DecorationImage(
                      image: NetworkImage(order['image']),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(order['product'], style: TextStyle(fontWeight: FontWeight.w500)),
                      SizedBox(height: 4),
                      Text(order['customer'], style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '₹${order['amount']}',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.green),
                    ),
                    SizedBox(height: 4),
                    Text(
                      order['date'],
                      style: TextStyle(fontSize: 11, color: Colors.grey[500]),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 12),
            Divider(),
            SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      // View details
                    },
                    child: Text('View Details'),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Colors.green),
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      // Take action based on status
                    },
                    child: Text(_getActionText(order['status'])),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Pending': return Colors.orange;
      case 'Completed': return Colors.green;
      case 'Cancelled': return Colors.red;
      default: return Colors.blue;
    }
  }

  String _getActionText(String status) {
    switch (status) {
      case 'Pending': return 'Process';
      case 'Completed': return 'Track';
      case 'Cancelled': return 'Reorder';
      default: return 'View';
    }
  }

  List<Map<String, dynamic>> _getSampleOrders() {
    return [
      {
        'id': 'ORD-7842',
        'product': 'Organic Tomatoes (5kg)',
        'customer': 'John Doe',
        'amount': '225.00',
        'date': '26 Jan 2026',
        'status': 'Completed',
        'image': 'https://images.unsplash.com/photo-1546470427-e212b7d31075?w=400',
      },
      {
        'id': 'ORD-7841',
        'product': 'NPK Fertilizer (2 bags)',
        'customer': 'Jane Smith',
        'amount': '900.00',
        'date': '25 Jan 2026',
        'status': 'Pending',
        'image': 'https://images.unsplash.com/photo-1586773860418-d37222d8fce3?w=400',
      },
      {
        'id': 'ORD-7840',
        'product': 'Neem Oil (5 liters)',
        'customer': 'Robert Brown',
        'amount': '900.00',
        'date': '24 Jan 2026',
        'status': 'Completed',
        'image': 'https://images.unsplash.com/photo-1615485290382-441e4d049cb5?w=400',
      },
      {
        'id': 'ORD-7839',
        'product': 'Organic Compost (1 bag)',
        'customer': 'Alice Johnson',
        'amount': '320.00',
        'date': '23 Jan 2026',
        'status': 'Cancelled',
        'image': 'https://images.unsplash.com/photo-1416879595882-3373a0480b5b?w=400',
      },
    ];
  }
}