import 'package:flutter/material.dart';

class VideoLibrary extends StatelessWidget {
  final VoidCallback onBack;

  VideoLibrary({required this.onBack});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> featuredVideos = [
      {'title': 'Organic Farming Basics', 'channel': 'AgriExpert', 'duration': '15:30'},
      {'title': 'Soil Health Management', 'channel': 'FarmTech', 'duration': '22:15'},
      {'title': 'Modern Irrigation', 'channel': 'WaterWise', 'duration': '18:45'},
      {'title': 'Pest Control Strategies', 'channel': 'CropCare', 'duration': '12:20'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            IconButton(
              icon: Icon(Icons.arrow_back),
              onPressed: onBack,
            ),
            SizedBox(width: 8),
            Text(
              'Video Library',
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
                itemBuilder: (context, index) => _buildVideoCard(featuredVideos[index]),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildVideoCard(Map<String, String> video) {
    return Card(
      elevation: 2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 100,
            color: Colors.grey[300],
            child: Center(
              child: Icon(Icons.play_circle_filled, color: Colors.grey[600], size: 40),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  video['title']!,
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 12),
                  maxLines: 2,
                ),
                SizedBox(height: 4),
                Text(
                  video['channel']!,
                  style: TextStyle(fontSize: 10, color: Colors.grey[600]),
                ),
                SizedBox(height: 4),
                Text(
                  video['duration']!,
                  style: TextStyle(fontSize: 10, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}