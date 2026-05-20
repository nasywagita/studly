import 'package:flutter/material.dart';
import '../state/app_state.dart';
import 'care_new_reflection_page.dart';

class CareReflectionPage extends StatefulWidget {
  const CareReflectionPage({super.key});

  @override
  State<CareReflectionPage> createState() => _CareReflectionPageState();
}

class _CareReflectionPageState extends State<CareReflectionPage> {
  // Use shared reflections instead of local static list
  List<Map<String, dynamic>> get _reflections => AppState.sharedReflections;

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
          'Refleksi',
          style: TextStyle(
            color: Color(0xFF2F4157),
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.only(top: 24, left: 20, right: 20, bottom: 100),
            children: [
              ..._reflections.map((r) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: _buildReflectionCard(
                  date: r['date'] as String,
                  content: r['content'] as String,
                  iconBgColor: r['iconBgColor'] as Color,
                  icon: r['icon'] as IconData,
                  iconColor: r['iconColor'] as Color,
                ),
              )),
            ],
          ),
          Positioned(
            bottom: 24,
            left: 20,
            right: 20,
            child: SizedBox(
              height: 50,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CareNewReflectionPage()),
                  );
                  if (result != null && result is Map) {
                    setState(() {
                      _reflections.insert(0, Map<String, dynamic>.from(result));
                    });
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2F4157),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 6,
                ),
                child: const Text(
                  'Tulis Refleksi Baru',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildReflectionCard({
    required String date,
    required String content,
    required Color iconBgColor,
    required IconData icon,
    required Color iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A182B3E),
            blurRadius: 20,
            offset: Offset(0, 4),
          )
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: iconBgColor,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  date,
                  style: const TextStyle(
                    color: Color(0xFF43474C),
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  content,
                  style: const TextStyle(
                    color: Color(0xFF182B3E),
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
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
            Navigator.popUntil(context, ModalRoute.withName('/care')); // Back to main care page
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
