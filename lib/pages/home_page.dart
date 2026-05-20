import 'package:flutter/material.dart';
import '../state/app_state.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  int? _selectedMood;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4EFEB),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF4EFEB),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.notifications_none,
              color: Color(0xFF2F4157),
            ),
            onPressed: () {
              Navigator.pushNamed(context, '/ping');
            },
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Text(
                'Halo, ${AppState.userName.split(' ').first} 👋',
                style: const TextStyle(
                  color: Color(0xFF577C8E),
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Yuk, Selesaikan sedikit demi sedikit hari ini.',
                style: TextStyle(
                  color: Color(0xFF2F4157),
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),

              const SizedBox(height: 24),

              // Fokus Hari Ini Card
              _buildFokusHariIni(),

              const SizedBox(height: 24),

              // Jadwal Minggu Ini
              _buildHeaderSection(
                'Jadwal Minggu Ini',
                'Lihat Semua',
                onTap: () async {
                  final DateTime? picked = await showDatePicker(
                    context: context,
                    initialDate: _selectedDate,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2030),
                    builder: (context, child) {
                      return Theme(
                        data: Theme.of(context).copyWith(
                          colorScheme: const ColorScheme.light(
                            primary: Color(
                              0xFF2F4157,
                            ), // header background color
                            onPrimary: Colors.white, // header text color
                            onSurface: Color(0xFF2F4157), // body text color
                          ),
                        ),
                        child: child!,
                      );
                    },
                  );
                  if (picked != null && picked != _selectedDate) {
                    setState(() {
                      _selectedDate = picked;
                    });
                  }
                },
              ),
              const SizedBox(height: 16),
              _buildJadwalMingguan(),

              const SizedBox(height: 24),

              // Daftar Tugas
              _buildHeaderSection('Daftar Tugas', 'Lihat Semua', onTap: () {
                Navigator.pushReplacementNamed(context, '/flow');
              }),
              const SizedBox(height: 16),
              _buildDaftarTugasCard(),

              const SizedBox(height: 24),

              // Mood Tracker
              const Text(
                'Bagaimana perasaanmu hari ini?',
                style: TextStyle(
                  color: Color(0xFF577C8E),
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              _buildMoodTracker(),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildFokusHariIni() {
    // Dummy data based on the selected weekday (1=Mon, 7=Sun)
    String title = '';
    String time = '';
    List<Widget> chips = [];

    switch (_selectedDate.weekday) {
      case 1: // Monday
        title = 'APB Prototype';
        time = 'Besok - 08.00';
        chips = [
          _buildChip('Dalam Proses', const Color(0xFF88AEC7), Colors.white),
          const SizedBox(width: 8),
          _buildChip('Proyek', const Color(0xFFDB7979), Colors.white),
        ];
        break;
      case 2: // Tuesday
        title = 'Audio Video';
        time = 'Hari ini - 10.00';
        chips = [
          _buildChip('Belum Dikerjakan', const Color(0xFFACABAE), Colors.white),
          const SizedBox(width: 8),
          _buildChip('Tugas', const Color(0xFFDB7979), Colors.white),
        ];
        break;
      case 3: // Wednesday
        title = 'Produksi Audio Video';
        time = 'Besok - 13.00';
        chips = [
          _buildChip('Selesai', const Color(0xFF567CBD), Colors.white),
          const SizedBox(width: 8),
          _buildChip('Kuis', const Color(0xFFDB7979), Colors.white),
        ];
        break;
      case 4: // Thursday
        title = 'Pemrograman Web';
        time = 'Besok - 09.00';
        chips = [
          _buildChip('Dalam Proses', const Color(0xFF88AEC7), Colors.white),
          const SizedBox(width: 8),
          _buildChip('Tugas', const Color(0xFFDB7979), Colors.white),
        ];
        break;
      case 5: // Friday
        title = 'Statistika';
        time = 'Besok - 15.00';
        chips = [
          _buildChip('Dalam Proses', const Color(0xFF88AEC7), Colors.white),
        ];
        break;
      default: // Weekend
        title = 'Waktu Istirahat!';
        time = 'Santai Sejenak';
        chips = [
          _buildChip('Self Care', const Color(0xFF88AEC7), Colors.white),
        ];
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF2F4157),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Fokus Hari Ini',
            style: TextStyle(
              color: Color(0xFFF4EFEB),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFFF4EFEB),
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            time,
            style: const TextStyle(
              color: Color(0xFFC7D9E5),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          Row(children: chips),
        ],
      ),
    );
  }

  Widget _buildHeaderSection(
    String title,
    String actionText, {
    VoidCallback? onTap,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFF577C8E),
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        GestureDetector(
          onTap: onTap,
          child: Text(
            actionText,
            style: const TextStyle(
              color: Color(0xFF577C8E),
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }

  DateTime _selectedDate = DateTime.now();

  Widget _buildJadwalMingguan() {
    // Generate dates for the current week starting from Sunday
    DateTime now = DateTime.now();
    int weekday = now.weekday; // 1 = Monday, 7 = Sunday
    int daysToSubtract = weekday == 7 ? 0 : weekday;
    DateTime startOfWeek = now.subtract(Duration(days: daysToSubtract));

    List<String> dayNames = ['M', 'S', 'S', 'R', 'K', 'J', 'S'];

    List<Widget> dayWidgets = [];
    for (int i = 0; i < 7; i++) {
      DateTime date = startOfWeek.add(Duration(days: i));
      bool isActive =
          date.year == _selectedDate.year &&
          date.month == _selectedDate.month &&
          date.day == _selectedDate.day;

      dayWidgets.add(
        GestureDetector(
          onTap: () {
            setState(() {
              _selectedDate = date;
            });
          },
          child: Column(
            children: [
              Text(
                dayNames[i],
                style: TextStyle(
                  color: isActive
                      ? const Color(0xFF394B60)
                      : const Color(0xFF577C8E),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isActive
                      ? const Color(0xFF394B60)
                      : Colors.transparent,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '${date.day}',
                  style: TextStyle(
                    color: isActive
                        ? const Color(0xFFF4EFEB)
                        : const Color(0xFFACABAE),
                    fontSize: 12,
                    fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: dayWidgets,
    );
  }

  Widget _buildDaftarTugasCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(19),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildTaskItem(
            'APB Prototype',
            'Senin, 4 Mei 2026',
            'Dalam Proses',
            'Tinggi',
            true,
            true,
          ),
          const Divider(height: 1, color: Color(0xFFF4EFEB)),
          _buildTaskItem(
            'Audio Video',
            'Senin, 4 Mei 2026',
            'Belum Dikerjakan',
            'Sedang',
            false,
            false,
          ),
          const Divider(height: 1, color: Color(0xFFF4EFEB)),
          _buildTaskItem(
            'Game',
            'Selasa, 5 Mei 2026',
            'Dalam Proses',
            'Tinggi',
            true,
            true,
          ),
          const Divider(height: 1, color: Color(0xFFF4EFEB)),
          _buildTaskItem(
            'Statistika',
            'Rabu, 6 Mei 2026',
            'Dalam Proses',
            'Tinggi',
            true,
            true,
          ),
        ],
      ),
    );
  }

  Widget _buildTaskItem(
    String title,
    String date,
    String status,
    String priority,
    bool isStatusActive,
    bool isPriorityHigh,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF2F4157),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  date,
                  style: const TextStyle(
                    color: Color(0xFF2F4157),
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  _buildChip(
                    status,
                    isStatusActive
                        ? const Color(0xFF88AEC7)
                        : const Color(0xFFFDDEE0),
                    isStatusActive
                        ? const Color(0xFFF4EFEB)
                        : const Color(0xFFBE1622),
                  ),
                  const SizedBox(width: 8),
                  _buildChip(
                    priority,
                    isPriorityHigh
                        ? const Color(0xFFF9C2C2)
                        : const Color(0xFFFDF2E1),
                    isPriorityHigh
                        ? const Color(0xFFBE1622)
                        : const Color(0xFFE4A774),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChip(String label, Color bgColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(7),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontSize: 10,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildMoodTracker() {
    final List<Map<String, dynamic>> moods = [
      {'label': 'Sangat Capek', 'icon': Icons.sentiment_very_dissatisfied, 'color': const Color(0xFFFEE2E2)},
      {'label': 'Sedih', 'icon': Icons.sentiment_dissatisfied, 'color': const Color(0xFFFFEDD5)},
      {'label': 'Biasa Saja', 'icon': Icons.sentiment_neutral, 'color': const Color(0xFFFEF9C3)},
      {'label': 'Senang', 'icon': Icons.sentiment_satisfied, 'color': const Color(0xFFDCFCE7)},
      {'label': 'Semangat', 'icon': Icons.sentiment_very_satisfied, 'color': const Color(0xFFDBEAFE)},
    ];

    // Sync with AppState on first build
    _selectedMood ??= AppState.selectedMoodIndex;

    return Row(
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
                  width: isActive ? 50 : 40,
                  height: isActive ? 50 : 40,
                  decoration: BoxDecoration(
                    color: m['color'],
                    shape: BoxShape.circle,
                    boxShadow: isActive
                        ? [
                            BoxShadow(
                              color: const Color(0x33005DA7),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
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
          if (index == 1) {
            Navigator.pushReplacementNamed(context, '/flow');
          } else if (index == 2) {
            Navigator.pushReplacementNamed(context, '/journal');
          } else if (index == 3) {
            Navigator.pushReplacementNamed(context, '/care');
          } else if (index == 4) {
            Navigator.pushReplacementNamed(context, '/profile');
          } else {
            setState(() {
              _selectedIndex = index;
            });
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
