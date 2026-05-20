import 'package:flutter/material.dart';

class CareHealthyTipsPage extends StatefulWidget {
  const CareHealthyTipsPage({super.key});

  @override
  State<CareHealthyTipsPage> createState() => _CareHealthyTipsPageState();
}

class _CareHealthyTipsPageState extends State<CareHealthyTipsPage> {
  String _selectedCategory = 'Semua';

  final List<Map<String, dynamic>> _articles = [
    {
      'title': 'Cara Mengatasi Overthinking Saat Deadline',
      'readTime': '5 min read',
      'category': 'Overthinking',
      'categoryColor': const Color(0xFF2563EB),
      'categoryBgColor': const Color(0xFFEFF6FF),
      'isFeatured': true,
    },
    {
      'title': 'Teknik 5-4-3-2-1 Grounding',
      'readTime': '3 min read',
      'category': 'Stres',
      'categoryColor': const Color(0xFF2563EB),
      'categoryBgColor': const Color(0xFFEFF6FF),
      'isFeatured': false,
    },
    {
      'title': 'Tips Tidur Berkualitas',
      'readTime': '4 min read',
      'category': 'Tidur',
      'categoryColor': const Color(0xFF9333EA),
      'categoryBgColor': const Color(0xFFFAF5FF),
      'isFeatured': false,
    },
    {
      'title': 'Cara Meningkatkan Fokus Belajar',
      'readTime': '4 min read',
      'category': 'Fokus',
      'categoryColor': const Color(0xFFA16207),
      'categoryBgColor': const Color(0xFFFEFCE8),
      'isFeatured': false,
    },
    {
      'title': 'Mengatasi Burnout Akademik',
      'readTime': '6 min read',
      'category': 'Burnout',
      'categoryColor': const Color(0xFFDC2626),
      'categoryBgColor': const Color(0xFFFEF2F2),
      'isFeatured': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4EFEB),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF4EFEB),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF191C21)),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Tips Sehat',
          style: TextStyle(
            color: Color(0xFF2F4157),
            fontSize: 20, // Adjusted to fit nicely
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(top: 16, bottom: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCategoryChips(),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  ..._articles.where((a) => _selectedCategory == 'Semua' || a['category'] == _selectedCategory).map((a) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: _buildArticleCard(
                        title: a['title'],
                        readTime: a['readTime'],
                        category: a['category'],
                        categoryColor: a['categoryColor'],
                        categoryBgColor: a['categoryBgColor'],
                        isFeatured: a['isFeatured'],
                      ),
                    );
                  }),

                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildCategoryChips() {
    final categories = ['Semua', 'Stres', 'Fokus', 'Tidur', 'Burnout', 'Overthinking'];
    
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: categories.map((cat) {
          bool isSelected = cat == _selectedCategory;
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedCategory = cat;
              });
            },
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFF0F172A) : Colors.white,
                borderRadius: BorderRadius.circular(9999),
                border: isSelected ? null : Border.all(color: const Color(0xFFC4C6CD)),
              ),
              child: Text(
                cat,
                style: TextStyle(
                  color: isSelected ? Colors.white : const Color(0xFF43474C),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildArticleCard({
    required String title,
    required String readTime,
    required String category,
    required Color categoryColor,
    required Color categoryBgColor,
    required bool isFeatured,
  }) {
    return Builder(
      builder: (context) {
        return GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, '/care_healthy_tips_detail');
          },
          child: Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFFF8FAFC)),
              boxShadow: [
                BoxShadow(
                  color: const Color(0x0A005DA7),
                  blurRadius: 20,
                  offset: const Offset(0, 15),
                )
              ],
            ),
            child: isFeatured ? _buildFeaturedArticle(title, readTime, category, categoryColor, categoryBgColor) : _buildStandardArticle(title, readTime, category, categoryColor, categoryBgColor),
          ),
        );
      }
    );
  }

  Widget _buildFeaturedArticle(String title, String readTime, String category, Color categoryColor, Color categoryBgColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 192,
          width: double.infinity,
          color: const Color(0xFFE2E8F0),
          child: const Center(
            child: Icon(Icons.image, color: Colors.grey, size: 48),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: categoryBgColor,
                      borderRadius: BorderRadius.circular(9999),
                    ),
                    child: Text(
                      category,
                      style: TextStyle(
                        color: categoryColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    readTime,
                    style: const TextStyle(
                      color: Color(0xFF94A3B8),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.6,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xFF1B1C1A),
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStandardArticle(String title, String readTime, String category, Color categoryColor, Color categoryBgColor) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              color: const Color(0xFFE2E8F0),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(
              child: Icon(Icons.image, color: Colors.grey, size: 32),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: categoryBgColor,
                        borderRadius: BorderRadius.circular(9999),
                      ),
                      child: Text(
                        category,
                        style: TextStyle(
                          color: categoryColor,
                          fontSize: 10,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      readTime,
                      style: const TextStyle(
                        color: Color(0xFF94A3B8),
                        fontSize: 10,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF1B1C1A),
                    fontSize: 13,
                    fontWeight: FontWeight.w500, // Reduced from 600 slightly to match standard card
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: 3, // Care is index 3
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacementNamed(context, '/home');
          } else if (index == 1) {
            Navigator.pushReplacementNamed(context, '/flow');
          } else if (index == 2) {
            Navigator.pushReplacementNamed(context, '/journal');
          } else if (index == 3) {
            Navigator.pop(context); // Back to main care page
          }
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF031A28),
        unselectedItemColor: const Color(0xFF031A28).withOpacity(0.5),
        selectedFontSize: 10,
        unselectedFontSize: 10,
        elevation: 0,
        items: [
          BottomNavigationBarItem(
            icon: _buildNavIcon(Icons.home, 0, 3),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: _buildNavIcon(Icons.waves, 1, 3),
            label: 'Flow',
          ),
          BottomNavigationBarItem(
            icon: _buildNavIcon(Icons.book, 2, 3),
            label: 'Journal',
          ),
          BottomNavigationBarItem(
            icon: _buildNavIcon(Icons.favorite_border, 3, 3),
            label: 'Care',
          ),
          BottomNavigationBarItem(
            icon: _buildNavIcon(Icons.person_outline, 4, 3),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildNavIcon(IconData iconData, int index, int selectedIndex) {
    bool isSelected = selectedIndex == index;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFF4EFEB) : Colors.transparent,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Icon(iconData, size: 24),
    );
  }
}
