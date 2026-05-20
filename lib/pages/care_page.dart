import 'package:flutter/material.dart';
import '../state/app_state.dart';

class CarePage extends StatefulWidget {
  const CarePage({super.key});

  @override
  State<CarePage> createState() => _CarePageState();
}

class _CarePageState extends State<CarePage> {
  final int _selectedIndex = 3; // Care is index 3
  int? _selectedMood;
  final TextEditingController _reflectionController = TextEditingController();
  int _charCount = 0;

  @override
  void dispose() {
    _reflectionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4EFEB),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Studly Care',
                style: TextStyle(
                  color: Color(0xFF2F4157),
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Rawat Kesehatan mentalmu',
                style: TextStyle(
                  color: Color(0xFF2F4157),
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 24),

              // Mood Check-in Card
              _buildMoodCheckIn(),
              const SizedBox(height: 16),

              // Feedback Banner
              _buildFeedbackBanner(),
              const SizedBox(height: 24),

              // Reflection Input
              _buildReflectionInput(),
              const SizedBox(height: 24),

              // Emotion Summary
              _buildEmotionSummary(),
              const SizedBox(height: 24),

              // Health Tips
              _buildTipsSection(),
              const SizedBox(height: 24),

              // Features Cards
              _buildFeatureCards(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildMoodCheckIn() {
    final List<Map<String, dynamic>> moods = [
      {'label': 'Sangat Capek', 'icon': Icons.sentiment_very_dissatisfied, 'color': const Color(0xFFFEE2E2)},
      {'label': 'Sedih', 'icon': Icons.sentiment_dissatisfied, 'color': const Color(0xFFFFEDD5)},
      {'label': 'Biasa Saja', 'icon': Icons.sentiment_neutral, 'color': const Color(0xFFFEF9C3)},
      {'label': 'Senang', 'icon': Icons.sentiment_satisfied, 'color': const Color(0xFFDCFCE7)},
      {'label': 'Semangat', 'icon': Icons.sentiment_very_satisfied, 'color': const Color(0xFFDBEAFE)},
    ];

    // Sync with shared AppState
    _selectedMood ??= AppState.selectedMoodIndex;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF4A90E2).withOpacity(0.05),
            blurRadius: 30,
            offset: const Offset(0, 15),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Check-in Mood Hari Ini',
            style: TextStyle(
              color: Color(0xFF2F4155),
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(moods.length, (i) {
              final m = moods[i];
              final bool isActive = _selectedMood == i;
              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedMood = i;
                      AppState.selectedMoodIndex = i;
                    });
                  },
                  child: Column(
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: isActive ? 45 : 40,
                        height: isActive ? 45 : 40,
                        decoration: BoxDecoration(
                          color: m['color'],
                          shape: BoxShape.circle,
                          boxShadow: isActive
                              ? [
                                  BoxShadow(
                                    color: const Color(0x33005DA7),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  )
                                ]
                              : null,
                        ),
                        child: Icon(
                          m['icon'],
                          color: Colors.black54,
                          size: isActive ? 28 : 20,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        m['label'],
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: isActive ? const Color(0xFF182B3E) : const Color(0xFF43474C),
                          fontSize: 10,
                          fontWeight: isActive ? FontWeight.w700 : FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildFeedbackBanner() {
    final List<String> messages = [
      'Tubuhmu butuh istirahat. Izinkan dirimu untuk beristirahat sebentar. 🤍',
      'Perasaan sedih itu normal. Kamu tidak sendirian, kami ada di sini. 💙',
      'Hari biasa pun berharga. Syukuri hal kecil yang sudah kamu lalui. 🌿',
      'Senang mendengarmu bahagia! Teruskan energi positifmu hari ini. ✨',
      'Semangat yang luar biasa! Gunakan energimu dengan bijak. 🚀',
    ];
    final List<Color> bgColors = [
      const Color(0xFFFEE2E2),
      const Color(0xFFFFEDD5),
      const Color(0xFFFEF9C3),
      const Color(0xFFDCFCE7),
      const Color(0xFFDBEAFE),
    ];
    final List<Color> borderColors = [
      const Color(0xFFFCA5A5),
      const Color(0xFFFDBA74),
      const Color(0xFFFDE047),
      const Color(0xFF86EFAC),
      const Color(0xFF93C5FD),
    ];

    final Color bg = _selectedMood != null ? bgColors[_selectedMood!] : const Color(0xFFEFF6FF);
    final Color border = _selectedMood != null ? borderColors[_selectedMood!] : const Color(0xFFDBEAFE);
    final String message = _selectedMood != null
        ? messages[_selectedMood!]
        : 'Bagaimana perasaanmu hari ini? Pilih emojimu di atas 😊';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg,
        border: Border.all(color: border),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                color: Color(0xFF182B3E),
                fontSize: 12,
                fontWeight: FontWeight.w500,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReflectionInput() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF4A90E2).withOpacity(0.05),
            blurRadius: 30,
            offset: const Offset(0, 15),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Refleksi Hari Ini',
            style: TextStyle(
              color: Color(0xFF2F4155),
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            height: 100,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF5F3EF),
              border: Border.all(color: const Color(0xFFC4C6CD)),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Stack(
              children: [
                TextField(
                  controller: _reflectionController,
                  maxLines: null,
                  maxLength: 500,
                  onChanged: (val) {
                    setState(() {
                      _charCount = val.length;
                    });
                  },
                  decoration: const InputDecoration(
                    hintText: 'Tuliskan di sini...',
                    hintStyle: TextStyle(
                      color: Color(0xFFC4C6CD),
                      fontSize: 12,
                    ),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                    counterText: '',
                  ),
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Text(
                    '$_charCount/500',
                    style: const TextStyle(
                      color: Color(0xFF74777D),
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                if (_reflectionController.text.trim().isNotEmpty) {
                  // Save to AppState
                  final now = DateTime.now();
                  final months = [
                    'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
                    'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
                  ];
                  final formattedDate = '${now.day} ${months[now.month - 1]} ${now.year}';
                  
                  // Use selected mood if available, or default
                  Color iconBgForMood = const Color(0xFFBEE5FC);
                  IconData iconForMood = Icons.sentiment_neutral;
                  Color iconColorForMood = const Color(0xFF0369A1);
                  
                  if (_selectedMood != null) {
                    switch (_selectedMood) {
                      case 0:
                        iconForMood = Icons.sentiment_very_dissatisfied;
                        iconColorForMood = const Color(0xFF7F1D1D);
                        iconBgForMood = const Color(0xFFFEE2E2);
                        break;
                      case 1:
                        iconForMood = Icons.sentiment_dissatisfied;
                        iconColorForMood = const Color(0xFF991B1B);
                        iconBgForMood = const Color(0xFFFFDAD6);
                        break;
                      case 2:
                        iconForMood = Icons.sentiment_neutral;
                        iconColorForMood = const Color(0xFF0369A1);
                        iconBgForMood = const Color(0xFFBEE5FC);
                        break;
                      case 3:
                        iconForMood = Icons.sentiment_satisfied;
                        iconColorForMood = const Color(0xFF854D0E);
                        iconBgForMood = const Color(0xFFEAE8E4);
                        break;
                      case 4:
                        iconForMood = Icons.sentiment_very_satisfied;
                        iconColorForMood = const Color(0xFF16A34A);
                        iconBgForMood = const Color(0xFFDCFCE7);
                        break;
                    }
                  }
                  
                  AppState.sharedReflections.insert(0, {
                    'date': formattedDate,
                    'content': _reflectionController.text.trim(),
                    'iconBgColor': iconBgForMood,
                    'icon': iconForMood,
                    'iconColor': iconColorForMood,
                  });

                  setState(() {
                    _reflectionController.clear();
                    _charCount = 0;
                  });

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Refleksi berhasil disimpan!')),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2F4157),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Text(
                'Simpan',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmotionSummary() {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/care_mood_tracker');
      },
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF4A90E2).withOpacity(0.05),
              blurRadius: 30,
              offset: const Offset(0, 15),
            )
          ],
        ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Ringkasan Emosi Minggu Ini',
            style: TextStyle(
              color: Color(0xFF1B1C1A),
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '70%',
                    style: TextStyle(
                      color: Color(0xFF182B3E),
                      fontSize: 36,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Color(0xFF182B3E),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'Semangat',
                        style: TextStyle(
                          color: Color(0xFF43474C),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              // Dummy Bar Chart
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _buildBar(25, false),
                  const SizedBox(width: 6),
                  _buildBar(38, false),
                  const SizedBox(width: 6),
                  _buildBar(19, false),
                  const SizedBox(width: 6),
                  _buildBar(51, false),
                  const SizedBox(width: 6),
                  _buildBar(64, true),
                  const SizedBox(width: 6),
                  _buildBar(44, false),
                  const SizedBox(width: 6),
                  _buildBar(32, false),
                ],
              ),
            ],
          ),
        ],
      ),
      ),
    );
  }

  Widget _buildBar(double height, bool isActive) {
    return Container(
      width: 8,
      height: height,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF182B3E) : const Color(0xFFD1E4FE),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }

  Widget _buildTipsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Tips Sehat Hari Ini',
              style: TextStyle(
                color: Color(0xFF1B1C1A),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, '/care_healthy_tips');
              },
              child: const Text(
                'Lihat Semua',
                style: TextStyle(
                  color: Color(0xFF577C8E),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          child: Row(
            children: [
              _buildTipCard(
                'Teknik Grounding',
                'Fokus pada hal di sekitarmu',
                Icons.spa_outlined,
                const Color(0xFFCDE7F3),
                const Color(0xFF0284C7),
                onTap: () => Navigator.pushNamed(context, '/care_healthy_tips_detail'),
              ),
              const SizedBox(width: 16),
              _buildTipCard(
                'Minum Air',
                'Jaga tubuh tetap terhidrasi',
                Icons.water_drop_outlined,
                const Color(0xFFDBEAFE),
                const Color(0xFF2563EB),
                onTap: () => Navigator.pushNamed(context, '/care_healthy_tips_detail'),
              ),
              const SizedBox(width: 16),
              _buildTipCard(
                'Peregangan',
                'Ambil jeda untuk rileks',
                Icons.accessibility_new,
                const Color(0xFFDCFCE7),
                const Color(0xFF16A34A),
                onTap: () => Navigator.pushNamed(context, '/care_healthy_tips_detail'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTipCard(String title, String subtitle, IconData icon, Color iconBgColor, Color iconColor, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 200,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: const Color(0xFFF8FAFC)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: iconBgColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconColor),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                color: Color(0xFF1B1C1A),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(
                color: Color(0xFF43474C),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureCards() {
    return Column(
      children: [
        _buildFeatureItem(
          'Refleksi',
          'Record your feelings',
          Icons.edit_note,
          const Color(0xFFF0FDF4),
          const Color(0xFF16A34A),
          onTap: () {
            Navigator.pushNamed(context, '/care_reflection');
          },
        ),
        const SizedBox(height: 12),
        _buildFeatureItem(
          'Self Care',
          'Quick wellness breaks',
          Icons.self_improvement,
          const Color(0xFFFAF5FF),
          const Color(0xFF9333EA),
          onTap: () {
            Navigator.pushNamed(context, '/care_self_care');
          },
        ),
      ],
    );
  }

  Widget _buildFeatureItem(String title, String subtitle, IconData icon, Color iconBgColor, Color iconColor, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 15,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: iconColor, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF182B3E),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Color(0xFF74777D),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
            const Icon(Icons.chevron_right, color: Color(0xFFC4C6CD)),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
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
        currentIndex: _selectedIndex,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacementNamed(context, '/home');
          } else if (index == 1) {
            Navigator.pushReplacementNamed(context, '/flow');
          } else if (index == 2) {
            Navigator.pushReplacementNamed(context, '/journal');
          } else if (index == 3) {
            // Stay
          } else if (index == 4) {
            Navigator.pushReplacementNamed(context, '/profile');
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
            icon: _buildNavIcon(Icons.home, 0),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: _buildNavIcon(Icons.waves, 1),
            label: 'Flow',
          ),
          BottomNavigationBarItem(
            icon: _buildNavIcon(Icons.book, 2),
            label: 'Journal',
          ),
          BottomNavigationBarItem(
            icon: _buildNavIcon(Icons.favorite_border, 3),
            label: 'Care',
          ),
          BottomNavigationBarItem(
            icon: _buildNavIcon(Icons.person_outline, 4),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildNavIcon(IconData iconData, int index) {
    bool isSelected = _selectedIndex == index;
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
