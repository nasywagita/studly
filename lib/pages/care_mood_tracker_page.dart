import 'package:flutter/material.dart';
import '../state/app_state.dart';

class CareMoodTrackerPage extends StatefulWidget {
  const CareMoodTrackerPage({super.key});

  @override
  State<CareMoodTrackerPage> createState() => _CareMoodTrackerPageState();
}

class _CareMoodTrackerPageState extends State<CareMoodTrackerPage> {
  DateTime _currentMonth = DateTime.now();
  final DateTime _today = DateTime.now();

  void _changeMonth(int offset) {
    setState(() {
      _currentMonth = DateTime(_currentMonth.year, _currentMonth.month + offset, 1);
    });
  }

  String _formatMonth(DateTime date) {
    final months = [
      'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
      'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
    ];
    return '${months[date.month - 1]} ${date.year}';
  }

  List<DateTime> _generateCalendarDays() {
    final int daysInMonth = DateTime(_currentMonth.year, _currentMonth.month + 1, 0).day;
    final DateTime firstDayOfMonth = DateTime(_currentMonth.year, _currentMonth.month, 1);
    
    // Dart weekday: Monday = 1, Sunday = 7
    // Header is 'S', 'S', 'R', 'K', 'J', 'S', 'M' (Senin - Minggu)
    int daysFromPrevMonth = firstDayOfMonth.weekday - 1;
    
    List<DateTime> days = [];
    
    // Previous month padding
    for (int i = daysFromPrevMonth; i > 0; i--) {
      days.add(firstDayOfMonth.subtract(Duration(days: i)));
    }
    
    // Current month
    for (int i = 0; i < daysInMonth; i++) {
      days.add(firstDayOfMonth.add(Duration(days: i)));
    }
    
    // Next month padding to fill grid
    int remainingDays = (days.length > 35 ? 42 : 35) - days.length;
    final DateTime lastDayOfMonth = DateTime(_currentMonth.year, _currentMonth.month, daysInMonth);
    for (int i = 1; i <= remainingDays; i++) {
      days.add(lastDayOfMonth.add(Duration(days: i)));
    }
    
    return days;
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
          'Mood Tracker',
          style: TextStyle(
            color: Color(0xFF191C21),
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCalendarSection(),
            const SizedBox(height: 32),
            _buildStatisticsSection(),
            const SizedBox(height: 32),
            _buildInsightsSection(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildCalendarSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _formatMonth(_currentMonth),
              style: const TextStyle(
                color: Color(0xFF191C21),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            Row(
              children: [
                IconButton(
                  onPressed: () => _changeMonth(-1),
                  icon: const Icon(Icons.chevron_left, color: Color(0xFF191C21)),
                ),
                IconButton(
                  onPressed: () => _changeMonth(1),
                  icon: const Icon(Icons.chevron_right, color: Color(0xFF191C21)),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 16),
        // Days of week header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: ['S', 'S', 'R', 'K', 'J', 'S', 'M'].map((day) {
            return SizedBox(
              width: 32,
              child: Text(
                day,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFF717783),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 12),
        // Grid of dates
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 0.75,
          ),
          itemCount: _generateCalendarDays().length,
          itemBuilder: (context, index) {
            final days = _generateCalendarDays();
            final date = days[index];
            
            bool isPrevMonth = date.month < _currentMonth.month || (date.month == 12 && _currentMonth.month == 1);
            bool isNextMonth = date.month > _currentMonth.month || (date.month == 1 && _currentMonth.month == 12);
            bool isOtherMonth = isPrevMonth || isNextMonth;
            
            bool isActive = date.year == _today.year && date.month == _today.month && date.day == _today.day;
            String dateStr = date.day.toString();
            String dateKey = '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
            
            // Read emoji from AppState or default
            int? storedMood = AppState.moodHistory[dateKey];
            String emoji = '';
            final emojis = ['😩', '🙁', '😐', '😁', '😀'];
            
            if (storedMood != null && storedMood >= 0 && storedMood < emojis.length) {
               emoji = emojis[storedMood];
            } else if (isActive && AppState.selectedMoodIndex != null) {
               if (AppState.selectedMoodIndex! < emojis.length) emoji = emojis[AppState.selectedMoodIndex!];
            }

            return GestureDetector(
              onTap: () {
                if (!isOtherMonth || isActive) {
                  _showMoodSelector(dateKey, isActive);
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  color: isOtherMonth ? const Color(0xFFECE7E6) : Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: isActive
                      ? Border.all(color: const Color(0xFF005DA7), width: 2)
                      : Border.all(color: const Color(0x33C1C7D3)),
                  boxShadow: isActive
                      ? [
                          const BoxShadow(
                            color: Color(0x33005DA7),
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          )
                        ]
                      : [],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      dateStr,
                      style: TextStyle(
                        color: isActive ? const Color(0xFF005DA7) : (isOtherMonth ? const Color(0xFF99A0AE) : const Color(0xFF717783)),
                        fontSize: 12,
                        fontWeight: isActive ? FontWeight.w700 : FontWeight.w400,
                      ),
                    ),
                    if (emoji.isNotEmpty) const SizedBox(height: 4),
                    if (emoji.isNotEmpty)
                      Text(
                        emoji,
                        style: const TextStyle(fontSize: 16),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  void _showMoodSelector(String dateKey, bool isToday) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFFF4EFEB),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        final List<Map<String, dynamic>> moods = [
          {'emoji': '😩', 'label': 'Sangat\nCapek'},
          {'emoji': '🙁', 'label': 'Sedih'},
          {'emoji': '😐', 'label': 'Biasa'},
          {'emoji': '😁', 'label': 'Senang'},
          {'emoji': '😀', 'label': 'Semangat'},
        ];
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Pilih Mood',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF191C21)),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(moods.length, (i) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        AppState.moodHistory[dateKey] = i;
                        if (isToday) {
                           AppState.selectedMoodIndex = i; // update today's general mood
                        }
                      });
                      Navigator.pop(ctx);
                    },
                    child: Column(
                      children: [
                        Text(moods[i]['emoji'], style: const TextStyle(fontSize: 32)),
                        const SizedBox(height: 8),
                        Text(moods[i]['label'], textAlign: TextAlign.center, style: const TextStyle(fontSize: 10)),
                      ],
                    ),
                  );
                }),
              ),
              const SizedBox(height: 24),
            ],
          ),
        );
      },
    );
  }


  Widget _buildStatisticsSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0x4CC1C7D3)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Statistik Bulan Ini',
            style: TextStyle(
              color: Color(0xFF2F4157),
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 20),
          _buildStatRow(
            icon: Icons.calendar_today,
            iconBgColor: const Color(0xFFD3E2ED),
            iconColor: const Color(0xFF2F4157),
            title: 'TOTAL CHECK-IN',
            value: '19 Hari',
          ),
          const SizedBox(height: 16),
          _buildStatRow(
            icon: Icons.sentiment_satisfied_alt,
            iconBgColor: const Color(0xFFE2F0E5),
            iconColor: const Color(0xFF4A7D54),
            title: 'MOOD TERBANYAK',
            value: 'Baik 😁',
          ),
          const SizedBox(height: 16),
          _buildStatRow(
            icon: Icons.analytics_outlined,
            iconBgColor: const Color(0xFFD4E3FF),
            iconColor: const Color(0xFF1E40AF),
            title: 'RATA-RATA MOOD',
            value: '3.6 / 5, Baik',
          ),
        ],
      ),
    );
  }

  Widget _buildStatRow({
    required IconData icon,
    required Color iconBgColor,
    required Color iconColor,
    required String title,
    required String value,
  }) {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: iconBgColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: iconColor),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Color(0xFF717783),
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                color: Color(0xFF191C21),
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildInsightsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Insight Emosimu',
          style: TextStyle(
            color: Color(0xFF191C21),
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        _buildInsightCard(
          icon: Icons.trending_up,
          iconBgColor: const Color(0xFF6B786E),
          bgColor: const Color(0xFFE8F1E9),
          borderColor: const Color(0xFFBDCABE),
          title: 'Kesehatan Mental Meningkat',
          description: 'Kamu lebih sering merasa \'Baik\' di pagi hari dibanding minggu lalu.',
        ),
        const SizedBox(height: 16),
        _buildInsightCard(
          icon: Icons.balance,
          iconBgColor: const Color(0xFF526069),
          bgColor: const Color(0xFFEBF3F9),
          borderColor: const Color(0xFFBAC9D3),
          title: 'Pola Mood Stabil',
          description: 'Stabilitas emosimu meningkat 15% setelah rutin meditasi malam.',
        ),
      ],
    );
  }

  Widget _buildInsightCard({
    required IconData icon,
    required Color iconBgColor,
    required Color bgColor,
    required Color borderColor,
    required String title,
    required String description,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.star, color: Colors.white, size: 20),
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
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    color: Color(0xFF414751),
                    fontSize: 13,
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
