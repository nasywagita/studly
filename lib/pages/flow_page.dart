import 'package:flutter/material.dart';

class FlowPage extends StatefulWidget {
  const FlowPage({super.key});

  @override
  State<FlowPage> createState() => _FlowPageState();
}

class _FlowPageState extends State<FlowPage> {
  final int _selectedIndex = 1;
  String _searchQuery = '';
  String _selectedCategory = 'Semua';

  final List<Map<String, dynamic>> _allTasks = [
    {
      'title': 'Audio Video',
      'date': 'Senin, 4 Mei 2026',
      'description': 'Konsep short film untuk project UAS.',
      'category': 'Proyek',
      'priority': 'Sedang',
      'status': 'Belum Dikerjakan',
      'catColor': const Color(0xFFDB7979),
      'priColor': const Color(0xFFFDF2E1),
      'priTextColor': const Color(0xFFE4A774),
    },
    {
      'title': 'APB Prototype',
      'date': 'Kamis, 30 April 2026',
      'description': 'Aplikasi mobile “STUDLY” sebagai solusi manajemen kehidupan mahasiswa berbasis digital.',
      'category': 'Proyek',
      'priority': 'Tinggi',
      'status': 'Dalam Proses',
      'catColor': const Color(0xFFDB7979),
      'priColor': const Color(0xFFF9C2C2),
      'priTextColor': const Color(0xFFBE1622),
    },
    {
      'title': 'Game',
      'date': 'Selasa, 5 Mei 2026',
      'description': 'Mengembangkan game yang sudah dirancang.',
      'category': 'Proyek',
      'priority': 'Tinggi',
      'status': 'Dalam Proses',
      'catColor': const Color(0xFFDB7979),
      'priColor': const Color(0xFFF9C2C2),
      'priTextColor': const Color(0xFFBE1622),
    },
    {
      'title': 'Statistika',
      'date': 'Rabu, 6 Mei 2026',
      'description': 'Progress aplikasi sisehat.',
      'category': 'Tugas',
      'priority': 'Tinggi',
      'status': 'Dalam Proses',
      'catColor': const Color(0xFF577C8E),
      'priColor': const Color(0xFFF9C2C2),
      'priTextColor': const Color(0xFFBE1622),
    },
    {
      'title': 'Game GDD',
      'date': 'Rabu, 17 Maret 2026',
      'description': 'GDD konsep - UTS',
      'category': 'Proyek',
      'priority': 'Tinggi',
      'status': 'Selesai',
      'catColor': const Color(0xFFDB7979),
      'priColor': const Color(0xFFF9C2C2),
      'priTextColor': const Color(0xFFBE1622),
    },
  ];

