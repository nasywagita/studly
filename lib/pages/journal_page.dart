import 'package:flutter/material.dart';
import 'journal_detail_page.dart';

class JournalPage extends StatefulWidget {
  const JournalPage({super.key});

  @override
  State<JournalPage> createState() => _JournalPageState();
}

class _JournalPageState extends State<JournalPage> {
  final int _selectedIndex = 2;
  String _selectedTab = 'Semua';
  String _sortOrder = 'Terbaru';

  final List<Map<String, dynamic>> _allNotes = [
    {
      'title': 'UI/UX Research',
      'date': '2 Mei 2026',
      'description': 'Need improve dashboard hierarchy and...',
      'badge': 'Tugas',
      'badgeBgColor': const Color(0xFFDBEAFE),
      'badgeTextColor': const Color(0xFF182B3E),
      'iconBgColor': const Color(0xFFEFF6FF),
      'icon': Icons.task_alt,
      'iconIconColor': const Color(0xFF3B82F6),
    },
    {
      'title': 'Ide Aplikasi Baru',
      'date': '1 Mei 2026',
      'description': 'Kepikiran bikin aplikasi yang lebih...',
      'badge': 'Ide',
      'badgeBgColor': const Color(0xFFFEF9C3),
      'badgeTextColor': const Color(0xFFA16207),
      'iconBgColor': const Color(0xFFFEFCE8),
      'icon': Icons.lightbulb_outline,
      'iconIconColor': const Color(0xFFEAB308),
    },
    {
      'title': 'Jurnal Malam Ini',
      'date': '30 April 2026',
      'description': 'Hari ini cukup melelahkan tapi aku...',
      'badge': 'Personal',
      'badgeBgColor': const Color(0xFFDCFCE7),
      'badgeTextColor': const Color(0xFF142D36),
      'iconBgColor': const Color(0xFFF0FDF4),
      'icon': Icons.person_outline,
      'iconIconColor': const Color(0xFF22C55E),
    },
    {
      'title': 'Catatan Statistika',
      'date': '29 April 2026',
      'description': 'Pengenalan data dan perancangan...',
      'badge': 'Kuliah',
      'badgeBgColor': const Color(0xFFF3E8FF),
      'badgeTextColor': const Color(0xFF7E22CE),
      'iconBgColor': const Color(0xFFFAF5FF),
      'icon': Icons.school_outlined,
      'iconIconColor': const Color(0xFFA855F7),
    },
  ];

  List<Map<String, dynamic>> get _filteredNotes {
    List<Map<String, dynamic>> filtered = _selectedTab == 'Semua'
        ? List.from(_allNotes)
        : _allNotes.where((n) => n['badge'] == _selectedTab).toList();

    if (_sortOrder == 'Terlama') {
      filtered = filtered.reversed.toList();
    }
    return filtered;
  }

  final Map<String, int> _folderCounts = {
    'Tugas': 1,
    'Personal': 1,
    'Ide': 1,
    'Kuliah': 1,
  };

