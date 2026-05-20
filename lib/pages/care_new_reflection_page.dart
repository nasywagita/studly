import 'package:flutter/material.dart';

class CareNewReflectionPage extends StatefulWidget {
  const CareNewReflectionPage({super.key});

  @override
  State<CareNewReflectionPage> createState() => _CareNewReflectionPageState();
}

class _CareNewReflectionPageState extends State<CareNewReflectionPage> {
  String? _selectedMood;
  final TextEditingController _reflectionController = TextEditingController();

  final List<Map<String, dynamic>> _moods = [
    {'emoji': '😀', 'label': 'Sangat\nBaik'},
    {'emoji': '😁', 'label': 'Baik'},
    {'emoji': '😐', 'label': 'Biasa'},
    {'emoji': '🙁', 'label': 'Sedih'},
    {'emoji': '😩', 'label': 'Buruk'},
  ];

  String _getFormattedDate() {
    final now = DateTime.now();
    final months = [
      'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
      'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
    ];
    return '${now.day} ${months[now.month - 1]} ${now.year}';
  }

  Map<String, dynamic> _getMoodIconData(String? emoji) {
    switch (emoji) {
      case '😀':
        return {
          'icon': Icons.sentiment_very_satisfied,
          'iconColor': const Color(0xFF16A34A),
          'iconBgColor': const Color(0xFFDCFCE7),
        };
      case '😁':
        return {
          'icon': Icons.sentiment_satisfied,
          'iconColor': const Color(0xFF854D0E),
          'iconBgColor': const Color(0xFFEAE8E4),
        };
      case '😐':
        return {
          'icon': Icons.sentiment_neutral,
          'iconColor': const Color(0xFF0369A1),
          'iconBgColor': const Color(0xFFBEE5FC),
        };
      case '🙁':
        return {
          'icon': Icons.sentiment_dissatisfied,
          'iconColor': const Color(0xFF991B1B),
          'iconBgColor': const Color(0xFFFFDAD6),
        };
      case '😩':
        return {
          'icon': Icons.sentiment_very_dissatisfied,
          'iconColor': const Color(0xFF7F1D1D),
          'iconBgColor': const Color(0xFFFEE2E2),
        };
      default:
        return {
          'icon': Icons.sentiment_neutral,
          'iconColor': const Color(0xFF0369A1),
          'iconBgColor': const Color(0xFFBEE5FC),
        };
    }
  }

  @override
  void dispose() {
    _reflectionController.dispose();
    super.dispose();
  }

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
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(left: 20, right: 20, top: 16, bottom: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Date and Title
            Text(
              _getFormattedDate(),
              style: const TextStyle(
                color: Color(0xFF43474C),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Bagaimana perasaanmu hari\nini?',
              style: TextStyle(
                color: Color(0xFF1B1C1A),
                fontSize: 24,
                fontWeight: FontWeight.w700,
                height: 1.25,
                letterSpacing: -0.24,
              ),
            ),
            const SizedBox(height: 24),
            
            // Mood Selector
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: _moods.map((mood) {
                bool isSelected = _selectedMood == mood['emoji'];
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedMood = mood['emoji'] as String;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                    decoration: BoxDecoration(
                      color: isSelected ? const Color(0xFFC7D9E5) : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: isSelected 
                          ? Border.all(color: const Color(0xFF2F4155), width: 2)
                          : Border.all(color: Colors.transparent, width: 2),
                      boxShadow: isSelected 
                          ? [
                              BoxShadow(
                                color: const Color(0x0C005DA7),
                                blurRadius: 30,
                                offset: const Offset(0, 15),
                              )
                            ] 
                          : [],
                    ),
                    child: Column(
                      children: [
                        Text(
                          mood['emoji'] as String,
                          style: const TextStyle(fontSize: 24),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          mood['label'] as String,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: isSelected ? const Color(0xFF2F4155) : const Color(0xFF43474C),
                            fontSize: 10,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),

            // Reflection Text Field
            const Text(
              'Jurnal Harian',
              style: TextStyle(
                color: Color(0xFF43474C),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: const Color(0xFFF1F5F9)),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x0C005DA7),
                    blurRadius: 30,
                    offset: Offset(0, 15),
                  )
                ],
              ),
              child: TextField(
                controller: _reflectionController,
                maxLines: 8,
                decoration: const InputDecoration(
                  hintText: 'Tuliskan refleksi dirimu hari ini...',
                  hintStyle: TextStyle(color: Color(0xFFC4C6CD)),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.all(16),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Tip Hari Ini
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFCDE7F3),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.lightbulb_outline, color: Color(0xFF2F4157)),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Tip Hari Ini',
                          style: TextStyle(
                            color: Color(0xFF324A54),
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Menuliskan 3 hal yang kamu syukuri dapat meningkatkan kebahagiaan jangka panjang.',
                          style: TextStyle(
                            color: Color(0xFF2B434D),
                            fontSize: 11,
                            fontWeight: FontWeight.w400,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Save Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  if (_selectedMood == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Pilih perasaanmu terlebih dahulu')),
                    );
                    return;
                  }
                  final iconData = _getMoodIconData(_selectedMood);
                  final formattedDate = _getFormattedDate();
                  Navigator.pop(context, {
                    'date': formattedDate,
                    'content': _reflectionController.text.trim(),
                    'iconBgColor': iconData['iconBgColor'],
                    'icon': iconData['icon'],
                    'iconColor': iconData['iconColor'],
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2F4157),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 6,
                ),
                child: const Text(
                  'Simpan Refleksi',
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