  List<Map<String, dynamic>> get _filteredTasks {
    return _allTasks.where((task) {
      final matchesSearch = task['title'].toString().toLowerCase().contains(_searchQuery.toLowerCase()) || 
                            task['description'].toString().toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesCategory = _selectedCategory == 'Semua' || task['category'] == _selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();
  }

  List<Widget> _buildTasksForStatus(String status) {
    return _filteredTasks
        .where((task) => task['status'] == status)
        .map((task) => _buildBoardCard(
              title: task['title'],
              date: task['date'],
              description: task['description'],
              badge1: task['category'],
              badge1Color: task['catColor'],
              badge1TextColor: Colors.white,
              badge2: task['priority'],
              badge2Color: task['priColor'],
              badge2TextColor: task['priTextColor'],
              onTap: () { Navigator.pushNamed(context, '/flow_detail'); },
            ))
        .toList();
  }

  void _showCategoryFilter() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFFF4EFEB),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Pilih Kategori',
                  style: TextStyle(color: Color(0xFF2F4157), fontSize: 18, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 16),
                ...['Semua', 'Proyek', 'Tugas', 'Kuis'].map((category) {
                  return ListTile(
                    title: Text(category, style: const TextStyle(color: Color(0xFF2F4157))),
                    trailing: _selectedCategory == category
                        ? const Icon(Icons.check, color: Color(0xFF2F4157))
                        : null,
                    onTap: () {
                      setState(() {
                        _selectedCategory = category;
                      });
                      Navigator.pop(context);
                    },
                  );
                }).toList(),
              ],
            ),
          ),
        );
      },
    );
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
              // Header
              const Text(
                'Studly Flow',
                style: TextStyle(
                  color: Color(0xFF2F4157),
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Kelola tugasmu dengan mudah.',
                style: TextStyle(
                  color: Color(0xFF2F4157),
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Search & Filter Row
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 4,
                            offset: const Offset(0, 4),
                          )
                        ],
                      ),
                      child: TextField(
                        onChanged: (value) {
                          setState(() {
                            _searchQuery = value;
                          });
                        },
                        decoration: const InputDecoration(
                          hintText: 'Cari',
                          hintStyle: TextStyle(
                            color: Color(0xFFA59E9E),
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                          prefixIcon: Icon(Icons.search, color: Color(0xFFA59E9E)),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  GestureDetector(
                    onTap: _showCategoryFilter,
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: _selectedCategory != 'Semua' ? const Color(0xFF36934C) : const Color(0xFF577C8E),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.tune, color: Colors.white, size: 20),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 12),
              if (_selectedCategory != 'Semua' || _searchQuery.isNotEmpty)
                Text(
                  'Menampilkan hasil pencarian...',
                  style: const TextStyle(color: Color(0xFF577C8E), fontSize: 12),
                ),
              
              const SizedBox(height: 20),
              
              // Board Columns
              _buildBoardColumn(
                title: 'Belum Dikerjakan',
                headerColor: const Color(0xFFF8D4D6),
                headerTextColor: const Color(0xFFCE4852),
                bgColor: const Color(0xFFF5E3E4),
                children: _buildTasksForStatus('Belum Dikerjakan'),
              ),
              
              const SizedBox(height: 24),
              
              _buildBoardColumn(
                title: 'Dalam Proses',
                headerColor: const Color(0xFF88AEC7),
                headerTextColor: Colors.white,
                bgColor: const Color(0xFFD6E0E7),
                children: _buildTasksForStatus('Dalam Proses'),
              ),
              
              const SizedBox(height: 24),
              
              _buildBoardColumn(
                title: 'Selesai',
                headerColor: const Color(0xFFF5F9F5),
                headerTextColor: const Color(0xFF36934C),
                bgColor: const Color(0xFFE2EDE2),
                children: _buildTasksForStatus('Selesai'),
              ),
              
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBoardColumn({
    required String title,
    required Color headerColor,
    required Color headerTextColor,
    required Color bgColor,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: headerColor,
              borderRadius: BorderRadius.circular(7),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: headerTextColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  title,
                  style: TextStyle(
                    color: headerTextColor,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ...children.map((child) => Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: child,
              )),
          
          // Tugas Baru button
          GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, '/flow_add_task');
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 2,
                    offset: const Offset(0, 2),
                  )
                ],
              ),
              alignment: Alignment.center,
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add, size: 12, color: Color(0xFF577C8E)),
                  SizedBox(width: 4),
                  Text(
                    'Tugas Baru',
                    style: TextStyle(
                      color: Color(0xFF577C8E),
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBoardCard({
    required String title,
    required String date,
    required String description,
    required String badge1,
    required Color badge1Color,
    required Color badge1TextColor,
    required String badge2,
    required Color badge2Color,
    required Color badge2TextColor,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF2F4157),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            date,
            style: const TextStyle(
              color: Color(0xFF577C8E),
              fontSize: 8,
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
              color: Color(0xFF577C8E),
              fontSize: 9,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildBadge(badge1, badge1Color, badge1TextColor),
              const SizedBox(width: 8),
              _buildBadge(badge2, badge2Color, badge2TextColor),
            ],
          ),
        ],
      ),
    ),
    );
  }

  Widget _buildBadge(String text, Color bgColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(7),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 8,
          fontWeight: FontWeight.w600,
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
          } else if (index == 2) {
            Navigator.pushReplacementNamed(context, '/journal');
          } else if (index == 3) {
            Navigator.pushReplacementNamed(context, '/care');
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
