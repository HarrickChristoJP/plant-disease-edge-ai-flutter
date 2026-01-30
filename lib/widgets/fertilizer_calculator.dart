import 'package:flutter/material.dart';

class FertilizerCalculator extends StatefulWidget {
  final VoidCallback onBack;

  FertilizerCalculator({required this.onBack});

  @override
  _FertilizerCalculatorState createState() => _FertilizerCalculatorState();
}

class _FertilizerCalculatorState extends State<FertilizerCalculator> {
  String selectedCrop = 'Rice';
  String selectedUnit = 'Hectares';
  TextEditingController areaController = TextEditingController(text: '1.0');
  TextEditingController nController = TextEditingController();
  TextEditingController pController = TextEditingController();
  TextEditingController kController = TextEditingController();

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
              'Fertilizer Calculator',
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
                  items: ['Rice', 'Wheat', 'Maize', 'Cotton', 'Sugarcane', 'Tomato']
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
                        ),
                        keyboardType: TextInputType.number,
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
                            .map((unit) => DropdownMenuItem(value: unit, child: Text(unit)))
                            .toList(),
                        onChanged: (value) {
                          setState(() {
                            selectedUnit = value!;
                          });
                        },
                        decoration: InputDecoration(border: OutlineInputBorder()),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              _buildFormField(
                label: '🧪 Soil Test (N, P, K in kg/ha)',
                child: Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: nController,
                        decoration: InputDecoration(hintText: 'N', border: OutlineInputBorder()),
                        keyboardType: TextInputType.number,
                      ),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: TextFormField(
                        controller: pController,
                        decoration: InputDecoration(hintText: 'P', border: OutlineInputBorder()),
                        keyboardType: TextInputType.number,
                      ),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: TextFormField(
                        controller: kController,
                        decoration: InputDecoration(hintText: 'K', border: OutlineInputBorder()),
                        keyboardType: TextInputType.number,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _calculateFertilizer,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        padding: EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: Text('📊 Calculate', style: TextStyle(fontSize: 16, color: Colors.white)),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _resetForm,
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: Text('🔄 Reset', style: TextStyle(fontSize: 16)),
                    ),
                  ),
                ],
              ),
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

  void _calculateFertilizer() {
    double area = double.tryParse(areaController.text) ?? 1.0;
    double areaInHectares = selectedUnit == 'Acres' ? area * 0.4047 : (selectedUnit == 'm²' ? area / 10000 : area);
    
    double urea = areaInHectares * 100;
    double dap = areaInHectares * 50;
    double mop = areaInHectares * 30;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Fertilizer Recommendation'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('For $area $selectedUnit of $selectedCrop:'),
            SizedBox(height: 10),
            Text('• Urea: ${urea.toStringAsFixed(1)} kg'),
            Text('• DAP: ${dap.toStringAsFixed(1)} kg'),
            Text('• MOP: ${mop.toStringAsFixed(1)} kg'),
            SizedBox(height: 10),
            Text('Apply in 2-3 split doses during growth period.'),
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

  void _resetForm() {
    setState(() {
      areaController.text = '1.0';
      nController.clear();
      pController.clear();
      kController.clear();
    });
  }
}