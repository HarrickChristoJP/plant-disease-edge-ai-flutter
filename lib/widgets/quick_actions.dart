import 'package:flutter/material.dart';

class QuickActions extends StatelessWidget {
  final VoidCallback onFertilizerTap;
  final VoidCallback onPestControlTap;
  final VoidCallback onVideoLibraryTap;
  final VoidCallback onCropAnalyticsTap;

  QuickActions({
    required this.onFertilizerTap,
    required this.onPestControlTap,
    required this.onVideoLibraryTap,
    required this.onCropAnalyticsTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: Colors.green,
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
              onTap: onFertilizerTap,
            ),
            _buildActionCard(
              icon: Icons.bug_report,
              title: 'Pest Control',
              color: Colors.orange,
              onTap: onPestControlTap,
            ),
            _buildActionCard(
              icon: Icons.video_library,
              title: 'Video Library',
              color: Colors.purple,
              onTap: onVideoLibraryTap,
            ),
            _buildActionCard(
              icon: Icons.analytics,
              title: 'Crop Analytics',
              color: Colors.red,
              onTap: onCropAnalyticsTap,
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
            ],
          ),
        ),
      ),
    );
  }
}