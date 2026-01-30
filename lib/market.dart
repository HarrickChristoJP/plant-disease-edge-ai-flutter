import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class EnhancedMarketPage extends StatefulWidget {
  @override
  _EnhancedMarketPageState createState() => _EnhancedMarketPageState();
}

class _EnhancedMarketPageState extends State<EnhancedMarketPage> 
    with SingleTickerProviderStateMixin {
  int _currentTab = 0;
  String _selectedCategory = 'All Products';
  int _cartCount = 3;
  bool _isCartOpen = false;
  bool _isCheckoutOpen = false;
  int _checkoutStep = 0;
  late TabController _tabController;
  final ScrollController _scrollController = ScrollController();
  bool _showSearchBar = false;
  String _searchQuery = '';
  double _cartTotal = 540.0;

  // Enhanced categories with icons
  final List<Map<String, dynamic>> _categories = [
    {'name': 'All Products', 'icon': Icons.all_inclusive, 'color': Colors.blue},
    {'name': 'Crops', 'icon': Icons.eco, 'color': Colors.green},
    {'name': 'Fertilizers', 'icon': Icons.grass, 'color': Colors.orange},
    {'name': 'Pesticides', 'icon': Icons.bug_report, 'color': Colors.red},
    {'name': 'Seeds', 'icon': Icons.spa, 'color': Colors.purple},
    {'name': 'Tools', 'icon': Icons.build, 'color': Colors.brown},
  ];

  final List<String> _tabs = ['For Sale', 'My Sales'];
  
  // Enhanced product data
  final List<Map<String, dynamic>> _products = [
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
    {
      'id': '4',
      'name': 'Organic Neem Oil',
      'price': 180.0,
      'unit': 'liter',
      'farmer': 'BioProtect Organics',
      'category': 'Pesticides',
      'rating': 4.6,
      'reviewCount': 167,
      'image': 'https://images.unsplash.com/photo-1615485290382-441e4d049cb5?w=400',
      'badge': 'Organic',
      'isFavorite': true,
      'description': '100% natural neem oil for pest control',
      'stock': 75,
      'deliveryTime': '1-3 days',
      'farmerRating': 4.9,
    },
    {
      'id': '5',
      'name': 'Basmati Rice',
      'price': 60.0,
      'unit': 'kg',
      'farmer': 'Paddy Fields Ltd.',
      'category': 'Crops',
      'rating': 4.7,
      'reviewCount': 210,
      'image': 'https://images.unsplash.com/photo-1586201375761-83865001e31c?w=400',
      'badge': 'Premium',
      'isFavorite': false,
      'description': 'Aromatic basmati rice with long grains',
      'stock': 100,
      'deliveryTime': '2-4 days',
      'farmerRating': 4.7,
    },
    {
      'id': '6',
      'name': 'Organic Compost',
      'price': 320.0,
      'unit': 'bag',
      'farmer': 'Green Earth Organics',
      'category': 'Fertilizers',
      'rating': 4.8,
      'reviewCount': 142,
      'image': 'https://images.unsplash.com/photo-1416879595882-3373a0480b5b?w=400',
      'badge': 'Eco-Friendly',
      'isFavorite': true,
      'description': 'Rich organic compost for healthy soil',
      'stock': 30,
      'deliveryTime': '3-5 days',
      'farmerRating': 4.8,
    },
  ];

  final List<Map<String, dynamic>> _cartItems = [
    {
      'id': '1',
      'name': 'Organic Tomatoes',
      'price': 45.0,
      'unit': 'kg',
      'image': 'https://images.unsplash.com/photo-1546470427-e212b7d31075?w=400',
      'quantity': 2,
    },
    {
      'id': '3',
      'name': 'NPK Fertilizer',
      'price': 450.0,
      'unit': 'bag',
      'image': 'https://images.unsplash.com/photo-1586773860418-d37222d8fce3?w=400',
      'quantity': 1,
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
    _tabController.addListener(_handleTabSelection);
    _updateCartCount();
  }

  void _handleTabSelection() {
    if (_tabController.indexIsChanging) {
      setState(() {
        _currentTab = _tabController.index;
      });
    }
  }

  void _updateCartCount() {
    _cartCount = _cartItems.fold(0, (int sum, item) => sum + (item['quantity'] as int));
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8FAFC),
      body: Stack(
        children: [
          NestedScrollView(
            controller: _scrollController,
            headerSliverBuilder: (context, innerBoxIsScrolled) {
              return [
                _buildAppBar(innerBoxIsScrolled),
                if (_currentTab == 0) _buildCategorySection(),
                if (_currentTab == 0) _buildFilterSection(),
              ];
            },
            body: TabBarView(
              controller: _tabController,
              children: [
                _buildForSaleTab(),
                _buildMySalesTab(),
              ],
            ),
          ),
          
          // Enhanced Cart Sidebar with animations
          AnimatedPositioned(
            duration: Duration(milliseconds: 300),
            right: _isCartOpen ? 0 : -MediaQuery.of(context).size.width * 0.85,
            top: 0,
            bottom: 0,
            child: _buildEnhancedCartSidebar(),
          ),
          
          // Enhanced Checkout Modal
          if (_isCheckoutOpen) _buildEnhancedCheckoutModal(),
          
          // Overlay with blur effect
          if (_isCartOpen || _isCheckoutOpen)
            GestureDetector(
              onTap: () {
                setState(() {
                  _isCartOpen = false;
                  _isCheckoutOpen = false;
                });
              },
              child: BackdropFilter(
                filter: ColorFilter.mode(
                  Colors.black.withOpacity(0.5),
                  BlendMode.darken,
                ),
                child: Container(
                  color: Colors.black.withOpacity(0.3),
                  width: double.infinity,
                  height: double.infinity,
                ),
              ),
            ),
        ],
      ),
      floatingActionButton: _currentTab == 1 ? _buildAddProductFAB() : null,
    );
  }

  Widget _buildAppBar(bool innerBoxIsScrolled) {
    return SliverAppBar(
      expandedHeight: _showSearchBar ? 120.0 : 160.0,
      floating: false,
      pinned: true,
      snap: false,
      elevation: 4,
      backgroundColor: Colors.green,
      flexibleSpace: FlexibleSpaceBar(
        background: _buildHeaderContent(),
      ),
      title: _showSearchBar ? _buildSearchField() : null,
      leading: _showSearchBar ? IconButton(
        icon: Icon(Icons.arrow_back),
        onPressed: () {
          setState(() {
            _showSearchBar = false;
            _searchQuery = '';
          });
        },
      ) : null,
      actions: _showSearchBar ? [] : [
        IconButton(
          icon: Icon(Icons.search),
          onPressed: () {
            setState(() {
              _showSearchBar = true;
            });
          },
        ),
        _buildCartButton(),
      ],
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(48),
        child: Container(
          color: Colors.white,
          child: TabBar(
            controller: _tabController,
            labelColor: Colors.green,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.green,
            indicatorWeight: 3,
            tabs: _tabs.map((tab) => Tab(text: tab)).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderContent() {
    return Container(
      padding: EdgeInsets.fromLTRB(16, 50, 16, 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.green.shade700, Colors.green.shade500],
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: Colors.white,
                child: Icon(Icons.eco, color: Colors.green, size: 24),
              ),
              SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'FarmConnect',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    'Fresh from farm to table',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ),
              Spacer(),
              if (!_showSearchBar) _buildCartButton(),
            ],
          ),
          SizedBox(height: 16),
          if (!_showSearchBar) ...[
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Row(
                children: [
                  Icon(Icons.search, color: Colors.green),
                  SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search for products, farmers...',
                        border: InputBorder.none,
                      ),
                      onChanged: (value) {
                        setState(() {
                          _searchQuery = value;
                        });
                      },
                    ),
                  ),
                  if (_searchQuery.isNotEmpty)
                    IconButton(
                      icon: Icon(Icons.clear, size: 18),
                      onPressed: () {
                        setState(() {
                          _searchQuery = '';
                        });
                      },
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return Container(
      height: 40,
      child: TextField(
        autofocus: true,
        decoration: InputDecoration(
          hintText: 'Search products...',
          border: InputBorder.none,
          hintStyle: TextStyle(color: Colors.white70),
        ),
        style: TextStyle(color: Colors.white),
        onChanged: (value) {
          setState(() {
            _searchQuery = value;
          });
        },
      ),
    );
  }

  Widget _buildCartButton() {
    return Stack(
      children: [
        IconButton(
          icon: Icon(Icons.shopping_cart, color: Colors.white),
          onPressed: () {
            setState(() {
              _isCartOpen = true;
            });
          },
        ),
        if (_cartCount > 0)
          Positioned(
            right: 8,
            top: 8,
            child: Container(
              padding: EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(8),
              ),
              constraints: BoxConstraints(
                minWidth: 16,
                minHeight: 16,
              ),
              child: Text(
                '$_cartCount',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildCategorySection() {
    return SliverToBoxAdapter(
      child: Container(
        color: Colors.white,
        padding: EdgeInsets.symmetric(vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Categories',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            SizedBox(height: 12),
            Container(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 8),
                itemCount: _categories.length,
                itemBuilder: (context, index) {
                  final category = _categories[index];
                  return _buildCategoryItem(category);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryItem(Map<String, dynamic> category) {
    bool isSelected = _selectedCategory == category['name'];
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedCategory = category['name'];
        });
      },
      child: Container(
        width: 80,
        margin: EdgeInsets.symmetric(horizontal: 4),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? (category['color'] as Color).withOpacity(0.1) : Colors.grey[50],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? category['color'] as Color : Colors.transparent,
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(category['icon'] as IconData, 
                color: isSelected ? category['color'] as Color : Colors.grey, size: 24),
            SizedBox(height: 8),
            Text(
              category['name'],
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: isSelected ? category['color'] as Color : Colors.grey[700],
              ),
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterSection() {
    return SliverToBoxAdapter(
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        height: _selectedCategory == 'All Products' ? 100 : 60,
        color: Colors.white,
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Filter Products',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                Text(
                  '${_getFilteredProducts().length} products',
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
              ],
            ),
            SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildFilterDropdown(
                    'Sort by',
                    ['Most Popular', 'Price: Low to High', 'Price: High to Low', 'Highest Rated'],
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _buildFilterDropdown(
                    'Price Range',
                    ['All Prices', 'Under ₹100', '₹100 - ₹500', '₹500 - ₹1000', 'Over ₹1000'],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterDropdown(String label, List<String> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
        SizedBox(height: 4),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[300]!),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: options.first,
              items: options.map((option) {
                return DropdownMenuItem(
                  value: option,
                  child: Text(option, style: TextStyle(fontSize: 14)),
                );
              }).toList(),
              onChanged: (value) {},
              isExpanded: true,
              icon: Icon(Icons.arrow_drop_down, color: Colors.green),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildForSaleTab() {
    final filteredProducts = _getFilteredProducts();
    
    if (filteredProducts.isEmpty) {
      return _buildEmptyState();
    }
    
    return GridView.builder(
      padding: EdgeInsets.all(16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.75,
      ),
      itemCount: filteredProducts.length,
      itemBuilder: (context, index) {
        return _buildEnhancedProductCard(filteredProducts[index]);
      },
    );
  }

  List<Map<String, dynamic>> _getFilteredProducts() {
    List<Map<String, dynamic>> filteredProducts = _products;
    
    if (_selectedCategory != 'All Products') {
      filteredProducts = _products
          .where((product) => product['category'] == _selectedCategory)
          .toList();
    }
    
    if (_searchQuery.isNotEmpty) {
      filteredProducts = filteredProducts
          .where((product) => product['name']
              .toString()
              .toLowerCase()
              .contains(_searchQuery.toLowerCase()))
          .toList();
    }
    
    return filteredProducts;
  }

  Widget _buildEnhancedProductCard(Map<String, dynamic> product) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product Image with Badge
              Container(
                height: 120,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                  image: DecorationImage(
                    image: NetworkImage(product['image'] as String),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Stack(
                  children: [
                    // Gradient Overlay
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.1),
                          ],
                        ),
                      ),
                    ),
                    
                    // Badge
                    if (product['badge'] != null)
                      Positioned(
                        top: 8,
                        left: 8,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: _getBadgeColor(product['badge'] as String),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            product['badge'] as String,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    
                    // Favorite Button
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          icon: Icon(
                            product['isFavorite'] as bool ? Icons.favorite : Icons.favorite_border,
                            size: 16,
                            color: (product['isFavorite'] as bool) ? Colors.red : Colors.grey,
                          ),
                          onPressed: () {
                            _toggleFavorite(product['id'] as String);
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              // Product Details
              Padding(
                padding: EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product['name'] as String,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 4),
                    
                    // Farmer Info
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 10,
                          backgroundColor: Colors.green.shade100,
                          child: Icon(Icons.person, size: 10, color: Colors.green),
                        ),
                        SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            product['farmer'] as String,
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 11,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 6),
                    
                    // Rating
                    Row(
                      children: [
                        RatingBar.builder(
                          initialRating: (product['rating'] as num).toDouble(),
                          minRating: 1,
                          direction: Axis.horizontal,
                          allowHalfRating: true,
                          itemCount: 5,
                          itemSize: 12,
                          itemBuilder: (context, _) => Icon(
                            Icons.star,
                            color: Colors.amber,
                          ),
                          onRatingUpdate: (rating) {},
                          ignoreGestures: true,
                        ),
                        SizedBox(width: 4),
                        Text(
                          '(${product['reviewCount']})',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 6),
                    
                    // Price and Action
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '₹${product['price']} / ${product['unit']}',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16,
                                  color: Colors.green.shade700,
                                ),
                              ),
                              Text(
                                'Stock: ${product['stock']}',
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.grey[500],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: IconButton(
                            icon: Icon(Icons.add, size: 18, color: Colors.white),
                            onPressed: () {
                              _addToCart(product);
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getBadgeColor(String badge) {
    switch (badge) {
      case 'Premium': return Colors.purple;
      case 'Organic': return Colors.green;
      case 'Best Seller': return Colors.orange;
      case 'Local': return Colors.blue;
      case 'Eco-Friendly': return Colors.teal;
      default: return Colors.green;
    }
  }

  void _toggleFavorite(String productId) {
    setState(() {
      final product = _products.firstWhere((p) => p['id'] == productId);
      product['isFavorite'] = !(product['isFavorite'] as bool);
    });
  }

  void _addToCart(Map<String, dynamic> product) {
    setState(() {
      _cartCount++;
      // Add to cart logic here
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product['name']} added to cart!'),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, size: 64, color: Colors.grey[400]),
          SizedBox(height: 16),
          Text(
            'No products found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Try adjusting your search or filter',
            style: TextStyle(color: Colors.grey[500]),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _selectedCategory = 'All Products';
                _searchQuery = '';
              });
            },
            child: Text('Clear Filters'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
            ),
          ),
        ],
      ),
    );
  }

  // Enhanced Sales Tab with more features
  Widget _buildMySalesTab() {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: _buildSalesOverview()),
        SliverToBoxAdapter(child: _buildQuickStats()),
        SliverToBoxAdapter(child: _buildPerformanceChart()),
        SliverToBoxAdapter(child: _buildRecentOrders()),
      ],
    );
  }

  Widget _buildSalesOverview() {
    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.green.shade700, Colors.green.shade500],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.green.withOpacity(0.3),
            blurRadius: 15,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Sales Overview',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  '₹1,24,560',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  'Total Revenue',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.trending_up, size: 40, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStats() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: [
          _buildStatCard('42', 'Orders', Icons.shopping_cart, Colors.blue),
          _buildStatCard('92%', 'Satisfaction', Icons.sentiment_satisfied, Colors.green),
          _buildStatCard('18%', 'Conversion', Icons.trending_up, Colors.orange),
          _buildStatCard('5.2%', 'Abandonment', Icons.shopping_cart_outlined, Colors.red),
        ],
      ),
    );
  }

  Widget _buildStatCard(String value, String label, IconData icon, Color color) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPerformanceChart() {
    return Card(
      margin: EdgeInsets.all(16),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Performance Analytics',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 16),
            Container(
              height: 200,
              child: _buildDummyChart(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDummyChart() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.green.shade50, Colors.white],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.analytics, size: 48, color: Colors.green),
            SizedBox(height: 12),
            Text(
              'Sales Analytics Chart',
              style: TextStyle(
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Interactive chart showing sales performance',
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 12,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentOrders() {
    return Card(
      margin: EdgeInsets.all(16),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recent Orders',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text('View All'),
                ),
              ],
            ),
            SizedBox(height: 16),
            ..._buildOrderList(),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildOrderList() {
    return [
      _buildOrderItem('ORD-7842', 'Tomato (5kg)', '₹225', 'Completed', Colors.green),
      _buildOrderItem('ORD-7841', 'NPK Fertilizer (2 bags)', '₹900', 'Pending', Colors.orange),
      _buildOrderItem('ORD-7840', 'Neem Oil (5 liters)', '₹900', 'Processing', Colors.blue),
    ];
  }

  Widget _buildOrderItem(String orderId, String product, String amount, String status, Color statusColor) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(Icons.shopping_bag, color: statusColor, size: 20),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(orderId, style: TextStyle(fontWeight: FontWeight.w600)),
                SizedBox(height: 4),
                Text(product, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(amount, style: TextStyle(fontWeight: FontWeight.w600)),
              SizedBox(height: 4),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAddProductFAB() {
    return FloatingActionButton(
      onPressed: () {
        // Add product functionality
      },
      backgroundColor: Colors.green,
      child: Icon(Icons.add, color: Colors.white),
    );
  }

  // Enhanced Cart Sidebar
  Widget _buildEnhancedCartSidebar() {
    return Container(
      width: MediaQuery.of(context).size.width * 0.85,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          bottomLeft: Radius.circular(20),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 20,
            offset: Offset(-5, 0),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Shopping Cart',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.close, size: 24),
                  onPressed: () {
                    setState(() {
                      _isCartOpen = false;
                    });
                  },
                ),
              ],
            ),
          ),
          
          // Cart Items
          Expanded(
            child: _cartItems.isEmpty ? _buildEmptyCart() : _buildCartItems(),
          ),
          
          // Footer
          _buildCartFooter(),
        ],
      ),
    );
  }

  Widget _buildEmptyCart() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_cart_outlined, size: 64, color: Colors.grey[400]),
          SizedBox(height: 16),
          Text(
            'Your cart is empty',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Add some products to get started',
            style: TextStyle(color: Colors.grey[500]),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _isCartOpen = false;
                _tabController.animateTo(0);
              });
            },
            child: Text('Start Shopping'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartItems() {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: EdgeInsets.all(16),
            itemCount: _cartItems.length,
            itemBuilder: (context, index) {
              return _buildEnhancedCartItem(_cartItems[index]);
            },
          ),
        ),
        
        // Trust badges and payment methods
        _buildTrustSection(),
      ],
    );
  }

  Widget _buildEnhancedCartItem(Map<String, dynamic> item) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              image: DecorationImage(
                image: NetworkImage(item['image'] as String),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['name'] as String,
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                SizedBox(height: 4),
                Text(
                  '₹${item['price']} / ${item['unit']}',
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    _buildQuantityButton(Icons.remove, () {
                      _updateQuantity(item['id'] as String, -1);
                    }),
                    SizedBox(width: 12),
                    Text(
                      item['quantity'].toString(),
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    SizedBox(width: 12),
                    _buildQuantityButton(Icons.add, () {
                      _updateQuantity(item['id'] as String, 1);
                    }),
                    Spacer(),
                    IconButton(
                      icon: Icon(Icons.delete_outline, color: Colors.red, size: 20),
                      onPressed: () {
                        _removeFromCart(item['id'] as String);
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuantityButton(IconData icon, VoidCallback onPressed) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(6),
      ),
      child: IconButton(
        icon: Icon(icon, size: 14),
        onPressed: onPressed,
        padding: EdgeInsets.zero,
      ),
    );
  }

  void _updateQuantity(String itemId, int change) {
    setState(() {
      final item = _cartItems.firstWhere((item) => item['id'] == itemId);
      final newQuantity = (item['quantity'] as int) + change;
      if (newQuantity > 0) {
        item['quantity'] = newQuantity;
      } else {
        _removeFromCart(itemId);
      }
      _updateCartTotal();
      _updateCartCount();
    });
  }

  void _removeFromCart(String itemId) {
    setState(() {
      _cartItems.removeWhere((item) => item['id'] == itemId);
      _updateCartTotal();
      _updateCartCount();
    });
  }

  void _updateCartTotal() {
    setState(() {
      _cartTotal = _cartItems.fold(0.0, (double sum, item) {
        return sum + ((item['price'] as double) * (item['quantity'] as int));
      });
    });
  }

  Widget _buildTrustSection() {
    return Container(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildTrustBadge(Icons.lock, 'SSL Secure'),
              _buildTrustBadge(Icons.security, 'Buyer Protection'),
              _buildTrustBadge(Icons.verified, 'Verified Farmers'),
            ],
          ),
          SizedBox(height: 12),
          Text(
            '🔒 Your payment information is securely encrypted',
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildTrustBadge(IconData icon, String text) {
    return Column(
      children: [
        Icon(icon, size: 16, color: Colors.green),
        SizedBox(height: 4),
        Text(text, style: TextStyle(fontSize: 10, color: Colors.grey[600])),
      ],
    );
  }

  Widget _buildCartFooter() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey[200]!)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total:',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                '₹$_cartTotal',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.green,
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: _cartItems.isEmpty ? null : () {
                setState(() {
                  _isCartOpen = false;
                  _isCheckoutOpen = true;
                });
              },
              child: Text(
                'Proceed to Checkout',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          SizedBox(height: 8),
          TextButton(
            onPressed: () {
              setState(() {
                _isCartOpen = false;
              });
            },
            child: Text('Continue Shopping'),
          ),
        ],
      ),
    );
  }

  // Enhanced Checkout Modal
  Widget _buildEnhancedCheckoutModal() {
    return Dialog(
      insetPadding: EdgeInsets.all(20),
      backgroundColor: Colors.transparent,
      child: Container(
        width: double.infinity,
        height: MediaQuery.of(context).size.height * 0.9,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            // Header
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Checkout',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.close),
                    onPressed: () {
                      setState(() {
                        _isCheckoutOpen = false;
                      });
                    },
                  ),
                ],
              ),
            ),
            
            // Progress Steps
            Container(
              padding: EdgeInsets.all(20),
              child: Row(
                children: [
                  _buildEnhancedCheckoutStep(0, 'Shipping', Icons.local_shipping),
                  _buildEnhancedCheckoutStep(1, 'Payment', Icons.payment),
                  _buildEnhancedCheckoutStep(2, 'Confirm', Icons.check_circle),
                ],
              ),
            ),
            
            // Content
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: _buildEnhancedCheckoutContent(),
              ),
            ),
            
            // Footer Actions
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: Colors.grey[200]!)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        if (_checkoutStep > 0) {
                          setState(() {
                            _checkoutStep--;
                          });
                        } else {
                          setState(() {
                            _isCheckoutOpen = false;
                            _isCartOpen = true;
                          });
                        }
                      },
                      child: Text('Back'),
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        side: BorderSide(color: Colors.green),
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        if (_checkoutStep < 2) {
                          setState(() {
                            _checkoutStep++;
                          });
                        } else {
                          _placeOrder();
                        }
                      },
                      child: Text(
                        _checkoutStep == 2 ? 'Place Order' : 'Continue',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEnhancedCheckoutStep(int step, String label, IconData icon) {
    bool isActive = _checkoutStep == step;
    bool isCompleted = _checkoutStep > step;
    
    return Expanded(
      child: Column(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isCompleted ? Colors.green : (isActive ? Colors.green : Colors.grey[300]),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isCompleted ? Icons.check : icon,
              color: Colors.white,
              size: 20,
            ),
          ),
          SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
              color: isActive ? Colors.green : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEnhancedCheckoutContent() {
    switch (_checkoutStep) {
      case 0:
        return _buildShippingStep();
      case 1:
        return _buildPaymentStep();
      case 2:
        return _buildConfirmationStep();
      default:
        return Container();
    }
  }

  Widget _buildShippingStep() {
    return ListView(
      children: [
        Text(
          'Shipping Information',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 20),
        _buildEnhancedFormField('Full Name', 'Enter your full name', Icons.person),
        _buildEnhancedFormField('Phone Number', 'Enter your phone number', Icons.phone),
        _buildEnhancedFormField('Address', 'Enter your complete address', Icons.home, isTextArea: true),
        _buildEnhancedFormField('City', 'Enter your city', Icons.location_city),
        _buildEnhancedFormField('Pincode', 'Enter pincode', Icons.pin_drop),
        SizedBox(height: 20),
        Text(
          'Delivery Options',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 16),
        _buildDeliveryOption('Standard Delivery', '2-3 business days', 'Free', true),
        _buildDeliveryOption('Express Delivery', 'Next day delivery', '₹50', false),
        _buildDeliveryOption('Same Day Delivery', 'Within 4 hours', '₹100', false),
      ],
    );
  }

  Widget _buildEnhancedFormField(String label, String hint, IconData icon, {bool isTextArea = false}) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey[300]!),
              borderRadius: BorderRadius.circular(10),
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: hint,
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: isTextArea ? 16 : 0),
                prefixIcon: Icon(icon, color: Colors.green),
              ),
              maxLines: isTextArea ? 3 : 1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeliveryOption(String title, String desc, String price, bool isSelected) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(
          color: isSelected ? Colors.green : Colors.grey[300]!,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(12),
        color: isSelected ? Colors.green.withOpacity(0.05) : Colors.white,
      ),
      child: Row(
        children: [
          Icon(
            isSelected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
            color: isSelected ? Colors.green : Colors.grey,
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontWeight: FontWeight.w600)),
                SizedBox(height: 4),
                Text(desc, style: TextStyle(fontSize: 14, color: Colors.grey[600])),
              ],
            ),
          ),
          Text(
            price,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.green : Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentStep() {
    return ListView(
      children: [
        Text(
          'Payment Method',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 20),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _buildPaymentMethod('UPI', Icons.mobile_friendly, true),
            _buildPaymentMethod('Card', Icons.credit_card, false),
            _buildPaymentMethod('Net Banking', Icons.account_balance, false),
            _buildPaymentMethod('Cash on Delivery', Icons.money, false),
          ],
        ),
        SizedBox(height: 20),
        _buildOrderSummary(),
      ],
    );
  }

  Widget _buildPaymentMethod(String method, IconData icon, bool isSelected) {
    return GestureDetector(
      onTap: () {
        // Handle payment method selection
      },
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? Colors.green : Colors.grey[300]!,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(12),
          color: isSelected ? Colors.green.withOpacity(0.05) : Colors.white,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: isSelected ? Colors.green : Colors.grey),
            SizedBox(height: 8),
            Text(
              method,
              style: TextStyle(
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: isSelected ? Colors.green : Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderSummary() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Order Summary',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 12),
          ..._cartItems.map((item) => _buildSummaryItem(
            '${item['name']} (${item['quantity']} ${item['unit']})',
            '₹${((item['price'] as double) * (item['quantity'] as int)).toStringAsFixed(0)}',
          )).toList(),
          _buildSummaryItem('Delivery', 'Free'),
          Divider(),
          _buildSummaryItem('Total', '₹$_cartTotal', isTotal: true),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.w600 : FontWeight.normal,
              fontSize: isTotal ? 16 : 14,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.w600 : FontWeight.normal,
              fontSize: isTotal ? 16 : 14,
              color: isTotal ? Colors.green : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConfirmationStep() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: Colors.green.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.check, size: 40, color: Colors.green),
        ),
        SizedBox(height: 24),
        Text(
          'Ready to Place Order?',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 12),
        Text(
          'Please review your order details before confirming',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 16,
          ),
        ),
        SizedBox(height: 24),
        Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              _buildConfirmationItem('Order Total', '₹$_cartTotal'),
              _buildConfirmationItem('Delivery', 'Free'),
              _buildConfirmationItem('Payment Method', 'UPI'),
              _buildConfirmationItem('Delivery Address', '123 Main St, City'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildConfirmationItem(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.grey[600])),
          Text(value, style: TextStyle(fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  void _placeOrder() {
    // Handle order placement
    setState(() {
      _isCheckoutOpen = false;
      _cartItems.clear();
      _cartCount = 0;
      _cartTotal = 0.0;
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Order placed successfully!'),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
} 