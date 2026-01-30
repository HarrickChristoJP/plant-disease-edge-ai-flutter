import 'package:flutter/material.dart';

// Add this at the top - Karma & Reputation System
class KarmaSystem {
  static final Map<String, dynamic> currentUser = {
    'name': 'Current User',
    'karma': 45,
    'role': '🌾 Active Farmer',
    'badge': '🌾',
    'avatar': '👤'
  };

  static void updateKarma(String action) {
    switch (action) {
      case 'post_discussion':
        currentUser['karma'] += 5;
        break;
      case 'reply':
        currentUser['karma'] += 2;
        break;
      case 'like_received':
        currentUser['karma'] += 1;
        break;
      case 'save_tip':
        currentUser['karma'] += 3;
        break;
      case 'post_reported':
        currentUser['karma'] -= 5;
        break;
    }
    // Update role based on karma
    if (currentUser['karma'] >= 100) {
      currentUser['role'] = '⭐ Community Leader';
      currentUser['badge'] = '⭐';
    } else if (currentUser['karma'] >= 51) {
      currentUser['role'] = '🧑‍🌾 Trusted Farmer';
      currentUser['badge'] = '🧑‍🌾';
    } else if (currentUser['karma'] >= 21) {
      currentUser['role'] = '🌾 Active Farmer';
      currentUser['badge'] = '🌾';
    } else {
      currentUser['role'] = '🌱 New Farmer';
      currentUser['badge'] = '🌱';
    }
  }

  static String getRole(int karma) {
    if (karma >= 100) return '⭐ Community Leader';
    if (karma >= 51) return '🧑‍🌾 Trusted Farmer';
    if (karma >= 21) return '🌾 Active Farmer';
    return '🌱 New Farmer';
  }

  static String getBadge(int karma) {
    if (karma >= 100) return '⭐';
    if (karma >= 51) return '🧑‍🌾';
    if (karma >= 21) return '🌾';
    return '🌱';
  }
}

// Add this - Community Insights Model
class CommunityInsights {
  static Map<String, dynamic> getInsights(List<Map<String, dynamic>> discussions) {
    // Count categories
    Map<String, int> categoryCount = {};
    Map<String, int> tagCount = {};
    int pestCount = 0;
    int marketCount = 0;
    int todayCount = 0;

    for (var discussion in discussions) {
      // Category count
      String category = discussion['category'];
      categoryCount[category] = (categoryCount[category] ?? 0) + 1;

      // Tag analysis
      List<String> tags = List<String>.from(discussion['tags']);
      for (var tag in tags) {
        tagCount[tag] = (tagCount[tag] ?? 0) + 1;
        if (tag.toLowerCase().contains('pest')) pestCount++;
        if (tag.toLowerCase().contains('market')) marketCount++;
      }

      // Time analysis (mock: assume first 2 are today)
      if (discussion['id'] <= 2) todayCount++;
    }

    // Find trending category
    String trendingCategory = 'General';
    int maxCount = 0;
    categoryCount.forEach((key, value) {
      if (value > maxCount) {
        maxCount = value;
        trendingCategory = key;
      }
    });

    // Find trending tag
    String trendingTag = 'organic';
    maxCount = 0;
    tagCount.forEach((key, value) {
      if (value > maxCount) {
        maxCount = value;
        trendingTag = key;
      }
    });

    return {
      'trendingTopic': trendingCategory,
      'trendingTag': trendingTag,
      'discussionsToday': todayCount,
      'pestDiscussions': pestCount,
      'marketDiscussions': marketCount,
      'activeFarmers': discussions.length > 0 ? discussions.length * 2 : 12,
      'commonIssue': pestCount > marketCount ? 'Pest Control' : 'Market Prices',
    };
  }
}

// Add this - Discussion Detail Page
class DiscussionDetailPage extends StatefulWidget {
  final Map<String, dynamic> discussion;
  final List<Map<String, dynamic>> replies;

  const DiscussionDetailPage({
    Key? key,
    required this.discussion,
    required this.replies,
  }) : super(key: key);

  @override
  _DiscussionDetailPageState createState() => _DiscussionDetailPageState();
}

class _DiscussionDetailPageState extends State<DiscussionDetailPage> {
  final TextEditingController _replyController = TextEditingController();
  final List<Map<String, dynamic>> _localReplies = [];
  bool _isLiked = false;
  int _likeCount = 0;

  @override
  void initState() {
    super.initState();
    _likeCount = widget.discussion['likes'];
    _isLiked = false;
    _localReplies.addAll(widget.replies);
  }