  void _showAddNoteDialog() {
    final TextEditingController titleCtrl = TextEditingController();
    final TextEditingController contentCtrl = TextEditingController();
    String selectedCategory = 'Tugas';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFFF4EFEB),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return StatefulBuilder(builder: (ctx, setModalState) {
          return Padding(
            padding: EdgeInsets.only(
              left: 24, right: 24, top: 24,
              bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Catatan Baru',
                        style: TextStyle(
                            color: Color(0xFF2F4157),
                            fontSize: 20,
                            fontWeight: FontWeight.w700)),
                    IconButton(
                      onPressed: () => Navigator.pop(ctx),
                      icon: const Icon(Icons.close, color: Color(0xFF2F4157)),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: titleCtrl,
                  style: const TextStyle(
                      color: Color(0xFF2F4157),
                      fontSize: 18,
                      fontWeight: FontWeight.w600),
                  decoration: InputDecoration(
                    hintText: 'Judul catatan...',
                    hintStyle: TextStyle(color: Colors.grey.shade400),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: contentCtrl,
                  maxLines: 4,
                  style: const TextStyle(color: Color(0xFF2F4157), fontSize: 14),
                  decoration: InputDecoration(
                    hintText: 'Tulis catatanmu di sini...',
                    hintStyle: TextStyle(color: Colors.grey.shade400),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                // Category picker
                Row(
                  children: ['Tugas', 'Personal', 'Ide', 'Kuliah'].map((cat) {
                    final bool isSel = selectedCategory == cat;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: GestureDetector(
                        onTap: () => setModalState(() => selectedCategory = cat),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 6),
                          decoration: BoxDecoration(
                            color: isSel
                                ? const Color(0xFF2F4157)
                                : const Color(0xFFE4E2DE),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(cat,
                              style: TextStyle(
                                color: isSel ? Colors.white : const Color(0xFF1B1C1A),
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              )),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      if (titleCtrl.text.trim().isNotEmpty) {
                        setState(() {
                          // Determine colors based on category
                          final catColors = {
                            'Tugas': {
                              'badgeBg': const Color(0xFFDBEAFE),
                              'badgeText': const Color(0xFF182B3E),
                              'iconBg': const Color(0xFFEFF6FF),
                              'icon': Icons.task_alt,
                              'iconColor': const Color(0xFF3B82F6),
                            },
                            'Personal': {
                              'badgeBg': const Color(0xFFDCFCE7),
                              'badgeText': const Color(0xFF142D36),
                              'iconBg': const Color(0xFFF0FDF4),
                              'icon': Icons.person_outline,
                              'iconColor': const Color(0xFF22C55E),
                            },
                            'Ide': {
                              'badgeBg': const Color(0xFFFEF9C3),
                              'badgeText': const Color(0xFFA16207),
                              'iconBg': const Color(0xFFFEFCE8),
                              'icon': Icons.lightbulb_outline,
                              'iconColor': const Color(0xFFEAB308),
                            },
                            'Kuliah': {
                              'badgeBg': const Color(0xFFF3E8FF),
                              'badgeText': const Color(0xFF7E22CE),
                              'iconBg': const Color(0xFFFAF5FF),
                              'icon': Icons.school_outlined,
                              'iconColor': const Color(0xFFA855F7),
                            },
                          };
                          final c = catColors[selectedCategory]!;
                          _allNotes.insert(0, {
                            'title': titleCtrl.text.trim(),
                            'date': 'Hari ini',
                            'description': contentCtrl.text.trim().isEmpty
                                ? 'Tidak ada deskripsi'
                                : contentCtrl.text.trim(),
                            'badge': selectedCategory,
                            'badgeBgColor': c['badgeBg'],
                            'badgeTextColor': c['badgeText'],
                            'iconBgColor': c['iconBg'],
                            'icon': c['icon'],
                            'iconIconColor': c['iconColor'],
                          });
                          _folderCounts[selectedCategory] =
                              (_folderCounts[selectedCategory] ?? 0) + 1;
                        });
                        Navigator.pop(ctx);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Catatan berhasil disimpan!')),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Judul tidak boleh kosong')),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2F4157),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15)),
                    ),
                    child: const Text('Simpan Catatan',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600)),
                  ),
                ),
              ],
            ),
          );
        });
      },
    );
  }

  void _showFolderNotes(String folderName) {
    setState(() {
      _selectedTab = folderName;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Menampilkan folder: $folderName')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4EFEB),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Studly Journal',
                    style: TextStyle(
                      color: Color(0xFF2F4157),
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Tempat untuk menulis catatan, ide, tugas, dan journaling secara bebas dan personal.',
                    style: TextStyle(
                      color: Color(0xFF2F4157),
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Filter Tabs — interactive
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: ['Semua', 'Tugas', 'Personal', 'Ide', 'Kuliah']
                          .map((tab) => Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: GestureDetector(
                                  onTap: () =>
                                      setState(() => _selectedTab = tab),
                                  child: _buildFilterTab(
                                      tab, _selectedTab == tab),
                                ),
                              ))
                          .toList(),
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Folder Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Folder',
                          style: TextStyle(
                            color: Color(0xFF2F4157),
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          )),
                      GestureDetector(
                        onTap: () => setState(() => _selectedTab = 'Semua'),
                        child: const Text('Lihat semua',
                            style: TextStyle(
                              color: Color(0xFF577C8E),
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            )),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Folder Grid — tappable
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 1.1,
                    children: [
                      _buildFolderCard(
                        title: 'Tugas',
                        count:
                            '${_folderCounts['Tugas'] ?? 0} catatan',
                        iconColor: const Color(0xFFEFF6FF),
                        icon: Icons.task_alt,
                        iconIconColor: const Color(0xFF3B82F6),
                        onTap: () => _showFolderNotes('Tugas'),
                      ),
                      _buildFolderCard(
                        title: 'Personal',
                        count:
                            '${_folderCounts['Personal'] ?? 0} catatan',
                        iconColor: const Color(0xFFF0FDF4),
                        icon: Icons.person_outline,
                        iconIconColor: const Color(0xFF22C55E),
                        onTap: () => _showFolderNotes('Personal'),
                      ),
                      _buildFolderCard(
                        title: 'Ide',
                        count:
                            '${_folderCounts['Ide'] ?? 0} catatan',
                        iconColor: const Color(0xFFFEFCE8),
                        icon: Icons.lightbulb_outline,
                        iconIconColor: const Color(0xFFEAB308),
                        onTap: () => _showFolderNotes('Ide'),
                      ),
                      _buildFolderCard(
                        title: 'Kuliah',
                        count:
                            '${_folderCounts['Kuliah'] ?? 0} catatan',
                        iconColor: const Color(0xFFFAF5FF),
                        icon: Icons.school_outlined,
                        iconIconColor: const Color(0xFFA855F7),
                        onTap: () => _showFolderNotes('Kuliah'),
                      ),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // Catatan Terbaru
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Catatan Terbaru',
                          style: TextStyle(
                            color: Color(0xFF2F4157),
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          )),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _sortOrder =
                                _sortOrder == 'Terbaru' ? 'Terlama' : 'Terbaru';
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF5F3EF),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              Text(
                                _sortOrder,
                                style: const TextStyle(
                                  color: Color(0xFF43474C),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(width: 4),
                              const Icon(Icons.keyboard_arrow_down,
                                  size: 16, color: Color(0xFF43474C)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Note Cards — filtered & sorted
                  if (_filteredNotes.isEmpty)
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 32),
                        child: Column(
                          children: [
                            Icon(Icons.note_outlined,
                                size: 48,
                                color: const Color(0xFF577C8E).withOpacity(0.4)),
                            const SizedBox(height: 12),
                            Text(
                              'Belum ada catatan di folder "$_selectedTab"',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  color: Color(0xFF577C8E), fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    ..._filteredNotes.asMap().entries.map((entry) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _buildNoteCard(
                            title: entry.value['title'],
                            date: entry.value['date'],
                            description: entry.value['description'],
                            badge: entry.value['badge'],
                            badgeBgColor: entry.value['badgeBgColor'],
                            badgeTextColor: entry.value['badgeTextColor'],
                            iconBgColor: entry.value['iconBgColor'],
                            icon: entry.value['icon'],
                            iconIconColor: entry.value['iconIconColor'],
                            noteIndex: entry.key,
                          ),
                        )),

                  const SizedBox(height: 80),
                ],
              ),
            ),

            // FAB
            Positioned(
              right: 24,
              bottom: 24,
              child: GestureDetector(
                onTap: _showAddNoteDialog,
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2F4157),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF182B3E).withOpacity(0.3),
                        blurRadius: 15,
                        offset: const Offset(0, 10),
                      )
                    ],
                  ),
                  child: const Icon(Icons.add, color: Colors.white, size: 28),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildFilterTab(String label, bool isActive) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF182B3E) : const Color(0xFFE4E2DE),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isActive ? Colors.white : const Color(0xFF1B1C1A),
          fontSize: 14,
          fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
        ),
      ),
    );
  }

  Widget _buildFolderCard({
    required String title,
    required String count,
    required Color iconColor,
    required IconData icon,
    required Color iconIconColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF4A90E2).withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: iconColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconIconColor, size: 20),
            ),
            const Spacer(),
            Text(title,
                style: const TextStyle(
                  color: Color(0xFF1B1C1A),
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                )),
            const SizedBox(height: 4),
            Text(count,
                style: const TextStyle(
                  color: Color(0xFF43474C),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildNoteCard({
    required String title,
    required String date,
    required String description,
    required String badge,
    required Color badgeBgColor,
    required Color badgeTextColor,
    required Color iconBgColor,
    required IconData icon,
    required Color iconIconColor,
    required int noteIndex, // index into _filteredNotes → _allNotes
  }) {
    return GestureDetector(
      onTap: () async {
        // Find real index in _allNotes
        final noteData = _filteredNotes[noteIndex];
        final result = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const JournalDetailPage(),
            settings: RouteSettings(arguments: noteData),
          ),
        );
        if (result == '__deleted__') {
          setState(() {
            _allNotes.remove(noteData);
            final cat = noteData['badge'] as String;
            _folderCounts[cat] = (_folderCounts[cat] ?? 1) - 1;
            if ((_folderCounts[cat] ?? 0) < 0) _folderCounts[cat] = 0;
          });
        } else if (result is Map<String, dynamic>) {
          setState(() {
            final idx = _allNotes.indexOf(noteData);
            if (idx != -1) {
              _allNotes[idx]['title'] = result['title'];
              _allNotes[idx]['description'] = result['description'];
            }
          });
        }
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF4A90E2).withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, 4),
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
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconIconColor, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(title,
                            style: const TextStyle(
                              color: Color(0xFF2F4157),
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis),
                      ),
                      Text(date,
                          style: const TextStyle(
                            color: Color(0xFF43474C),
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                          )),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(description,
                      style: const TextStyle(
                        color: Color(0xFF43474C),
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: badgeBgColor,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(badge,
                        style: TextStyle(
                          color: badgeTextColor,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        )),
                  ),
                ],
              ),
            ),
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
            // Stay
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
              icon: _buildNavIcon(Icons.home, 0), label: 'Home'),
          BottomNavigationBarItem(
              icon: _buildNavIcon(Icons.waves, 1), label: 'Flow'),
          BottomNavigationBarItem(
              icon: _buildNavIcon(Icons.book, 2), label: 'Journal'),
          BottomNavigationBarItem(
              icon: _buildNavIcon(Icons.favorite_border, 3), label: 'Care'),
          BottomNavigationBarItem(
              icon: _buildNavIcon(Icons.person_outline, 4), label: 'Profile'),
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
