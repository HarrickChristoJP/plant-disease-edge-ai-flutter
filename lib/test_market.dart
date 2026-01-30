import 'package:flutter/material.dart';

class TestMarketHome extends StatefulWidget {
  @override
  _TestMarketHomeState createState() => _TestMarketHomeState();
}

class _TestMarketHomeState extends State<TestMarketHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Test Market'),
      ),
      body: Center(
        child: Text('Test Market Screen'),
      ),
    );
  }
}