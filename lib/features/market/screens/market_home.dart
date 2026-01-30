import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../services/cart_service.dart';
import 'cart_screen.dart';
import 'checkout_screen.dart';
import 'product_details_screen.dart';
import 'wishlist_screen.dart';
import '../../../services/wishlist_service.dart';
import '../../orders/order_history_screen.dart';
import '../../../services/product_provider.dart';
import 'add_product_screen.dart'; // ✅ Import AddProductScreen

class MarketHome extends StatefulWidget {
  @override
  _MarketHomeState createState() => _MarketHomeState();
}

class _MarketHomeState extends State<MarketHome> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedCategory = 0;
  String _selectedSort = 'popular';
  String _selectedPriceRange = 'all';
  bool _isCartOpen = false;
  int _cartItemCount = 3;
  
  // ✅ Search state variable
  String _searchQuery = '';
  
  final List<Map<String, dynamic>> _products = [
    {
      'id': '1',
      'name': 'Tomato',
      'category': 'crops',
      'image': 'https://www.thespruce.com/thmb/ZsK25I6NhZJr9Y5Bxj3bGitaQL4=/5750x3827/filters:no_upscale():max_bytes(150000):strip_icc()/top-tomato-growing-tips-1402587-10-f09428178dbe4e64b88189ea97d831b8.jpg',
      'farmer': 'Green Valley Farms',
      'rating': 4.5,
      'reviews': 128,
      'price': 45.0,
      'unit': 'kg',
      'badge': null,
    },
    {
      'id': '2',
      'name': 'Potato',
      'category': 'crops',
      'image': 'https://www.epicgardening.com/wp-content/uploads/2023/05/potato-growth-stages-1200x667.jpeg',
      'farmer': 'Root Harvest',
      'rating': 4.2,
      'reviews': 95,
      'price': 30.0,
      'unit': 'kg',
      'badge': null,
    },
    {
      'id': '3',
      'name': 'Rice/Paddy',
      'category': 'crops',
      'image': 'https://guyanachronicle.com/wp-content/uploads/2016/10/Rice.jpg',
      'farmer': 'Paddy Fields',
      'rating': 4.7,
      'reviews': 210,
      'price': 60.0,
      'unit': 'kg',
      'badge': null,
    },
    {
      'id': '4',
      'name': 'NPK Fertilizer',
      'category': 'fertilizers',
      'image': 'https://vgrgardens.com/wp-content/uploads/2024/11/1-KG-8-1.png',
      'farmer': 'AgroChem Solutions',
      'rating': 4.4,
      'reviews': 76,
      'price': 450.0,
      'unit': 'bag',
      'badge': 'Fertilizer',
      'badgeColor': Color(0xFF8BC34A),
    },
    {
      'id': '5',
      'name': 'Organic Compost',
      'category': 'fertilizers',
      'image': 'https://m.media-amazon.com/images/I/81u7y8XgkXL.SL1440.jpg',
      'farmer': 'Green Earth Organics',
      'rating': 4.8,
      'reviews': 142,
      'price': 320.0,
      'unit': 'bag',
      'badge': 'Fertilizer',
      'badgeColor': Color(0xFF8BC34A),
    },
    {
      'id': '6',
      'name': 'Urea',
      'category': 'fertilizers',
      'image': 'https://i5.walmartimages.com/seo/Urea-Fertilizer-46-0-0-Plantco-Spray-Grade-Water-Soluble-Plant-Food-Indoor-Outdoor-Plants-Makes-36-Gallons-Foliar-Liquid_bf9cf46e-0f6d-42e3-9566-3567cabe357f.29e45d8d1161753773e8cfdd6a227ef7.jpeg',
      'farmer': 'National Fertilizers Ltd',
      'rating': 4.3,
      'reviews': 89,
      'price': 280.0,
      'unit': 'bag',
      'badge': 'Fertilizer',
      'badgeColor': Color(0xFF8BC34A),
    },
    {
      'id': '7',
      'name': 'Neem Oil Pesticide',
      'category': 'pesticides',
      'image': 'https://casadeamor.in/cdn/shop/products/casadeamorwatersolubleneemoilforplants.jpg?v=1644816522',
      'farmer': 'BioProtect Organics',
      'rating': 4.6,
      'reviews': 167,
      'price': 180.0,
      'unit': 'liter',
      'badge': 'Pesticide',
      'badgeColor': Color(0xFFFF9800),
    },
    {
      'id': '8',
      'name': 'Broad Spectrum Insecticide',
      'category': 'pesticides',
      'image': 'https://www.fertilome.com/ProductFiles/Broad-Spectrum-Insecticide-RTU-32oz-10293-Planogram-L.png',
      'farmer': 'CropShield Chemicals',
      'rating': 4.1,
      'reviews': 54,
      'price': 650.0,
      'unit': 'bottle',
      'badge': 'Pesticide',
      'badgeColor': Color(0xFFFF9800),
    },
    {
      'id': '9',
      'name': 'Copper Fungicide',
      'category': 'pesticides',
      'image': 'https://i5.walmartimages.com/asr/0cacaa4e-f9cd-4804-959d-ef6091f0af61.3d0a08c241fdd307494a1f850ebe164c.jpeg',
      'farmer': 'PlantCare Solutions',
      'rating': 4.5,
      'reviews': 73,
      'price': 420.0,
      'unit': 'packet',
      'badge': 'Pesticide',
      'badgeColor': Color(0xFFFF9800),
    },
    {
      'id': '10',
      'name': 'Maize',
      'category': 'crops',
      'image': 'https://www.healthbenefitstimes.com/glossary/wp-content/uploads/2020/10/Maize.jpg',
      'farmer': 'Golden Fields',
      'rating': 4.0,
      'reviews': 62,
      'price': 25.0,
      'unit': 'kg',
      'badge': null,
    },
    {
      'id': '11',
      'name': 'Wheat',
      'category': 'crops',
      'image': 'https://thepaleodiet.com/wp-content/uploads/2023/05/Wheat-Series-Part5-1560x1066.jpg',
      'farmer': 'Wheat Harvesters',
      'rating': 4.3,
      'reviews': 118,
      'price': 35.0,
      'unit': 'kg',
      'badge': null,
    },
    {
      'id': '12',
      'name': 'Apple',
      'category': 'crops',
      'image': 'https://www.thestatesman.com/wp-content/uploads/2022/09/The-Apple-cultivation-story-is-full-of-challenges-in-India-1.jpg',
      'farmer': 'Orchard Fresh',
      'rating': 4.7,
      'reviews': 189,
      'price': 90.0,
      'unit': 'kg',
      'badge': null,
    },
  ];

  final List<Map<String, dynamic>> _salesAnalytics = [
    {
      'product': 'Tomato',
      'views': 1248,
      'addToCart': 187,
      'conversion': 89,
      'revenue': 12450.0,
    },
    {
      'product': 'NPK Fertilizer',
      'views': 892,
      'addToCart': 134,
      'conversion': 67,
      'revenue': 30150.0,
    },
    {
      'product': 'Organic Compost',
      'views': 743,
      'addToCart': 98,
      'conversion': 52,
      'revenue': 16640.0,
    },
    {
      'product': 'Neem Oil',
      'views': 621,
      'addToCart': 87,
      'conversion': 45,
      'revenue': 8100.0,
    },
  ];

  final List<Map<String, dynamic>> _recentOrders = [
    {
      'id': '#ORD-7842',
      'product': 'Tomato (5kg)',
      'customer': 'Rahul Sharma',
      'amount': 225.0,
      'status': 'Completed',
      'statusColor': Color(0xFF4CAF50),
    },
    {
      'id': '#ORD-7841',
      'product': 'NPK Fertilizer (2 bags)',
      'customer': 'Priya Patel',
      'amount': 900.0,
      'status': 'Pending',
      'statusColor': Color(0xFFFFD700),
    },
    {
      'id': '#ORD-7840',
      'product': 'Neem Oil (5 liters)',
      'customer': 'Anil Kumar',
      'amount': 900.0,
      'status': 'Processing',
      'statusColor': Color(0xFF2196F3),
    },
    {
      'id': '#ORD-7839',
      'product': 'Wheat (15kg)',
      'customer': 'Sunita Singh',
      'amount': 525.0,
      'status': 'Completed',
      'statusColor': Color(0xFF4CAF50),
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cartService = Provider.of<CartService>(context);
    
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.eco, color: Colors.green),
            SizedBox(width: 8),
            Text(
              'FarmConnect',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 20,
                color: Colors.green,
              ),
            ),
          ],
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          // ✅ Order History navigation button
          IconButton(
            icon: Icon(Icons.receipt_long, color: Colors.green),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => OrderHistoryScreen()),
              );
            },
          ),
          // ✅ Wishlist navigation button
          IconButton(
            icon: Icon(Icons.favorite, color: Colors.red),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => WishlistScreen()),
              );
            },
          ),
          // Search icon
          IconButton(
            icon: Icon(Icons.search, color: Colors.green),
            onPressed: () {
              showSearch(
                context: context,
                delegate: ProductSearchDelegate(
                  products: _products,
                  onSelected: (query) {
                    setState(() {
                      _searchQuery = query;
                    });
                  },
                ),
              );
            },
          ),
          // Cart icon with badge
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart, color: Colors.green),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CartScreen()),
                  );
                },
              ),
              if (cartService.items.isNotEmpty)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    constraints: BoxConstraints(
                      minWidth: 14,
                      minHeight: 14,
                    ),
                    child: Text(
                      '${cartService.items.length}',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 8,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(50),
          child: Container(
            color: Colors.white,
            child: TabBar(
              controller: _tabController,
              indicatorColor: Colors.green,
              labelColor: Colors.green,
              unselectedLabelColor: Colors.grey,
              tabs: [
                Tab(text: 'For Sale'),
                Tab(text: 'For Sales'),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // For Sale Tab
          _buildForSaleTab(),
          // For Sales Tab
          _buildForSalesTab(),
        ],
      ),
    );
  }

  Widget _buildForSaleTab() {
    final filteredProducts = _getFilteredProducts();
    
    return SingleChildScrollView(
      child: Column(
        children: [
          // Category Filter
          Container(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                SizedBox(width: 16),
                _buildCategoryChip('All Products', 0),
                _buildCategoryChip('Crops', 1),
                _buildCategoryChip('Fertilizers', 2),
                _buildCategoryChip('Pesticides', 3),
                SizedBox(width: 16),
              ],
            ),
          ),
          
          // Filters
          Container(
            margin: EdgeInsets.all(16),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Sort by:', style: TextStyle(fontWeight: FontWeight.w500)),
                      DropdownButton<String>(
                        value: _selectedSort,
                        isExpanded: true,
                        underline: SizedBox(),
                        items: [
                          DropdownMenuItem(value: 'popular', child: Text('Most Popular')),
                          DropdownMenuItem(value: 'price-low', child: Text('Price: Low to High')),
                          DropdownMenuItem(value: 'price-high', child: Text('Price: High to Low')),
                          DropdownMenuItem(value: 'rating', child: Text('Highest Rated')),
                        ],
                        onChanged: (value) {
                          setState(() {
                            _selectedSort = value!;
                          });
                        },
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Price Range:', style: TextStyle(fontWeight: FontWeight.w500)),
                      DropdownButton<String>(
                        value: _selectedPriceRange,
                        isExpanded: true,
                        underline: SizedBox(),
                        items: [
                          DropdownMenuItem(value: 'all', child: Text('All Prices')),
                          DropdownMenuItem(value: '0-100', child: Text('Under ₹100')),
                          DropdownMenuItem(value: '100-500', child: Text('₹100 - ₹500')),
                          DropdownMenuItem(value: '500-1000', child: Text('₹500 - ₹1000')),
                          DropdownMenuItem(value: '1000+', child: Text('Over ₹1000')),
                        ],
                        onChanged: (value) {
                          setState(() {
                            _selectedPriceRange = value!;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Products Grid
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.75,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            padding: EdgeInsets.all(16),
            itemCount: filteredProducts.length,
            itemBuilder: (context, index) {
              final product = filteredProducts[index];
              return _buildProductCard(product);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildForSalesTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Tracker
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Product Tracker',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    // ✅ Updated "Add New Product" button
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => AddProductScreen()),
                        );
                      },
                      child: Text('Add New Product'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                GridView.count(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  crossAxisCount: 3,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  children: [
                    _buildTrackerStat('₹1,24,560', 'Total Revenue'),
                    _buildTrackerStat('42', 'Orders This Month'),
                    _buildTrackerStat('92%', 'Customer Satisfaction'),
                    _buildTrackerStat('4.2', 'Avg. Rating'),
                    _buildTrackerStat('18%', 'Conversion Rate'),
                    _buildTrackerStat('5.2%', 'Cart Abandonment'),
                  ],
                ),
                SizedBox(height: 20),
                Text('Sales Progress', style: TextStyle(fontWeight: FontWeight.w600)),
                SizedBox(height: 8),
                LinearProgressIndicator(
                  value: 0.75,
                  backgroundColor: Colors.grey[200],
                  color: Colors.green,
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(4),
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('0'),
                    Text('Monthly Goal: ₹50,000'),
                    Text('₹37,500'),
                  ],
                ),
              ],
            ),
          ),
          
          SizedBox(height: 20),
          
          // Sales Analytics
          GridView.count(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            crossAxisCount: 3,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            children: [
              _buildAnalyticsCard('₹1,24,560', 'Total Revenue'),
              _buildAnalyticsCard('42', 'Orders This Month'),
              _buildAnalyticsCard('₹2,965', 'Avg. Order Value'),
            ],
          ),
          
          SizedBox(height: 20),
          
          // Product Performance
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Product Performance',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 16),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columns: [
                      DataColumn(label: Text('Product')),
                      DataColumn(label: Text('Views')),
                      DataColumn(label: Text('Add to Cart')),
                      DataColumn(label: Text('Conversion')),
                      DataColumn(label: Text('Revenue')),
                    ],
                    rows: _salesAnalytics.map((analytic) {
                      return DataRow(cells: [
                        DataCell(Text(analytic['product'])),
                        DataCell(Text(analytic['views'].toString())),
                        DataCell(Text('${analytic['addToCart']} (${((analytic['addToCart'] / analytic['views']) * 100).toStringAsFixed(1)}%)')),
                        DataCell(Text('${analytic['conversion']} (${((analytic['conversion'] / analytic['views']) * 100).toStringAsFixed(1)}%)')),
                        DataCell(Text('₹${analytic['revenue'].toStringAsFixed(0)}')),
                      ]);
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
          
          SizedBox(height: 20),
          
          // Recent Orders
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Recent Orders',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 16),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columns: [
                      DataColumn(label: Text('Order ID')),
                      DataColumn(label: Text('Product')),
                      DataColumn(label: Text('Customer')),
                      DataColumn(label: Text('Amount')),
                      DataColumn(label: Text('Status')),
                    ],
                    rows: _recentOrders.map((order) {
                      return DataRow(cells: [
                        DataCell(Text(order['id'])),
                        DataCell(Text(order['product'])),
                        DataCell(Text(order['customer'])),
                        DataCell(Text('₹${order['amount']}')),
                        DataCell(Container(
                          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: order['statusColor'].withOpacity(0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            order['status'],
                            style: TextStyle(color: order['statusColor']),
                          ),
                        )),
                      ]);
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChip(String label, int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedCategory = index;
        });
      },
      child: Container(
        margin: EdgeInsets.only(right: 8),
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: _selectedCategory == index ? Colors.green : Colors.grey[200],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: _selectedCategory == index ? Colors.white : Colors.grey[700],
          ),
        ),
      ),
    );
  }

  // ✅ Product card with GestureDetector for navigation
  Widget _buildProductCard(Map<String, dynamic> product) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailsScreen(product: product),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            Stack(
              children: [
                Container(
                  height: 120,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(12),
                      topRight: Radius.circular(12),
                    ),
                    image: DecorationImage(
                      image: NetworkImage(product['image']),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                if (product['badge'] != null)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: product['badgeColor'],
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        product['badge'],
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            
            // Product Details
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product['name'],
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.person, size: 12, color: Colors.grey),
                        SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            product['farmer'],
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey[600],
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4),
                    Row(
                      children: [
                        Row(
                          children: List.generate(5, (index) {
                            if (index < product['rating'].floor()) {
                              return Icon(Icons.star, size: 12, color: Colors.amber);
                            } else if (index == product['rating'].floor() && product['rating'] % 1 != 0) {
                              return Icon(Icons.star_half, size: 12, color: Colors.amber);
                            } else {
                              return Icon(Icons.star_border, size: 12, color: Colors.amber);
                            }
                          }),
                        ),
                        SizedBox(width: 4),
                        Text(
                          '(${product['reviews']})',
                          style: TextStyle(fontSize: 11, color: Colors.grey),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    Text(
                      '₹${product['price']} / ${product['unit']}',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: Colors.green,
                      ),
                    ),
                    Spacer(),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            icon: Icon(Icons.add_shopping_cart, size: 18),
                            label: Text('Add to Cart'),
                            onPressed: () {
                              final cartService = Provider.of<CartService>(context, listen: false);
                              cartService.addItem(CartItem(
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
                              ));
                              
                              // Show a nice snackbar
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Row(
                                    children: [
                                      Icon(Icons.check_circle, color: Colors.white),
                                      SizedBox(width: 8),
                                      Text('${product['name']} added to cart!'),
                                    ],
                                  ),
                                  backgroundColor: Colors.green,
                                  behavior: SnackBarBehavior.floating,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              padding: EdgeInsets.symmetric(vertical: 8),
                            ),
                          ),
                        ),
                        SizedBox(width: 8),
                        // Update heart icon with wishlist functionality
                        Consumer<WishlistService>(
                          builder: (context, wishlist, _) {
                            final isFav = wishlist.isWishlisted(product['id']);
                            return IconButton(
                              icon: Icon(
                                isFav ? Icons.favorite : Icons.favorite_border,
                                size: 20,
                                color: isFav ? Colors.red : Colors.grey,
                              ),
                              onPressed: () {
                               wishlist.toggleWishlist(product);

                              },
                              style: IconButton.styleFrom(
                                backgroundColor: Colors.grey[200],
                                padding: EdgeInsets.all(8),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTrackerStat(String value, String label) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFFF8FAF8),
        borderRadius: BorderRadius.circular(8),
      ),
      padding: EdgeInsets.all(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.green,
            ),
          ),
          SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnalyticsCard(String value, String label) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Colors.green,
            ),
          ),
        ],
      ),
    );
  }

  // ✅ Updated filter function with search
  List<Map<String, dynamic>> _getFilteredProducts() {
    final providerProducts =
    Provider.of<ProductProvider>(context, listen: true).products;

    List<Map<String, dynamic>> filtered = [
      ..._products,          // existing hardcoded products
      ...providerProducts,   // farmer-added products
    ];

    // 🔍 SEARCH FILTER
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((p) =>
        p['name'].toLowerCase().contains(_searchQuery.toLowerCase())
      ).toList();
    }

    // 📂 CATEGORY FILTER
    if (_selectedCategory == 1) {
      filtered = filtered.where((p) => p['category'] == 'crops').toList();
    } else if (_selectedCategory == 2) {
      filtered = filtered.where((p) => p['category'] == 'fertilizers').toList();
    } else if (_selectedCategory == 3) {
      filtered = filtered.where((p) => p['category'] == 'pesticides').toList();
    }

    // 💰 PRICE FILTER
    if (_selectedPriceRange == '0-100') {
      filtered = filtered.where((p) => p['price'] <= 100).toList();
    } else if (_selectedPriceRange == '100-500') {
      filtered = filtered.where((p) => p['price'] > 100 && p['price'] <= 500).toList();
    } else if (_selectedPriceRange == '500-1000') {
      filtered = filtered.where((p) => p['price'] > 500 && p['price'] <= 1000).toList();
    } else if (_selectedPriceRange == '1000+') {
      filtered = filtered.where((p) => p['price'] > 1000).toList();
    }

    // 🔽 SORTING
    if (_selectedSort == 'price-low') {
      filtered.sort((a, b) => a['price'].compareTo(b['price']));
    } else if (_selectedSort == 'price-high') {
      filtered.sort((a, b) => b['price'].compareTo(a['price']));
    } else if (_selectedSort == 'rating') {
      filtered.sort((a, b) => b['rating'].compareTo(a['rating']));
    }

    return filtered;
  }
}

// ✅ Search Delegate Class
class ProductSearchDelegate extends SearchDelegate<String> {
  final List<Map<String, dynamic>> products;
  final Function(String) onSelected;

  ProductSearchDelegate({
    required this.products,
    required this.onSelected,
  });

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: Icon(Icons.clear),
        onPressed: () => query = '',
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.arrow_back),
      onPressed: () => close(context, ''),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    onSelected(query);
    close(context, query);
    return SizedBox();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final results = products.where((p) =>
      p['name'].toLowerCase().contains(query.toLowerCase())
    ).toList();

    return ListView(
      children: results.map((product) {
        return ListTile(
          leading: Image.network(
            product['image'],
            width: 40,
            height: 40,
            fit: BoxFit.cover,
          ),
          title: Text(product['name']),
          subtitle: Text('₹${product['price']} / ${product['unit']}'),
          onTap: () {
            query = product['name'];
            onSelected(query);
            close(context, query);
          },
        );
      }).toList(),
    );
  }
}