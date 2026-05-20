import 'dart:async';
import 'package:flutter/material.dart';

class CareSelfCarePage extends StatefulWidget {
  const CareSelfCarePage({super.key});

  @override
  State<CareSelfCarePage> createState() => _CareSelfCarePageState();
}

class _CareSelfCarePageState extends State<CareSelfCarePage> {
  // Goal State
  final List<Map<String, dynamic>> _goals = [
    {'title': 'Minum 1 Gelas Air', 'isCompleted': true},
    {'title': 'Tarik napas dalam 5 kali', 'isCompleted': false},
    {'title': 'Peregangan leher 1 menit', 'isCompleted': false},
  ];

  // Pomodoro Timer State
  bool _isPlaying = false;
  int _secondsRemaining = 25 * 60;
  Timer? _timer;

  int get _completedGoals => _goals.where((g) => g['isCompleted']).length;

  String get _timerDisplay {
    final m = (_secondsRemaining ~/ 60).toString().padLeft(2, '0');
    final s = (_secondsRemaining % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  void _toggleTimer() {
    if (_isPlaying) {
      _timer?.cancel();
      setState(() => _isPlaying = false);
    } else {
      setState(() => _isPlaying = true);
      _timer = Timer.periodic(const Duration(seconds: 1), (t) {
        if (_secondsRemaining <= 0) {
          t.cancel();
          setState(() {
            _isPlaying = false;
            _secondsRemaining = 0;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Sesi Pomodoro selesai! Ambil istirahat 5 menit. ☕'),
              duration: Duration(seconds: 4),
            ),
          );
        } else {
          setState(() => _secondsRemaining--);
        }
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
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
          'Self Care',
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
            // AKTIVITAS CEPAT
            const Text(
              'AKTIVITAS CEPAT',
              style: TextStyle(
                color: Color(0xFF414751),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              clipBehavior: Clip.none,
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Mulai latihan pernapasan — tarik napas 4 detik, tahan 4 detik, hembuskan 4 detik.')),
                      );
                    },
                    child: _buildQuickActivityCard(
                      title: 'Breathing',
                      icon: Icons.air,
                      bgColor: const Color(0x4CD3E2ED),
                      iconBgColor: const Color(0xFFD3E2ED),
                      iconColor: const Color(0xFF2F4157),
                    ),
                  ),
                  const SizedBox(width: 16),
                  GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Lakukan peregangan ringan selama 1-2 menit untuk relaksasi otot.')),
                      );
                    },
                    child: _buildQuickActivityCard(
                      title: 'Stretching',
                      icon: Icons.accessibility_new,
                      bgColor: const Color(0x4C6B786E),
                      iconBgColor: const Color(0xFF6B786E),
                      iconColor: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 16),
                  GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Jalan kaki singkat 5 menit dapat menyegarkan pikiran dan tubuhmu.')),
                      );
                    },
                    child: _buildQuickActivityCard(
                      title: 'Short Walk',
                      icon: Icons.directions_walk,
                      bgColor: const Color(0x4CD4E3FF),
                      iconBgColor: const Color(0xFFD4E3FF),
                      iconColor: const Color(0xFF2F4157),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // WAKTU FOKUS
            const Text(
              'WAKTU FOKUS',
              style: TextStyle(
                color: Color(0xFF414751),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 24),
            Center(
              child: Column(
                children: [
                  // Timer Circle
                  Container(
                    width: 256,
                    height: 256,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFFECEDF5), width: 8),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x0C005DA7),
                          blurRadius: 20,
                          offset: Offset(0, 15),
                        )
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'POMODORO',
                          style: TextStyle(
                            color: Color(0xFF2F4157),
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1.6,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _timerDisplay,
                          style: const TextStyle(
                            color: Color(0xFF191C21),
                            fontSize: 52,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -1,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  
                  // Timer Controls
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            )
                          ]
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.settings, color: Color(0xFF2F4157)),
                          onPressed: () {},
                        ),
                      ),
                      const SizedBox(width: 24),
                      GestureDetector(
                        onTap: _toggleTimer,
                        child: Container(
                          width: 72,
                          height: 72,
                          decoration: const BoxDecoration(
                            color: Color(0xFF2F4157),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Color(0x19000000),
                                blurRadius: 15,
                                offset: Offset(0, 10),
                              )
                            ],
                          ),
                          child: Icon(
                            _isPlaying ? Icons.pause : Icons.play_arrow,
                            color: Colors.white,
                            size: 36,
                          ),
                        ),
                      ),
                      const SizedBox(width: 24),
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            )
                          ]
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.refresh, color: Color(0xFF2F4157)),
                          onPressed: () {
                            _timer?.cancel();
                            setState(() {
                              _secondsRemaining = 25 * 60;
                              _isPlaying = false;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),

            // TODAY'S GOALS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Today\'s Goals',
                  style: TextStyle(
                    color: Color(0xFF191C21),
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '$_completedGoals / ${_goals.length}',
                  style: const TextStyle(
                    color: Color(0xFF526069),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Goals List
            ..._goals.asMap().entries.map((entry) {
              int index = entry.key;
              Map<String, dynamic> goal = entry.value;
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _buildGoalCard(
                  title: goal['title'],
                  isCompleted: goal['isCompleted'],
                  onTap: () {
                    setState(() {
                      _goals[index]['isCompleted'] = !_goals[index]['isCompleted'];
                    });
                  },
                ),
              );
            }).toList(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildQuickActivityCard({
    required String title,
    required IconData icon,
    required Color bgColor,
    required Color iconBgColor,
    required Color iconColor,
  }) {
    return Container(
      width: 130,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0x33C1C7D3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconBgColor,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF191C21),
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGoalCard({
    required String title,
    required bool isCompleted,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0x33C1C7D3)),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0C005DA7),
              blurRadius: 10,
              offset: Offset(0, 5),
            )
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: isCompleted ? const Color(0xFF2F4157) : Colors.transparent,
                shape: BoxShape.circle,
                border: isCompleted ? null : Border.all(color: const Color(0xFFC1C7D3), width: 2),
              ),
              child: isCompleted
                  ? const Icon(Icons.check, color: Colors.white, size: 16)
                  : null,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: isCompleted ? const Color(0xFF414751) : const Color(0xFF191C21),
                  fontSize: 16,
                  fontWeight: isCompleted ? FontWeight.w400 : FontWeight.w500,
                  decoration: isCompleted ? TextDecoration.lineThrough : null,
                ),
              ),
            ),
          ],
        ),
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