  void _postReply() {
    if (_replyController.text.trim().length < 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Reply must be at least 10 characters'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final newReply = {
      'id': _localReplies.length + 1,
      'user': KarmaSystem.currentUser['name'],
      'avatar': KarmaSystem.currentUser['avatar'],
      'role': KarmaSystem.currentUser['role'],
      'time': 'Just now',
      'message': _replyController.text.trim(),
      'karma': KarmaSystem.currentUser['karma'],
    };

    setState(() {
      _localReplies.insert(0, newReply);
      _replyController.clear();
    });

    // Update karma for replying
    KarmaSystem.updateKarma('reply');
    
    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Reply posted successfully! +2 Karma'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _likeCount = _isLiked ? _likeCount + 1 : _likeCount - 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Discussion'),
        backgroundColor: Color(0xFF0A8F3A),
      ),
      body: Column(
        children: [
          // Header
          Container(
            padding: EdgeInsets.all(16),
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Category Badge
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Color(0xFF0A8F3A).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    widget.discussion['category'],
                    style: TextStyle(
                      color: Color(0xFF0A8F3A),
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
                SizedBox(height: 12),
                // Title
                Text(
                  widget.discussion['title'],
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1A1A1A),
                  ),
                ),
                SizedBox(height: 12),
                // Author Info with Karma Badge
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Color(0xFF0A8F3A).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(child: Text(widget.discussion['authorImage'], style: TextStyle(fontSize: 20))),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                widget.discussion['author'],
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                              SizedBox(width: 6),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade100,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  KarmaSystem.getBadge(widget.discussion['karma'] ?? 0),
                                  style: TextStyle(fontSize: 12),
                                ),
                              ),
                            ],
                          ),
                          Text(
                            '${widget.discussion['time']} • ${KarmaSystem.getRole(widget.discussion['karma'] ?? 0)}',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Divider(height: 1),
          // Main Content
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Content
                        Text(
                          widget.discussion['content'],
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[800],
                            height: 1.5,
                          ),
                        ),
                        SizedBox(height: 16),
                        // Tags
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: (widget.discussion['tags'] as List).map<Widget>((tag) {
                            return Container(
                              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: Color(0xFF0A8F3A).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Text(
                                '#$tag',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF0A8F3A),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        SizedBox(height: 24),
                        // Stats Row
                        Container(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            border: Border(top: BorderSide(color: Colors.grey.shade200)),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              GestureDetector(
                                onTap: _toggleLike,
                                child: Column(
                                  children: [
                                    Icon(
                                      _isLiked ? Icons.favorite : Icons.favorite_border,
                                      color: _isLiked ? Colors.red : Colors.grey,
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      '$_likeCount',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                children: [
                                  Icon(Icons.chat_bubble_outline, color: Colors.grey),
                                  SizedBox(height: 4),
                                  Text(
                                    '${_localReplies.length}',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  Icon(Icons.share_outlined, color: Colors.grey),
                                  SizedBox(height: 4),
                                  Text(
                                    'Share',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        // Replies Section
                        SizedBox(height: 24),
                        Text(
                          'Replies (${_localReplies.length})',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1A1A1A),
                          ),
                        ),
                        SizedBox(height: 16),
                        ..._localReplies.map((reply) => _buildReplyCard(reply)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Reply Input
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey.shade200)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: TextField(
                      controller: _replyController,
                      decoration: InputDecoration(
                        hintText: 'Type your reply...',
                        border: InputBorder.none,
                        hintStyle: TextStyle(color: Colors.grey),
                      ),
                      maxLines: null,
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Color(0xFF0A8F3A),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: IconButton(
                    icon: Icon(Icons.send, color: Colors.white),
                    onPressed: _postReply,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReplyCard(Map<String, dynamic> reply) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: Color(0xFF0A8F3A).withOpacity(0.1),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Center(child: Text(reply['avatar'] ?? '👤', style: TextStyle(fontSize: 16))),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      reply['user'],
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    SizedBox(width: 6),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        KarmaSystem.getBadge(reply['karma'] ?? 0),
                        style: TextStyle(fontSize: 10),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 2),
                Text(
                  '${reply['time']} • ${KarmaSystem.getRole(reply['karma'] ?? 0)}',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  reply['message'],
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[800],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CommunityPage extends StatefulWidget {
  @override
  _CommunityPageState createState() => _CommunityPageState();
}

class _CommunityPageState extends State<CommunityPage> {
  int _currentTab = 0;
  final List<String> _tabs = ['Discussions', 'Trending', 'Expert Tips', 'News', 'Live Chat'];
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _chatController = TextEditingController();
  final TextEditingController _postTitleController = TextEditingController();
  final TextEditingController _postContentController = TextEditingController();
  
  bool _isSearching = false;
  String _searchQuery = '';
  String _selectedCategory = 'General';
  bool _isRefreshing = false;
  
  // State management
  Set<int> _likedDiscussions = {};
  Set<int> _savedTips = {};
  Set<int> _savedNews = {};
  Set<int> _expandedDiscussions = {};
  Map<int, int> _discussionLikeCounts = {};
  Map<int, bool> _discussionIsLiked = {};
  
  // Karma disclaimer flag
  bool _showKarmaDisclaimer = true;
  
  // Sample data with IDs and Karma
  final List<Map<String, dynamic>> _discussions = [
    {
      'id': 1,
      'title': 'Best organic fertilizers for vegetable gardens',
      'author': 'GreenThumbGuru',
      'authorImage': '👨‍🌾',
      'role': 'expert',
      'time': '2 hours ago',
      'replies': 52,
      'likes': 124,
      'category': 'Fertilizers',
      'tags': ['organic', 'vegetables', 'gardening'],
      'content': 'Share your experiences and learn from fellow farmers about the most effective organic fertilizers for different types of vegetables. I\'ve been using compost tea for tomatoes and it has doubled my yield!',
      'karma': 156,  // Added karma
      'repliesList': [  // Added replies for detail page
        {
          'id': 1,
          'user': 'OrganicFarmer',
          'avatar': '👩‍🌾',
          'time': '1 hour ago',
          'message': 'Great advice! I also use banana peel fertilizer for flowering plants.',
          'karma': 42,
        },
        {
          'id': 2,
          'user': 'FarmNewbie',
          'avatar': '🌱',
          'time': '30 min ago',
          'message': 'How often should I apply compost tea? New farmer here!',
          'karma': 12,
        },
      ],
    },
    {
      'id': 2,
      'title': 'How I reduced my farming costs by 40%',
      'author': 'BudgetFarmer',
      'authorImage': '👩‍🌾',
      'role': 'farmer',
      'time': '5 hours ago',
      'replies': 34,
      'likes': 89,
      'category': 'Cost Management',
      'tags': ['budget', 'cost-saving', 'efficiency'],
      'content': 'Practical tips on reducing operational costs without compromising on quality or yield. Bulk buying with neighbors and shared equipment rental saved me thousands!',
      'karma': 78,  // Added karma
      'repliesList': [
        {
          'id': 1,
          'user': 'SmartFarmer',
          'avatar': '🧑‍🌾',
          'time': '3 hours ago',
          'message': 'Can you share more about the equipment sharing program?',
          'karma': 65,
        },
      ],
    },
    {
      'id': 3,
      'title': 'Companion planting secrets that actually work',
      'author': 'PlantWhisperer',
      'authorImage': '🌿',
      'role': 'expert',
      'time': '1 day ago',
      'replies': 21,
      'likes': 156,
      'category': 'Planting',
      'tags': ['companion', 'pest-control', 'organic'],
      'content': 'Learn about plant combinations that naturally repel pests and improve growth. Marigolds with tomatoes really work!',
      'karma': 210,  // Added karma
      'repliesList': [],
    },
    {
      'id': 4,
      'title': 'Irrigation systems for sloping terrains',
      'author': 'WaterMaster',
      'authorImage': '💧',
      'role': 'farmer',
      'time': '2 days ago',
      'replies': 18,
      'likes': 67,
      'category': 'Irrigation',
      'tags': ['water', 'irrigation', 'terrain'],
      'content': 'Best practices for efficient water usage in farms with uneven terrain.',
      'karma': 32,  // Added karma
      'repliesList': [],
    },
  ];

  final List<Map<String, dynamic>> _trendingTopics = [
    {
      'id': 1,
      'title': 'Best drought-resistant crops for dry regions',
      'description': 'Farmers share their experiences with crops that thrive in water-scarce conditions',
      'engagement': '1.2k farmers discussing',
      'trending': true,
      'crop': 'Rice',
    },
    {
      'id': 2,
      'title': 'Government subsidies for sustainable farming',
      'description': 'Latest updates on agricultural subsidies and how to apply',
      'engagement': '850 farmers discussing',
      'trending': true,
      'crop': 'Multiple',
    },
    {
      'id': 3,
      'title': 'Preparing for monsoon season',
      'description': 'Essential preparations and protective measures for the upcoming rains',
      'engagement': '540 farmers discussing',
      'trending': false,
      'crop': 'Wheat',
    },
    {
      'id': 4,
      'title': 'Vertical farming in urban areas',
      'description': 'Innovative approaches to farming in limited urban spaces',
      'engagement': '320 farmers discussing',
      'trending': true,
      'crop': 'Vegetables',
    },
  ];

  final List<Map<String, dynamic>> _expertTips = [
    {
      'id': 1,
      'tip': 'Always test your soil pH before planting season for optimal results',
      'expert': 'Dr. Rajesh Kumar',
      'expertise': 'Soil Scientist',
      'image': 'https://www.shutterstock.com/image-photo/portrait-young-indian-male-scientist-600nw-2170693315.jpg',
      'likes': 142,
      'verified': true,
      'karma': 350,  // Added karma
    },
    {
      'id': 2,
      'tip': 'Water your plants early in the morning to reduce evaporation and prevent fungal diseases',
      'expert': 'Priya Sharma',
      'expertise': 'Agricultural Engineer',
      'image': 'https://img.freepik.com/free-photo/portrait-young-indian-business-woman_171337-1660.jpg',
      'likes': 98,
      'verified': true,
      'karma': 280,
    },
    {
      'id': 3,
      'tip': 'Rotate crops annually to prevent soil depletion and pest buildup',
      'expert': 'Amit Patel',
      'expertise': 'Agronomist',
      'image': 'https://t4.ftcdn.net/jpg/03/83/25/83/360_F_383258331_D8imaEMl8Q3lf7EKU2Pi78Cn0R7KkW9o.jpg',
      'likes': 76,
      'verified': true,
      'karma': 195,
    },
    {
      'id': 4,
      'tip': 'Use natural predators like ladybugs instead of chemical pesticides',
      'expert': 'Green Farmers Collective',
      'expertise': 'Organic Farming',
      'image': 'https://img.freepik.com/free-vector/organic-farming-logo_23-2148577184.jpg',
      'likes': 203,
      'verified': false,
      'karma': 420,
    },
  ];

  final List<Map<String, dynamic>> _news = [
    {
      'id': 1,
      'title': 'New Organic Certification Standards Announced',
      'description': 'Government introduces stricter guidelines for organic produce certification',
      'source': 'Agricultural Times',
      'time': '4 hours ago',
      'image': 'https://img.freepik.com/free-photo/arrangement-vegetables-with-wooden-background_23-2148708049.jpg',
    },
    {
      'id': 2,
      'title': 'Innovative Drip Irrigation Systems Saving 60% Water',
      'description': 'New technology promises significant water conservation for farmers',
      'source': 'FarmTech News',
      'time': '1 day ago',
      'image': 'https://img.freepik.com/free-photo/close-up-plant-watering_23-2149215466.jpg',
    },
    {
      'id': 3,
      'title': 'Wheat Prices Reach 5-Year High Amid Global Shortages',
      'description': 'Market analysis and what it means for Indian farmers',
      'source': 'Market Watch',
      'time': '2 days ago',
      'image': 'https://img.freepik.com/free-photo/golden-wheat-field-sunset_1150-16798.jpg',
    },
  ];

  final List<Map<String, dynamic>> _liveChat = [
    {
      'id': 1,
      'user': 'Rahul Kumar',
      'message': 'Any recommendations for natural pest control?',
      'time': '2 min ago',
      'online': true,
      'image': '👨‍🌾',
      'karma': 56,
    },
    {
      'id': 2,
      'user': 'Priya Sharma',
      'message': 'Try neem oil spray - works wonders for my tomatoes',
      'time': '1 min ago',
      'online': true,
      'image': '👩‍🌾',
      'karma': 89,
    },
    {
      'id': 3,
      'user': 'FarmExpert_123',
      'message': 'Mix 1L water with 5ml neem oil and a few drops of soap as emulsifier',
      'time': 'Now',
      'online': true,
      'image': '🌿',
      'karma': 210,
    },
  ];

  final List<String> _categories = [
    'Fertilizer',
    'Pest Control',
    'Market',
    'Irrigation',
    'General'
  ];

  @override
  void initState() {
    super.initState();
    // Initialize like counts
    for (var discussion in _discussions) {
      _discussionLikeCounts[discussion['id']] = discussion['likes'];
      _discussionIsLiked[discussion['id']] = false;
    }
  }

  Future<void> _refreshData() async {
    setState(() {
      _isRefreshing = true;
    });
    
    await Future.delayed(Duration(seconds: 1));
    
    setState(() {
      _isRefreshing = false;
    });
  }

  void _toggleLikeDiscussion(int id) {
    setState(() {
      if (_discussionIsLiked[id] == true) {
        _discussionLikeCounts[id] = _discussionLikeCounts[id]! - 1;
        _discussionIsLiked[id] = false;
      } else {
        _discussionLikeCounts[id] = _discussionLikeCounts[id]! + 1;
        _discussionIsLiked[id] = true;
      }
    });
  }

  void _toggleSaveTip(int id) {
    setState(() {
      if (_savedTips.contains(id)) {
        _savedTips.remove(id);
        KarmaSystem.currentUser['karma'] -= 3; // Remove karma for unsaving
      } else {
        _savedTips.add(id);
        KarmaSystem.updateKarma('save_tip');
      }
    });
  }

  void _toggleSaveNews(int id) {
    setState(() {
      if (_savedNews.contains(id)) {
        _savedNews.remove(id);
      } else {
        _savedNews.add(id);
      }
    });
  }

  void _toggleExpandDiscussion(int id) {
    setState(() {
      if (_expandedDiscussions.contains(id)) {
        _expandedDiscussions.remove(id);
      } else {
        _expandedDiscussions.add(id);
      }
    });
  }

  void _showComingSoonSnackbar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Feature coming soon'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _showLiveChatWarning() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Live chat will be enabled soon'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  // Add this function - Navigate to Discussion Detail Page
  void _openDiscussionDetail(Map<String, dynamic> discussion) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DiscussionDetailPage(
          discussion: discussion,
          replies: List<Map<String, dynamic>>.from(discussion['repliesList'] ?? []),
        ),
      ),
    );
  }

  // Add this widget - User Badge with Karma
  Widget _buildUserBadge(int karma, {bool small = false}) {
    final badge = KarmaSystem.getBadge(karma);
    final role = KarmaSystem.getRole(karma);
    
    return Container(
      padding: EdgeInsets.symmetric(horizontal: small ? 4 : 6, vertical: small ? 1 : 2),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: small ? MainAxisSize.min : MainAxisSize.min,
        children: [
          Text(
            badge,
            style: TextStyle(fontSize: small ? 10 : 12),
          ),
          if (!small) SizedBox(width: 2),
          if (!small)
            Text(
              role.split(' ')[1] ?? role,
              style: TextStyle(
                fontSize: 10,
                color: Colors.grey[700],
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Calculate insights
    final insights = CommunityInsights.getInsights(_discussions);
    
    return Scaffold(
      backgroundColor: Color(0xFFF8FAF8),
      body: RefreshIndicator(
        onRefresh: _refreshData,
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            SliverAppBar(
              expandedHeight: 180,
              floating: false,
              pinned: true,
              backgroundColor: Colors.white,
              elevation: 0,
              flexibleSpace: FlexibleSpaceBar(
                collapseMode: CollapseMode.pin,
                background: _buildHeader(),
              ),
              bottom: PreferredSize(
                preferredSize: Size.fromHeight(50),
                child: _buildTabBar(),
              ),
            ),
            // Add Karma Disclaimer Banner
            if (_showKarmaDisclaimer)
              SliverToBoxAdapter(
                child: Container(
                  padding: EdgeInsets.all(12),
                  margin: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Color(0xFFFFF8E1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Color(0xFFFFECB3)),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline, size: 16, color: Color(0xFFF57C00)),
                      SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Karma System Activated',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFFF57C00),
                              ),
                            ),
                            Text(
                              'High reputation reflects community engagement, not professional advice.',
                              style: TextStyle(
                                fontSize: 11,
                                color: Color(0xFFF57C00),
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.close, size: 16),
                        onPressed: () {
                          setState(() {
                            _showKarmaDisclaimer = false;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),
            SliverToBoxAdapter(
              child: _buildQuickActions(),
            ),
            // Add Community Insights Card
            SliverToBoxAdapter(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _currentTab = 0; // Switch to Discussions tab
                  });
                  _scrollController.animateTo(
                    0,
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
                child: Container(
                  margin: EdgeInsets.all(16),
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 8,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.insights, color: Color(0xFF0A8F3A)),
                          SizedBox(width: 8),
                          Text(
                            'Community Insights',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF1A1A1A),
                            ),
                          ),
                          Spacer(),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Color(0xFF0A8F3A).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              'Live',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF0A8F3A),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildInsightItem('🔥', 'Trending', insights['trendingTopic']),
                          _buildInsightItem('💬', 'Today', '${insights['discussionsToday']}'),
                          _buildInsightItem('🧑‍🌾', 'Active', '${insights['activeFarmers']}'),
                          _buildInsightItem('⚠️', 'Issue', insights['commonIssue']),
                        ],
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Tap to explore community →',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: _buildTabContent(),
            ),
          ],
        ),
      ),
      floatingActionButton: _currentTab == 4 ? _buildChatInput() : _buildCreatePostButton(),
    );
  }

  Widget _buildInsightItem(String icon, String label, String value) {
    return Column(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Color(0xFF0A8F3A).withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              icon,
              style: TextStyle(fontSize: 24),
            ),
          ),
        ),
        SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1A1A1A),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top + 16, left: 16, right: 16, bottom: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0A8F3A), Color(0xFF4CAF50)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(Icons.people, color: Color(0xFF0A8F3A), size: 24),
                      ),
                      SizedBox(width: 12),
                      Text(
                        'Farmer Community',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          children: [
                            Text(
                              KarmaSystem.currentUser['badge'],
                              style: TextStyle(fontSize: 12),
                            ),
                            SizedBox(width: 4),
                            Text(
                              KarmaSystem.currentUser['role'],
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 8),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          '${KarmaSystem.currentUser['karma']} Karma',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(Icons.people, size: 16, color: Colors.white),
                    SizedBox(width: 4),
                    Text(
                      '1.2k Online',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Icon(Icons.search, color: Colors.grey),
                SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search discussions, tips, or farmers...',
                      border: InputBorder.none,
                      hintStyle: TextStyle(color: Colors.grey),
                    ),
                    onChanged: (value) {
                      setState(() {
                        _searchQuery = value;
                        _isSearching = value.isNotEmpty;
                      });
                    },
                  ),
                ),
                if (_isSearching)
                  IconButton(
                    icon: Icon(Icons.close, size: 20),
                    onPressed: () {
                      _searchController.clear();
                      setState(() {
                        _searchQuery = '';
                        _isSearching = false;
                      });
                    },
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      height: 50,
      color: Colors.white,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _tabs.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              setState(() {
                _currentTab = index;
              });
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: _currentTab == index ? Color(0xFF0A8F3A) : Colors.transparent,
                    width: 3,
                  ),
                ),
              ),
              child: Text(
                _tabs[index],
                style: TextStyle(
                  fontWeight: _currentTab == index ? FontWeight.w700 : FontWeight.w500,
                  color: _currentTab == index ? Color(0xFF0A8F3A) : Colors.grey,
                  fontSize: 14,
                  fontFamily: 'Poppins',
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildQuickActions() {
    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildQuickAction(Icons.video_library, 'Live Stream', Color(0xFF2196F3), badge: 'LIVE'),
          _buildQuickAction(Icons.groups, 'Groups', Color(0xFFFF9800)),
          _buildQuickAction(Icons.event, 'Events', Color(0xFF9C27B0)),
          _buildQuickAction(Icons.menu_book, 'Resources', Color(0xFF4CAF50)),
        ],
      ),
    );
  }

  Widget _buildQuickAction(IconData icon, String label, Color color, {String? badge}) {
    return GestureDetector(
      onTap: _showComingSoonSnackbar,
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              if (badge != null)
                Positioned(
                  right: -2,
                  top: -2,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      badge,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 8,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabContent() {
    if (_isRefreshing) {
      return Container(
        height: 200,
        child: Center(
          child: CircularProgressIndicator(color: Color(0xFF0A8F3A)),
        ),
      );
    }

    if (_searchQuery.isNotEmpty) {
      return _buildSearchResults();
    }

    switch (_currentTab) {
      case 0:
        return _buildDiscussionsTab();
      case 1:
        return _buildTrendingTab();
      case 2:
        return _buildExpertTipsTab();
      case 3:
        return _buildNewsTab();
      case 4:
        return _buildLiveChatTab();
      default:
        return _buildDiscussionsTab();
    }
  }

  Widget _buildSearchResults() {
    final filteredDiscussions = _discussions.where((discussion) =>
        discussion['title'].toLowerCase().contains(_searchQuery.toLowerCase()) ||
        discussion['content'].toLowerCase().contains(_searchQuery.toLowerCase()) ||
        discussion['tags'].any((tag) => tag.toLowerCase().contains(_searchQuery.toLowerCase())) ||
        discussion['author'].toLowerCase().contains(_searchQuery.toLowerCase()) ||
        discussion['category'].toLowerCase().contains(_searchQuery.toLowerCase()));

    if (filteredDiscussions.isEmpty) {
      return Container(
        padding: EdgeInsets.all(32),
        child: Column(
          children: [
            Icon(Icons.search, size: 64, color: Colors.grey[300]),
            SizedBox(height: 16),
            Text(
              'No results found',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Try searching with different keywords',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            'Search Results (${filteredDiscussions.length})',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A1A1A),
            ),
          ),
        ),
        ...filteredDiscussions.map((discussion) => _buildDiscussionCard(discussion)),
      ],
    );
  }

  Widget _buildDiscussionsTab() {
    if (_discussions.isEmpty) {
      return Container(
        height: 300,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.forum_outlined, size: 64, color: Colors.grey[300]),
              SizedBox(height: 16),
              Text(
                'No discussions yet',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[600],
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Be the first to start a discussion',
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            'Recent Discussions',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A1A1A),
            ),
          ),
        ),
        ..._discussions.map((discussion) => _buildDiscussionCard(discussion)),
        SizedBox(height: 16),
        _buildPopularCategories(),
      ],
    );
  }

  Widget _buildDiscussionCard(Map<String, dynamic> discussion) {
    final isExpanded = _expandedDiscussions.contains(discussion['id']);
    final isLiked = _discussionIsLiked[discussion['id']] ?? false;
    final likeCount = _discussionLikeCounts[discussion['id']] ?? discussion['likes'];
    final role = discussion['role'] ?? 'farmer';
    final karma = discussion['karma'] ?? 0;

    return GestureDetector(
      onTap: () => _openDiscussionDetail(discussion),
      child: Card(
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: Colors.grey.shade200),
        ),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Color(0xFF0A8F3A).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(child: Text(discussion['authorImage'], style: TextStyle(fontSize: 20))),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              discussion['author'],
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                            SizedBox(width: 6),
                            if (role == 'expert')
                              Icon(Icons.verified, size: 14, color: Colors.blue),
                            SizedBox(width: 4),
                            _buildUserBadge(karma, small: true),
                          ],
                        ),
                        Text(
                          '${discussion['time']} • ${KarmaSystem.getRole(karma)}',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Color(0xFF0A8F3A).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      discussion['category'],
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF0A8F3A),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              Text(
                discussion['title'],
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1A1A1A),
                ),
              ),
              SizedBox(height: 8),
              Text(
                discussion['content'],
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                  height: 1.4,
                ),
                maxLines: isExpanded ? null : 2,
                overflow: isExpanded ? null : TextOverflow.ellipsis,
              ),
              if (!isExpanded && discussion['content'].length > 100)
                Text(
                  '...Tap to read more',
                  style: TextStyle(
                    color: Color(0xFF0A8F3A),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: (discussion['tags'] as List).map<Widget>((tag) {
                  return Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      '#$tag',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[700],
                      ),
                    ),
                  );
                }).toList(),
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  InkWell(
                    onTap: () => _toggleLikeDiscussion(discussion['id']),
                    child: Row(
                      children: [
                        Icon(
                          isLiked ? Icons.favorite : Icons.favorite_border,
                          size: 18,
                          color: isLiked ? Colors.red : Colors.grey,
                        ),
                        SizedBox(width: 4),
                        Text(
                          '$likeCount',
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            color: Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 16),
                  _buildActionButton(Icons.chat_bubble_outline, '${discussion['replies']}', Colors.blue),
                  Spacer(),
                  TextButton(
                    onPressed: () => _openDiscussionDetail(discussion),
                    child: Text(
                      'Join Discussion',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF0A8F3A),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String count, Color color) {
    return Row(
      children: [
        Icon(icon, size: 18, color: color),
        SizedBox(width: 4),
        Text(
          count,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: Colors.grey[700],
          ),
        ),
      ],
    );
  }

  Widget _buildPopularCategories() {
    final categories = ['Fertilizers', 'Irrigation', 'Pest Control', 'Organic', 'Equipment', 'Market Prices'];

    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Popular Categories',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A1A1A),
            ),
          ),
          SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: categories.map((category) {
              return Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Color(0xFF0A8F3A).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  category,
                  style: TextStyle(
                    color: Color(0xFF0A8F3A),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildTrendingTab() {
    if (_trendingTopics.isEmpty) {
      return Container(
        height: 300,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.trending_up_outlined, size: 64, color: Colors.grey[300]),
              SizedBox(height: 16),
              Text(
                'No trending topics today',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[600],
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Check back later for trending discussions',
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      );
    }

    return ListView(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(16),
      children: [
        Text(
          'Trending Topics',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1A1A1A),
          ),
        ),
        SizedBox(height: 16),
        ..._trendingTopics.map((topic) => _buildTrendingCard(topic)),
      ],
    );
  }

  Widget _buildTrendingCard(Map<String, dynamic> topic) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (topic['trending'])
                  Row(
                    children: [
                      Icon(Icons.trending_up, size: 16, color: Colors.red),
                      SizedBox(width: 4),
                      Text(
                        'TRENDING',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Colors.red,
                        ),
                      ),
                    ],
                  ),
                if (topic['crop'] != null)
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Color(0xFF0A8F3A).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      children: [
                        Text('🌾', style: TextStyle(fontSize: 12)),
                        SizedBox(width: 4),
                        Text(
                          topic['crop'],
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF0A8F3A),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            SizedBox(height: 8),
            Text(
              topic['title'],
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1A1A1A),
              ),
            ),
            SizedBox(height: 8),
            Text(
              topic['description'],
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.people, size: 16, color: Colors.grey),
                SizedBox(width: 4),
                Text(
                  topic['engagement'],
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                Spacer(),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'View Discussion',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF0A8F3A),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExpertTipsTab() {
    if (_expertTips.isEmpty) {
      return Container(
        height: 300,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.lightbulb_outline, size: 64, color: Colors.grey[300]),
              SizedBox(height: 16),
              Text(
                'No expert tips today',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[600],
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Check back later for expert advice',
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      );
    }

    return ListView(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(16),
      children: [
        Text(
          'Expert Farming Tips',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1A1A1A),
          ),
        ),
        SizedBox(height: 8),
        Container(
          margin: EdgeInsets.only(bottom: 16),
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Color(0xFFE8F5E9),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Color(0xFFC8E6C9)),
          ),
          child: Text(
            'Tips are general guidance. Consult local agricultural officers for specific advice.',
            style: TextStyle(
              fontSize: 12,
              color: Color(0xFF2E7D32),
              fontStyle: FontStyle.italic,
            ),
          ),
        ),
        ..._expertTips.map((tip) => _buildExpertTipCard(tip)),
      ],
    );
  }

  Widget _buildExpertTipCard(Map<String, dynamic> tip) {
    final isSaved = _savedTips.contains(tip['id']);
    final karma = tip['karma'] ?? 0;

    return Card(
      margin: EdgeInsets.only(bottom: 16),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: Color(0xFF0A8F3A).withOpacity(0.1),
                  radius: 24,
                  child: Icon(Icons.school, color: Color(0xFF0A8F3A), size: 20),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            tip['expert'],
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          if (tip['verified'])
                            SizedBox(width: 4),
                          if (tip['verified'])
                            Icon(Icons.verified, size: 14, color: Colors.blue),
                          SizedBox(width: 6),
                          _buildUserBadge(karma, small: true),
                        ],
                      ),
                      Text(
                        '${tip['expertise']} • ${KarmaSystem.getRole(karma)}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: Icon(
                    isSaved ? Icons.bookmark : Icons.bookmark_border,
                    size: 20,
                    color: isSaved ? Color(0xFF0A8F3A) : Colors.grey,
                  ),
                  onPressed: () => _toggleSaveTip(tip['id']),
                ),
              ],
            ),
            SizedBox(height: 16),
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Color(0xFF0A8F3A).withOpacity(0.05),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(Icons.lightbulb_outline, size: 24, color: Color(0xFF0A8F3A)),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      tip['tip'],
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF1A1A1A),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12),
            Row(
              children: [
                IconButton(
                  icon: Icon(Icons.favorite_border, size: 20),
                  onPressed: () {},
                ),
                Text('${tip['likes']}'),
                Spacer(),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'View Similar Discussions',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF0A8F3A),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNewsTab() {
    return ListView(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(16),
      children: [
        Text(
          'Latest Farming News',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1A1A1A),
          ),
        ),
        SizedBox(height: 8),
        Container(
          margin: EdgeInsets.only(bottom: 16),
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Color(0xFFFFF8E1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Color(0xFFFFECB3)),
          ),
          child: Text(
            'News is aggregated from public sources. Verify with local authorities before action.',
            style: TextStyle(
              fontSize: 12,
              color: Color(0xFFF57C00),
              fontStyle: FontStyle.italic,
            ),
          ),
        ),
        ..._news.map((news) => _buildNewsCard(news)),
      ],
    );
  }

  Widget _buildNewsCard(Map<String, dynamic> news) {
    final isSaved = _savedNews.contains(news['id']);

    return Card(
      margin: EdgeInsets.only(bottom: 16),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 180,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
              image: DecorationImage(
                image: NetworkImage(news['image']),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Color(0xFF0A8F3A).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        'NEWS',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0A8F3A),
                        ),
                      ),
                    ),
                    Spacer(),
                    IconButton(
                      icon: Icon(
                        isSaved ? Icons.bookmark : Icons.bookmark_border,
                        size: 20,
                        color: isSaved ? Color(0xFF0A8F3A) : Colors.grey,
                      ),
                      onPressed: () => _toggleSaveNews(news['id']),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Text(
                  news['title'],
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A1A1A),
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  news['description'],
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Source: ${news['source']} • ${news['time']}',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {},
                        child: Text('Save for Later'),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: Color(0xFF0A8F3A)),
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        child: Text('Read Full Story'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF0A8F3A),
                        ),
                      ),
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

  Widget _buildLiveChatTab() {
    return ListView(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(16),
      children: [
        Text(
          'Live Community Chat',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1A1A1A),
          ),
        ),
        SizedBox(height: 8),
        Container(
          margin: EdgeInsets.only(bottom: 16),
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Color(0xFFFFF3E0),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Color(0xFFFFCC80)),
          ),
          child: Row(
            children: [
              Icon(Icons.info_outline, size: 16, color: Color(0xFFEF6C00)),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  '⚠️ Community discussion only — not expert advice',
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFFEF6C00),
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Color(0xFF0A8F3A).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Center(
                      child: Text(
                        '👨‍🌾',
                        style: TextStyle(fontSize: 24),
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'You (${KarmaSystem.currentUser['role']})',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          '${KarmaSystem.currentUser['karma']} Karma • Tap to send a message',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Color(0xFF0A8F3A),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.person, size: 12, color: Colors.white),
                        SizedBox(width: 4),
                        Text(
                          '42 Online',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              ..._liveChat.map((chat) => _buildChatMessage(chat)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildChatMessage(Map<String, dynamic> chat) {
    final karma = chat['karma'] ?? 0;
    
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: Color(0xFF0A8F3A).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Center(
                  child: Text(
                    chat['image'],
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
              if (chat['online'])
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      chat['user'],
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                    SizedBox(width: 4),
                    _buildUserBadge(karma, small: true),
                    SizedBox(width: 8),
                    Text(
                      chat['time'],
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    chat['message'],
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChatInput() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _chatController,
              decoration: InputDecoration(
                hintText: 'Type your message...',
                border: InputBorder.none,
              ),
            ),
          ),
          SizedBox(width: 8),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Color(0xFF0A8F3A),
              borderRadius: BorderRadius.circular(20),
            ),
            child: IconButton(
              icon: Icon(Icons.send, color: Colors.white, size: 20),
              onPressed: _showLiveChatWarning,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCreatePostButton() {
    return FloatingActionButton(
      onPressed: () {
        showDialog(
          context: context,
          builder: (context) => _buildCreatePostDialog(),
        );
      },
      backgroundColor: Color(0xFF0A8F3A),
      child: Icon(Icons.add, color: Colors.white),
    );
  }

  Widget _buildCreatePostDialog() {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Color(0xFF0A8F3A).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Text(
                      KarmaSystem.currentUser['avatar'],
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      KarmaSystem.currentUser['name'],
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      '${KarmaSystem.currentUser['role']} • ${KarmaSystem.currentUser['karma']} Karma',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 16),
            Text(
              'Create New Post',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A1A1A),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: _postTitleController,
              decoration: InputDecoration(
                hintText: 'Post title (minimum 10 characters)',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _selectedCategory,
              decoration: InputDecoration(
                labelText: 'Category',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              items: _categories.map((String category) {
                return DropdownMenuItem<String>(
                  value: category,
                  child: Text(category),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  _selectedCategory = newValue!;
                });
              },
            ),
            SizedBox(height: 12),
            TextField(
              controller: _postContentController,
              decoration: InputDecoration(
                hintText: 'What would you like to discuss? (minimum 20 characters)',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              maxLines: 4,
            ),
            SizedBox(height: 12),
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Color(0xFFE8F5E9),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                children: [
                  Icon(Icons.emoji_events_outlined, size: 16, color: Color(0xFF0A8F3A)),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Posting this discussion will earn you +5 Karma Points',
                      style: TextStyle(
                        fontSize: 11,
                        color: Color(0xFF2E7D32),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12),
            Row(
              children: [
                IconButton(
                  icon: Icon(Icons.image, color: Color(0xFF0A8F3A)),
                  onPressed: _showComingSoonSnackbar,
                ),
                IconButton(
                  icon: Icon(Icons.video_library, color: Color(0xFF0A8F3A)),
                  onPressed: _showComingSoonSnackbar,
                ),
                Spacer(),
                ElevatedButton(
                  onPressed: () {
                    if (_postTitleController.text.length < 10) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Title must be at least 10 characters'),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }
                    if (_postContentController.text.length < 20) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Content must be at least 20 characters'),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }
                    
                    // Add Karma for posting
                    KarmaSystem.updateKarma('post_discussion');
                    
                    Navigator.pop(context);
                    _postTitleController.clear();
                    _postContentController.clear();
                    
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Discussion posted successfully! +5 Karma'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                  child: Text('Post'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF0A8F3A),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                'Avoid sharing exact chemical dosages. Follow local agricultural guidelines.',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey[600],
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}