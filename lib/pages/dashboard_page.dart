import 'package:flutter/material.dart';
import '../widgets/header.dart';
import '../widgets/weather_card.dart';
import '../widgets/quick_actions.dart';
import '../widgets/fertilizer_calculator.dart';
import '../widgets/pest_control.dart';
import '../widgets/video_library.dart';
import '../widgets/stats_section.dart';

class DashboardPage extends StatefulWidget {
  @override
  _DashboardPageState createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  String _selectedLanguage = 'English';
  String _location = 'Chennai, Tamil Nadu';
  String _temperature = '32°C';
  String _weatherCondition = 'Partly Cloudy';
  
  bool _showFertilizerCalculator = false;
  bool _showPestControl = false;
  bool _showVideoLibrary = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Header(
              selectedLanguage: _selectedLanguage,
              onLanguageChanged: (value) {
                setState(() {
                  _selectedLanguage = value;
                });
              },
            ),
            SizedBox(height: 20),
            WeatherCard(
              location: _location,
              temperature: _temperature,
              weatherCondition: _weatherCondition,
            ),
            SizedBox(height: 20),
            
            if (!_showFertilizerCalculator && !_showPestControl && !_showVideoLibrary) 
              QuickActions(
                onFertilizerTap: () => setState(() {
                  _showFertilizerCalculator = true;
                  _showPestControl = false;
                  _showVideoLibrary = false;
                }),
                onPestControlTap: () => setState(() {
                  _showPestControl = true;
                  _showFertilizerCalculator = false;
                  _showVideoLibrary = false;
                }),
                onVideoLibraryTap: () => setState(() {
                  _showVideoLibrary = true;
                  _showFertilizerCalculator = false;
                  _showPestControl = false;
                }),
                onCropAnalyticsTap: _showFeatureDialog,
              ),
            
            if (_showFertilizerCalculator) 
              FertilizerCalculator(
                onBack: () => setState(() {
                  _showFertilizerCalculator = false;
                }),
              ),
            
            if (_showPestControl) 
              PestControl(
                onBack: () => setState(() {
                  _showPestControl = false;
                }),
              ),
            
            if (_showVideoLibrary) 
              VideoLibrary(
                onBack: () => setState(() {
                  _showVideoLibrary = false;
                }),
              ),
            
            if (!_showFertilizerCalculator && !_showPestControl && !_showVideoLibrary) 
              StatsSection(),
          ],
        ),
      ),
    );
  }

  void _showFeatureDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Crop Analytics'),
        content: Text('The Crop Analytics feature is coming soon!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }
}