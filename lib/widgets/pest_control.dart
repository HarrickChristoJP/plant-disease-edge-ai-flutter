import 'package:flutter/material.dart';

class PestControl extends StatefulWidget {
  final VoidCallback onBack;

  PestControl({required this.onBack});

  @override
  _PestControlState createState() => _PestControlState();
}

class _PestControlState extends State<PestControl> {
  String selectedCrop = 'Rice';
  String selectedPest = 'Stem Borer';
  TextEditingController infectedAreaController = TextEditingController();
  TextEditingController totalAreaController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            IconButton(
              icon: Icon(Icons.arrow_back),
              onPressed: widget.onBack,
            ),
            SizedBox(width: 8),
            Text(
              'Pest Control',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Colors.green,
              ),
            ),
          ],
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
                      .map((crop) => DropdownMenuItem(value: crop, child: Text(crop)))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedCrop = value!;
                    });
                  },
                  decoration: InputDecoration(border: OutlineInputBorder()),
                ),
              ),
              SizedBox(height: 16),
              _buildFormField(
                label: '🐜 Pest Type',
                child: DropdownButtonFormField<String>(
                  value: selectedPest,
                  items: ['Stem Borer', 'Aphids', 'Blast (fungus)', 'Bollworm', 'Leaf Mite']
                      .map((pest) => DropdownMenuItem(value: pest, child: Text(pest)))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedPest = value!;
                    });
                  },
                  decoration: InputDecoration(border: OutlineInputBorder()),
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
                        ),
                        keyboardType: TextInputType.number,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _calculatePestControl,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text('📊 Calculate Dose', style: TextStyle(fontSize: 16, color: Colors.white)),
              ),
              SizedBox(height: 20),
              _buildPestTips(),
            ],
          ),
        ),
      ],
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
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '💡 Pest Management Tips',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.green,
            ),
          ),
          SizedBox(height: 8),
          Text('• Regularly inspect crops for early pest detection'),
          SizedBox(height: 4),
          Text('• Practice crop rotation and intercropping'),
          SizedBox(height: 4),
          Text('• Use natural predators and biopesticides'),
          SizedBox(height: 4),
          Text('• Follow safety guidelines when using chemicals'),
        ],
      ),
    );
  }

  void _calculatePestControl() {
    double infected = double.tryParse(infectedAreaController.text) ?? 0;
    double total = double.tryParse(totalAreaController.text) ?? 1;
    
    double pesticideNeeded = (infected / 100) * total * 2.5;
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Pest Control Recommendation'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('For $selectedPest on ${infected.toStringAsFixed(1)}% of $total ha:'),
            SizedBox(height: 10),
            Text('• Pesticide needed: ${pesticideNeeded.toStringAsFixed(1)} ml'),
            Text('• Mix with 200L water per hectare'),
            SizedBox(height: 10),
            Text('Apply during early morning or late evening.'),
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
}