import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  @override
  _DashboardPageState createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  String _selectedLanguage = 'English';
  String _location = 'Detecting location...';
  String _temperature = '--°C';
  String _weatherCondition = 'Loading...';
  
  // State variables for functional features
  bool _showFertilizerCalculator = false;
  bool _showPestControl = false;
  bool _showVideoLibrary = false;
  bool _showCropAnalytics = false; // NEW: Added for Crop Analytics
  String _selectedCrop = 'Rice'; // NEW: For crop selection in analytics
  
  // Analytics data
  Map<String, Map<String, dynamic>> _cropData = {
    'Rice': {
      'idealTemp': 25,
      'growthDays': 120,
      'waterRequirement': 'High',
      'pests': ['Stem Borer', 'Leaf Folder']
    },
    'Wheat': {
      'idealTemp': 20,
      'growthDays': 150,
      'waterRequirement': 'Medium',
      'pests': ['Aphids', 'Rust']
    },
    'Cotton': {
      'idealTemp': 30,
      'growthDays': 180,
      'waterRequirement': 'Medium',
      'pests': ['Bollworm', 'Whitefly']
    },
    'Maize': {
      'idealTemp': 27,
      'growthDays': 90,
      'waterRequirement': 'Medium',
      'pests': ['Armyworm', 'Borer']
    }
  };

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  void _initializeData() {
    Future.delayed(Duration(seconds: 1), () {
      setState(() {
        _location = 'Chennai, Tamil Nadu';
        _temperature = '32°C';
        _weatherCondition = 'Partly Cloudy';
      });
    });
  }

  String _getFormattedDate() {
    final now = DateTime.now();
    return '${_getWeekdayName(now.weekday)}, ${_getMonthName(now.month)} ${now.day}';
  }

  String _getWeekdayName(int weekday) {
    switch (weekday) {
      case 1: return 'Monday';
      case 2: return 'Tuesday';
      case 3: return 'Wednesday';
      case 4: return 'Thursday';
      case 5: return 'Friday';
      case 6: return 'Saturday';
      case 7: return 'Sunday';
      default: return 'Unknown';
    }
  }

  String _getMonthName(int month) {
    switch (month) {
      case 1: return 'January';
      case 2: return 'February';
      case 3: return 'March';
      case 4: return 'April';
      case 5: return 'May';
      case 6: return 'June';
      case 7: return 'July';
      case 8: return 'August';
      case 9: return 'September';
      case 10: return 'October';
      case 11: return 'November';
      case 12: return 'December';
      default: return 'Unknown';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            SizedBox(height: 20),
            _buildWeatherCard(),
            SizedBox(height: 20),
            
            // Smart Farm Overview and Alerts
            _buildSmartFarmOverview(),
            SizedBox(height: 20),
            _buildAlertsSection(),
            SizedBox(height: 20),
            
            // Show either quick actions or feature sections
            if (!_showFertilizerCalculator && !_showPestControl && !_showVideoLibrary && !_showCropAnalytics) 
              _buildQuickActions(),
            
            if (_showFertilizerCalculator) 
              _buildFertilizerCalculator(),
            
            if (_showPestControl) 
              _buildPestControl(),
            
            if (_showVideoLibrary) 
              _buildVideoLibrary(),
            
            if (_showCropAnalytics) // NEW: Show crop analytics
              _buildCropAnalytics(),
            
            if (!_showFertilizerCalculator && !_showPestControl && !_showVideoLibrary && !_showCropAnalytics)
              _buildStatsSection(),
            
            // Founder name
            SizedBox(height: 30),
            _buildFounderFooter(),
          ],
        ),
      ),
    );
  }

  // SMART FARM OVERVIEW
  Widget _buildSmartFarmOverview() {
    String advice;
    IconData icon;
    Color color;

    int tempValue = int.tryParse(_temperature.replaceAll(RegExp(r'[^0-9]'), '')) ?? 30;
    
    if (tempValue >= 35) {
      advice = '⚠️ High temperature detected. Increase irrigation frequency and avoid midday spraying to prevent heat stress.';
      icon = Icons.warning_amber_rounded;
      color = Colors.red;
    } else if (tempValue >= 32) {
      advice = '🌡️ Moderate temperature. Monitor soil moisture and consider light irrigation if needed.';
      icon = Icons.thermostat;
      color = Colors.orange;
    } else if (tempValue <= 20) {
      advice = '❄️ Low temperature. Protect sensitive crops and consider using protective covers.';
      icon = Icons.ac_unit;
      color = Colors.blue;
    } else {
      advice = '✅ Weather conditions are optimal for crop growth. Maintain regular farming activities.';
      icon = Icons.check_circle;
      color = Colors.green;
    }

    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Smart Farm Overview',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.green,
                      ),
                    ),
                    SizedBox(width: 8),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'Live',
                        style: TextStyle(
                          fontSize: 10,
                          color: color,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Text(
                  advice,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[700],
                  ),
                ),
                SizedBox(height: 8),
                LinearProgressIndicator(
                  value: (tempValue - 15) / 25, // Scale 15-40°C to 0-1
                  backgroundColor: Colors.grey[200],
                  valueColor: AlwaysStoppedAnimation<Color>(
                    tempValue > 34 ? Colors.red : 
                    tempValue > 30 ? Colors.orange : Colors.green
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Temperature: $_temperature',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ALERTS SECTION
  Widget _buildAlertsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Alerts & Advisories',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Colors.green,
                fontFamily: 'Poppins',
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${DateTime.now().day} alerts',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 12),

        _buildAlertTile(
          icon: Icons.thermostat,
          color: Colors.red,
          title: 'Heat Alert',
          description: 'High temperature may cause water stress. Ensure adequate irrigation.',
          time: 'Today, 10:30 AM',
        ),

        _buildAlertTile(
          icon: Icons.bug_report,
          color: Colors.orange,
          title: 'Pest Watch',
          description: 'Monitor crops for early signs of pest infestation.',
          time: 'Today, 9:15 AM',
        ),

        _buildAlertTile(
          icon: Icons.water_drop,
          color: Colors.blue,
          title: 'Irrigation Reminder',
          description: 'Time for scheduled irrigation. Check soil moisture levels.',
          time: 'Today, 8:00 AM',
        ),
      ],
    );
  }

  // ALERT TILE HELPER
  Widget _buildAlertTile({
    required IconData icon,
    required Color color,
    required String title,
    required String description,
    required String time,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[700],
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: Colors.grey[400]),
        ],
      ),
    );
  }

  // FOUNDER FOOTER
  Widget _buildFounderFooter() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Divider(color: Colors.grey[300]),
          SizedBox(height: 10),
          Text(
            'Founded by GenZ CoderZ (Zero Day)',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
              fontStyle: FontStyle.italic,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'St.Josephs College of Engineering',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }

  // HEADER
  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.grass, color: Colors.green),
                  SizedBox(width: 8),
                  Text(
                    '🌱 Demeter',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: Colors.green,
                      fontFamily: 'Poppins',
                    ),
                  ),
                ],
              ),
              SizedBox(height: 4),
              Text(
                'Welcome back, Farmer! 👨‍🌾',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey[300]!),
              borderRadius: BorderRadius.circular(8),
            ),
            child: DropdownButton<String>(
              value: _selectedLanguage,
              underline: SizedBox(),
              items: ['English', 'Hindi', 'Tamil', 'Malayalam']
                  .map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  _selectedLanguage = newValue!;
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  // WEATHER CARD
  Widget _buildWeatherCard() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.green, Colors.lightGreen],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.location_on, color: Colors.white, size: 18),
                  SizedBox(width: 4),
                  Text(
                    _location,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 4),
              Text(
                _getFormattedDate(),
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 8),
              Text(
                _temperature,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.wb_sunny, size: 40, color: Colors.white),
              ),
              SizedBox(height: 8),
              Text(
                _weatherCondition,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Humidity: 65%',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // QUICK ACTIONS
  Widget _buildQuickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: Colors.green,
            fontFamily: 'Poppins',
          ),
        ),
        SizedBox(height: 16),
        GridView.count(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _buildActionCard(
              icon: Icons.calculate,
              title: 'Fertilizer Calculator',
              color: Colors.blue,
              subtitle: 'NPK Calculator',
              onTap: () {
                setState(() {
                  _showFertilizerCalculator = true;
                  _showPestControl = false;
                  _showVideoLibrary = false;
                  _showCropAnalytics = false;
                });
              },
            ),
            _buildActionCard(
              icon: Icons.bug_report,
              title: 'Pest Control',
              color: Colors.orange,
              subtitle: 'Disease Management',
              onTap: () {
                setState(() {
                  _showPestControl = true;
                  _showFertilizerCalculator = false;
                  _showVideoLibrary = false;
                  _showCropAnalytics = false;
                });
              },
            ),
            _buildActionCard(
              icon: Icons.video_library,
              title: 'Video Library',
              color: Colors.purple,
              subtitle: 'Learning Resources',
              onTap: () {
                setState(() {
                  _showVideoLibrary = true;
                  _showFertilizerCalculator = false;
                  _showPestControl = false;
                  _showCropAnalytics = false;
                });
              },
            ),
            _buildActionCard(
              icon: Icons.analytics,
              title: 'Crop Analytics',
              color: Colors.red,
              subtitle: 'Smart Insights',
              onTap: () {
                setState(() {
                  _showCropAnalytics = true;
                  _showFertilizerCalculator = false;
                  _showPestControl = false;
                  _showVideoLibrary = false;
                });
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionCard({
    required IconData icon,
    required String title,
    required Color color,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              SizedBox(height: 8),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: 4),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // FERTILIZER CALCULATOR
  Widget _buildFertilizerCalculator() {
    String selectedCrop = 'Rice';
    double area = 1.0;
    String selectedUnit = 'Hectares';
    TextEditingController areaController = TextEditingController(text: '1.0');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(
          title: 'Fertilizer Calculator',
          onBack: () {
            setState(() {
              _showFertilizerCalculator = false;
            });
          },
        ),
        SizedBox(height: 16),
        Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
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
              _buildFormField(
                label: '🌾 Crop',
                child: DropdownButtonFormField<String>(
                  value: selectedCrop,
                  items: ['Rice', 'Wheat', 'Maize', 'Cotton', 'Sugarcane', 'Tomato']
                      .map((crop) => DropdownMenuItem(
                            value: crop,
                            child: Text(crop),
                          ))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedCrop = value!;
                    });
                  },
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                  ),
                ),
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildFormField(
                      label: '📏 Area',
                      child: TextFormField(
                        controller: areaController,
                        decoration: InputDecoration(
                          hintText: 'e.g., 1',
                          border: OutlineInputBorder(),
                          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                        ),
                        keyboardType: TextInputType.number,
                        onChanged: (value) {
                          area = double.tryParse(value) ?? 1.0;
                        },
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  Container(
                    width: 120,
                    child: _buildFormField(
                      label: '📐 Unit',
                      child: DropdownButtonFormField<String>(
                        value: selectedUnit,
                        items: ['Hectares', 'Acres', 'm²']
                            .map((unit) => DropdownMenuItem(
                                  value: unit,
                                  child: Text(unit),
                                ))
                            .toList(),
                        onChanged: (value) {
                          setState(() {
                            selectedUnit = value!;
                          });
                        },
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  _calculateFertilizer(selectedCrop, area, selectedUnit);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.calculate, color: Colors.white),
                    SizedBox(width: 8),
                    Text('📊 Calculate Recommendation', style: TextStyle(fontSize: 16, color: Colors.white)),
                  ],
                ),
              ),
              SizedBox(height: 20),
              _buildFertilizerTips(),
            ],
          ),
        ),
      ],
    );
  }

  // PEST CONTROL
  Widget _buildPestControl() {
    String selectedCrop = 'Rice';
    String selectedPest = 'Stem Borer';
    TextEditingController infectedAreaController = TextEditingController();
    TextEditingController totalAreaController = TextEditingController();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(
          title: 'Pest Control',
          onBack: () {
            setState(() {
              _showPestControl = false;
            });
          },
        ),
        SizedBox(height: 16),
        Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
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
              _buildFormField(
                label: '🌾 Crop',
                child: DropdownButtonFormField<String>(
                  value: selectedCrop,
                  items: ['Rice', 'Wheat', 'Maize', 'Cotton', 'Tomato']
                      .map((crop) => DropdownMenuItem(
                            value: crop,
                            child: Text(crop),
                          ))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedCrop = value!;
                    });
                  },
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                  ),
                ),
              ),
              SizedBox(height: 16),
              _buildFormField(
                label: '🐜 Pest / Disease Type',
                child: DropdownButtonFormField<String>(
                  value: selectedPest,
                  items: ['Stem Borer', 'Aphids', 'Blast (fungus)', 'Bollworm', 'Leaf Mite']
                      .map((pest) => DropdownMenuItem(
                            value: pest,
                            child: Text(pest),
                          ))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedPest = value!;
                    });
                  },
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                  ),
                ),
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildFormField(
                      label: '📊 Infected Area (%)',
                      child: TextFormField(
                        controller: infectedAreaController,
                        decoration: InputDecoration(
                          hintText: 'e.g., 10',
                          border: OutlineInputBorder(),
                          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                        ),
                        keyboardType: TextInputType.number,
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: _buildFormField(
                      label: '📏 Total Area (ha)',
                      child: TextFormField(
                        controller: totalAreaController,
                        decoration: InputDecoration(
                          hintText: 'e.g., 1.5',
                          border: OutlineInputBorder(),
                          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                        ),
                        keyboardType: TextInputType.number,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  _calculatePestControl(selectedPest, infectedAreaController.text, totalAreaController.text);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.bug_report, color: Colors.white),
                    SizedBox(width: 8),
                    Text('📊 Calculate Treatment', style: TextStyle(fontSize: 16, color: Colors.white)),
                  ],
                ),
              ),
              SizedBox(height: 20),
              _buildPestTips(),
            ],
          ),
        ),
      ],
    );
  }

  // VIDEO LIBRARY
  Widget _buildVideoLibrary() {
    List<Map<String, dynamic>> featuredVideos = [
      {
        'title': 'Organic Farming Basics',
        'channel': 'AgriExpert',
        'duration': '15:30',
        'views': '245K',
        'icon': Icons.eco,
        'color': Colors.green,
      },
      {
        'title': 'Soil Health Management',
        'channel': 'FarmTech',
        'duration': '22:15',
        'views': '189K',
        'icon': Icons.terrain,
        'color': Colors.brown,
      },
      {
        'title': 'Modern Irrigation',
        'channel': 'WaterWise',
        'duration': '18:45',
        'views': '156K',
        'icon': Icons.water_drop,
        'color': Colors.blue,
      },
      {
        'title': 'Pest Control Strategies',
        'channel': 'CropCare',
        'duration': '12:20',
        'views': '321K',
        'icon': Icons.bug_report,
        'color': Colors.orange,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(
          title: 'Video Library',
          onBack: () {
            setState(() {
              _showVideoLibrary = false;
            });
          },
        ),
        SizedBox(height: 16),
        Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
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
                'Featured Videos',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.green,
                ),
              ),
              SizedBox(height: 16),
              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.8,
                ),
                itemCount: featuredVideos.length,
                itemBuilder: (context, index) {
                  return _buildVideoCard(featuredVideos[index]);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildVideoCard(Map<String, dynamic> video) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 100,
            decoration: BoxDecoration(
              color: video['color'].withOpacity(0.1),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(video['icon'], color: video['color'], size: 40),
                  SizedBox(height: 8),
                  Text(
                    video['duration'],
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  video['title'],
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 13),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 6),
                Text(
                  video['channel'],
                  style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.remove_red_eye, size: 12, color: Colors.grey),
                    SizedBox(width: 4),
                    Text(
                      video['views'],
                      style: TextStyle(fontSize: 10, color: Colors.grey[600]),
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

  // CROP ANALYTICS SECTION - NEW
  Widget _buildCropAnalytics() {
    final int temperatureValue = int.tryParse(_temperature.replaceAll(RegExp(r'[^0-9]'), '')) ?? 30;
    final cropInfo = _cropData[_selectedCrop]!;
    final int idealTemp = cropInfo['idealTemp'];

    // Calculate health score based on temperature deviation
    double tempDeviation = (temperatureValue - idealTemp).abs().toDouble();
    int healthScore = (100 - (tempDeviation * 3)).clamp(0, 100).toInt();

    // Determine risk level
    String riskLevel;
    Color riskColor;
    if (temperatureValue >= 35 || temperatureValue <= 15) {
      riskLevel = 'High Risk';
      riskColor = Colors.red;
    } else if (temperatureValue >= 32 || temperatureValue <= 18) {
      riskLevel = 'Moderate Risk';
      riskColor = Colors.orange;
    } else {
      riskLevel = 'Low Risk';
      riskColor = Colors.green;
    }

    // Determine yield outlook
    String yieldOutlook;
    Color yieldColor;
    if (healthScore >= 80) {
      yieldOutlook = 'Excellent';
      yieldColor = Colors.green;
    } else if (healthScore >= 60) {
      yieldOutlook = 'Good';
      yieldColor = Colors.lightGreen;
    } else {
      yieldOutlook = 'Needs Attention';
      yieldColor = Colors.orange;
    }

    // Determine growth stage
    String growthStage;
    if (healthScore >= 85) {
      growthStage = 'Optimal Growth';
    } else if (healthScore >= 70) {
      growthStage = 'Normal Growth';
    } else {
      growthStage = 'Stress Phase';
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(
          title: 'Crop Analytics',
          onBack: () {
            setState(() {
              _showCropAnalytics = false;
            });
          },
        ),
        SizedBox(height: 16),

        // Crop Selection
        Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 6,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Select Crop for Analysis',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
              SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _cropData.keys.map((crop) {
                  bool isSelected = crop == _selectedCrop;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedCrop = crop;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.green : Colors.grey[100],
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected ? Colors.green : Colors.grey[300]!,
                        ),
                      ),
                      child: Text(
                        crop,
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.grey[700],
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),

        SizedBox(height: 16),

        // Health Score with Progress Bar
        _buildAnalyticsCard(
          title: 'Crop Health Score',
          value: '$healthScore / 100',
          subtitle: 'Based on temperature conditions vs ideal ($idealTemp°C)',
          icon: Icons.monitor_heart,
          color: _getHealthColor(healthScore),
          progress: healthScore / 100,
        ),

        // Risk Analysis
        _buildAnalyticsCard(
          title: 'Risk Analysis',
          value: riskLevel,
          subtitle: 'Current: $temperatureValue°C • Ideal: $idealTemp°C',
          icon: Icons.warning_amber_rounded,
          color: riskColor,
        ),

        // Growth Stage
        _buildAnalyticsCard(
          title: 'Growth Stage',
          value: growthStage,
          subtitle: '${cropInfo['growthDays']} days growth cycle',
          icon: Icons.grass,
          color: Colors.lightGreen,
        ),

        // Yield Outlook
        _buildAnalyticsCard(
          title: 'Yield Outlook',
          value: yieldOutlook,
          subtitle: 'Based on current conditions',
          icon: Icons.trending_up,
          color: yieldColor,
        ),

        // Water Requirement
        _buildAnalyticsCard(
          title: 'Water Requirement',
          value: cropInfo['waterRequirement'],
          subtitle: '${_selectedCrop} needs ${cropInfo['waterRequirement'].toString().toLowerCase()} water',
          icon: Icons.water_drop,
          color: Colors.blue,
        ),

        // Common Pests
        _buildAnalyticsCard(
          title: 'Common Pests',
          value: (cropInfo['pests'] as List).join(', '),
          subtitle: 'Monitor for these pests',
          icon: Icons.bug_report,
          color: Colors.orange,
        ),

        // Recommendations
        _buildAnalyticsCard(
          title: 'Recommended Actions',
          value: _getRecommendations(temperatureValue, idealTemp, cropInfo['waterRequirement']),
          subtitle: 'Next 3-5 days action plan',
          icon: Icons.task_alt,
          color: Colors.teal,
        ),
      ],
    );
  }

  // HELPER METHODS

  Widget _buildSectionHeader({required String title, required VoidCallback onBack}) {
    return Row(
      children: [
        IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: onBack,
        ),
        SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: Colors.green,
            fontFamily: 'Poppins',
          ),
        ),
      ],
    );
  }

  Widget _buildAnalyticsCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required Color color,
    double? progress,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 14),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 26),
              ),
              SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      value,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: color,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                    if (progress != null) ...[
                      SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 6,
                          backgroundColor: color.withOpacity(0.15),
                          valueColor: AlwaysStoppedAnimation<Color>(color),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFormField({required String label, required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: Colors.grey[700],
          ),
        ),
        SizedBox(height: 8),
        child,
      ],
    );
  }

  Widget _buildPestTips() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.lightbulb, color: Colors.orange),
              SizedBox(width: 8),
              Text(
                '💡 Pest Management Tips',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.green,
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          _buildTipItem('• Regularly inspect crops for early pest detection'),
          _buildTipItem('• Practice crop rotation and intercropping'),
          _buildTipItem('• Use natural predators and biopesticides'),
          _buildTipItem('• Follow safety guidelines when using chemicals'),
          _buildTipItem('• Monitor weather conditions for pest outbreaks'),
        ],
      ),
    );
  }

  Widget _buildFertilizerTips() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.lightbulb, color: Colors.blue),
              SizedBox(width: 8),
              Text(
                '💡 Fertilizer Tips',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.green,
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          _buildTipItem('• Apply fertilizers during morning or evening'),
          _buildTipItem('• Split doses for better nutrient absorption'),
          _buildTipItem('• Conduct soil tests every season'),
          _buildTipItem('• Use organic fertilizers for sustainable farming'),
          _buildTipItem('• Follow 4R principles: Right source, rate, time, place'),
        ],
      ),
    );
  }

  Widget _buildTipItem(String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          color: Colors.grey[700],
        ),
      ),
    );
  }

  // FARM STATS SECTION
  Widget _buildStatsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Farm Stats Overview',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: Colors.green,
            fontFamily: 'Poppins',
          ),
        ),
        SizedBox(height: 16),

        _buildStatCard(
          title: 'Active Crops',
          value: 15,
          maxValue: 20,
          color: Colors.green,
          icon: Icons.agriculture,
          subtitle: 'Growing well',
        ),

        _buildStatCard(
          title: 'Healthy Crops',
          value: 8,
          maxValue: 15,
          color: Colors.lightGreen,
          icon: Icons.eco,
          subtitle: 'Optimal condition',
        ),

        _buildStatCard(
          title: 'Needs Attention',
          value: 2,
          maxValue: 15,
          color: Colors.orange,
          icon: Icons.warning_amber_rounded,
          subtitle: 'Require monitoring',
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String title,
    required int value,
    required int maxValue,
    required Color color,
    required IconData icon,
    required String subtitle,
  }) {
    final double progress = value / maxValue;

    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color),
              SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
              Spacer(),
              Text(
                '$value',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: color.withOpacity(0.15),
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
          SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
              Text(
                '${(progress * 100).toInt()}%',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // CALCULATION FUNCTIONS

  void _calculateFertilizer(String crop, double area, String unit) {
    double areaInHectares = unit == 'Acres' ? area * 0.4047 : (unit == 'm²' ? area / 10000 : area);
    
    Map<String, double> recommendations = {
      'Urea': areaInHectares * 100,
      'DAP': areaInHectares * 50,
      'MOP': areaInHectares * 30,
      'Zinc': areaInHectares * 10,
    };

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.calculate, color: Colors.blue),
            SizedBox(width: 8),
            Text('Fertilizer Recommendation'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('For $area $unit of $crop:', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 15),
            ...recommendations.entries.map((entry) => Padding(
              padding: EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Icon(Icons.arrow_right, size: 16, color: Colors.green),
                  SizedBox(width: 8),
                  Text('${entry.key}: '),
                  Text('${entry.value.toStringAsFixed(1)} kg', style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            )).toList(),
            SizedBox(height: 15),
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '💡 Apply in 2-3 split doses during growth period. Water immediately after application.',
                style: TextStyle(fontSize: 12),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  void _calculatePestControl(String pest, String infectedArea, String totalArea) {
    double infected = double.tryParse(infectedArea) ?? 0;
    double total = double.tryParse(totalArea) ?? 1;
    
    double pesticideNeeded = (infected / 100) * total * 2.5;
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.bug_report, color: Colors.orange),
            SizedBox(width: 8),
            Text('Pest Control Recommendation'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('For $pest on ${infected.toStringAsFixed(1)}% of $total ha:', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 15),
            Row(
              children: [
                Icon(Icons.science, color: Colors.orange),
                SizedBox(width: 8),
                Text('Pesticide needed:'),
                SizedBox(width: 8),
                Text('${pesticideNeeded.toStringAsFixed(1)} ml', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.orange)),
              ],
            ),
            SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.water_drop, color: Colors.blue),
                SizedBox(width: 8),
                Text('Mix with:'),
                SizedBox(width: 8),
                Text('${(total * 200).toStringAsFixed(0)}L water', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            SizedBox(height: 15),
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '⚠️ Apply during early morning or late evening. Wear protective gear.',
                style: TextStyle(fontSize: 12),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  // ANALYTICS HELPER FUNCTIONS

  Color _getHealthColor(int score) {
    if (score >= 80) return Colors.green;
    if (score >= 60) return Colors.lightGreen;
    if (score >= 40) return Colors.orange;
    return Colors.red;
  }

  String _getRecommendations(int currentTemp, int idealTemp, String waterReq) {
    List<String> recommendations = [];
    
    if (currentTemp > idealTemp + 5) {
      recommendations.add('Increase irrigation frequency');
      recommendations.add('Provide shade during peak hours');
    } else if (currentTemp < idealTemp - 5) {
      recommendations.add('Reduce watering frequency');
      recommendations.add('Consider using protective covers');
    }
    
    if (waterReq == 'High') {
      recommendations.add('Ensure adequate soil moisture');
    } else if (waterReq == 'Low') {
      recommendations.add('Avoid overwatering');
    }
    
    recommendations.add('Monitor for pest activity');
    recommendations.add('Check soil nutrients weekly');
    
    return recommendations.join('\n• ');
  }
}