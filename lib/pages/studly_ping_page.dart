import 'package:flutter/material.dart';

class StudlyPingPage extends StatefulWidget {
  const StudlyPingPage({super.key});

  @override
  State<StudlyPingPage> createState() => _StudlyPingPageState();
}

class _StudlyPingPageState extends State<StudlyPingPage> {
  String _selectedTab = 'Semua';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4EFEB),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF2F4157)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              const Text(
                'Studly Ping',
                style: TextStyle(
                  color: Color(0xFF2F4157),
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 24),
              
              // Tabs
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildTab('Semua'),
                  _buildTab('Hari Ini'),
                  _buildTab('Minggu Ini'),
                ],
              ),
              const SizedBox(height: 32),
              
              // Mendatang Section
              const Text(
                'Mendatang',
                style: TextStyle(
                  color: Color(0xFF577C8E),
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              _buildTaskCard(
                title: 'APB Prototype',
                date: 'Besok, 4 Mei 2026',
                badgeText: '1 Hari',
                badgeColor: const Color(0xFFFDDEE0),
                badgeTextColor: const Color(0xFFBE1622),
                onTap: () {
                  Navigator.pushNamed(context, '/ping_detail');
                },
              ),
              const SizedBox(height: 12),
              _buildTaskCard(
                title: 'Audio Video',
                date: 'Senin, 4 Mei 2026',
                badgeText: '5 Hari',
                badgeColor: const Color(0xFFDDECF6),
                badgeTextColor: const Color(0xFF5E9FF3),
                onTap: () => Navigator.pushNamed(context, '/ping_detail'),
              ),
              const SizedBox(height: 12),
              _buildTaskCard(
                title: 'Game',
                date: 'Selasa, 5 Mei 2026',
                badgeText: '6 Hari',
                badgeColor: const Color(0xFFDEEDF7),
                badgeTextColor: const Color(0xFF5F9FF3),
                onTap: () => Navigator.pushNamed(context, '/ping_detail'),
              ),
              const SizedBox(height: 12),
              _buildTaskCard(
                title: 'Statistika',
                date: 'Rabu, 6 Mei 2026',
                badgeText: '7 Hari',
                badgeColor: const Color(0xFFDEEDF7),
                badgeTextColor: const Color(0xFF5F9FF3),
                onTap: () => Navigator.pushNamed(context, '/ping_detail'),
              ),
              
              const SizedBox(height: 32),
              
              // Sebelumnya Section
              const Text(
                'Sebelumnya',
                style: TextStyle(
                  color: Color(0xFF577C8E),
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              _buildTaskCard(
                title: 'UI/UX Statistika',
                date: 'Rabu, 22 April 2026',
                onTap: () => Navigator.pushNamed(context, '/ping_detail'),
              ),
              
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTab(String text) {
    bool isActive = _selectedTab == text;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTab = text;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF2F4157) : Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: isActive ? null : Border.all(color: const Color(0xFF2F4157)),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isActive ? const Color(0xFFF4EFEB) : const Color(0xFF2F4157),
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildTaskCard({
    required String title,
    required String date,
    String? badgeText,
    Color? badgeColor,
    Color? badgeTextColor,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 4),
            ),
          ],
        ),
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
                      color: Color(0xFFBE1622),
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            if (badgeText != null)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: badgeColor,
                  borderRadius: BorderRadius.circular(7),
                ),
                child: Text(
                  badgeText,
                  style: TextStyle(
                    color: badgeTextColor,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
