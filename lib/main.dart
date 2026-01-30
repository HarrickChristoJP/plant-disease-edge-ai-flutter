import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter/services.dart';

import 'dashboard.dart';
import 'disease_detection.dart';
import 'community.dart';

import 'features/market/screens/market_home.dart';
import 'features/market/screens/cart_screen.dart';
import 'features/market/screens/add_product_screen.dart';

import 'services/cart_service.dart';
import 'services/wishlist_service.dart';
import 'services/product_provider.dart'; // ✅ REQUIRED IMPORT

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<CartService>(
          create: (_) => CartService(),
        ),
        ChangeNotifierProvider<WishlistService>(
          create: (_) => WishlistService(),
        ),
        ChangeNotifierProvider<ProductProvider>(
          create: (_) => ProductProvider(),
        ),
      ],
      child: MaterialApp(
        title: 'FarmConnect',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.green,
          fontFamily: 'Inter',
          scaffoldBackgroundColor: Color(0xFFF8FAF8),
          appBarTheme: AppBarTheme(
            backgroundColor: Colors.white,
            elevation: 0,
            iconTheme: IconThemeData(color: Colors.green),
            titleTextStyle: TextStyle(
              color: Colors.green,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        home: MainNavigation(),
      ),
    );
  }
}

class MainNavigation extends StatefulWidget {
  @override
  _MainNavigationState createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;
  late PageController _pageController;

  final List<Widget> _pages = [
    DashboardPage(),
    DiseaseDetectionPage(),
    CommunityPage(),
    MarketHome(),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        physics: NeverScrollableScrollPhysics(),
        children: _pages,
      ),

      // Floating cart button
      floatingActionButton: _currentIndex == 3
          ? null
          : Consumer<CartService>(
              builder: (context, cartService, _) {
                if (cartService.items.isEmpty) return SizedBox();

                return FloatingActionButton(
                  backgroundColor: Colors.green,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => CartScreen()),
                    );
                  },
                  child: Icon(Icons.shopping_cart),
                );
              },
            ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
            _pageController.jumpToPage(index);
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.green,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.healing),
            label: 'Scan',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: 'Community',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Market',
          ),
        ],
      ),
    );
  }
}
