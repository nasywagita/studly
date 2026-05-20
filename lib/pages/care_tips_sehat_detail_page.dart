import 'package:flutter/material.dart';

class CareTipsSehatDetailPage extends StatelessWidget {
  const CareTipsSehatDetailPage({super.key});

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
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(left: 24, right: 24, bottom: 40, top: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Header
            Container(
              width: double.infinity,
              height: 224,
              decoration: BoxDecoration(
                color: const Color(0xFFE2E8F0),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Icon(Icons.image, color: Colors.grey, size: 48),
              ),
            ),
            const SizedBox(height: 16),
            // Badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFD3E2ED),
                borderRadius: BorderRadius.circular(9999),
              ),
              child: const Text(
                'Stres',
                style: TextStyle(
                  color: Color(0xFF56656E),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Title
            const Text(
              'Cara Mengatasi Overthinking Saat Deadline',
              style: TextStyle(
                color: Color(0xFF191C21),
                fontSize: 20,
                fontWeight: FontWeight.w700,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 8),
            // Subtitle
            const Text(
              'Overthinking itu wajar. Sadari bahwa kamu sedang memikirkannya berlebihan adalah langkah pertama.',
              style: TextStyle(
                color: Color(0xFF414751),
                fontSize: 15,
                fontWeight: FontWeight.w400,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 32),
            // Steps
            _buildStep(
              '1',
              'Sadari dan Akui Perasaanmu',
              'Take a moment to breathe and recognize the anxiety. Identifying the emotion helps reduce its power over you.',
            ),
            const SizedBox(height: 24),
            _buildStep(
              '2',
              'Batasi Waktu Berpikir',
              'Set a 10-minute timer for \'worry time\'. When the timer ends, consciously shift your focus back to the task at hand.',
            ),
            const SizedBox(height: 24),
            _buildStep(
              '3',
              'Fokus pada Langkah Terkecil',
              'What is one small thing you can do right now? Breaking a large goal into tiny chunks stops the spiral of feeling overwhelmed.',
            ),
            const SizedBox(height: 24),
            _buildStep(
              '4',
              'Gunakan Teknik Grounding',
              'Focus on 5 things you can see, 4 you can touch, 3 you can hear, 2 you can smell, and 1 you can taste to bring yourself back to the present.',
            ),
            const SizedBox(height: 48),
            // Save Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Tips berhasil disimpan!')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2F4157),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 6,
                ),
                child: const Text(
                  'Simpan Tips',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildStep(String number, String title, String description) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: const BoxDecoration(
            color: Color(0xFFC7D9E5),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              number,
              style: const TextStyle(
                color: Color(0xFF001C39),
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xFF191C21),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: const TextStyle(
                  color: Color(0xFF414751),
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ],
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
