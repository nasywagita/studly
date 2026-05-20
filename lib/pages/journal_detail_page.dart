import 'package:flutter/material.dart';

class JournalDetailPage extends StatefulWidget {
  const JournalDetailPage({super.key});

  @override
  State<JournalDetailPage> createState() => _JournalDetailPageState();
}

class _JournalDetailPageState extends State<JournalDetailPage> {
  int _selectedIndex = 2;
  bool _isEditing = false;

  // Note data — will be overridden by route args
  late Map<String, dynamic> _note;
  bool _initialized = false;

  late TextEditingController _titleCtrl;
  late TextEditingController _contentCtrl;

  // Interactive checklist state
  final List<Map<String, dynamic>> _checklist = [
    {'label': 'Analisis user flow', 'done': true},
    {'label': 'Studi kompetitor', 'done': true},
    {'label': 'Buat wireframe awal', 'done': false},
    {'label': 'Diskusi dengan tim', 'done': false},
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      final args = ModalRoute.of(context)?.settings.arguments;
      if (args != null && args is Map<String, dynamic>) {
        _note = Map<String, dynamic>.from(args);
      } else {
        // Default fallback data
        _note = {
          'title': 'UI/UX Research',
          'date': '2 Mei 2026',
          'description':
              'Need improve dashboard hierarchy and navigasi agar lebih intuitif.',
          'badge': 'Tugas',
          'badgeBgColor': const Color(0xFFD6E5EF),
          'badgeTextColor': const Color(0xFF3B4951),
          'iconBgColor': const Color(0xFFEFF6FF),
          'icon': Icons.task_alt,
          'iconIconColor': const Color(0xFF3B82F6),
        };
      }
      _titleCtrl = TextEditingController(text: _note['title']);
      _contentCtrl = TextEditingController(text: _note['description']);
      _initialized = true;
    }
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _contentCtrl.dispose();
    super.dispose();
  }

  void _saveEdit() {
    setState(() {
      _note['title'] = _titleCtrl.text.trim();
      _note['description'] = _contentCtrl.text.trim();
      _isEditing = false;
    });
    // Pass updated data back to journal_page
    Navigator.pop(context, _note);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Catatan berhasil disimpan!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4EFEB),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF4EFEB),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios,
              color: Color(0xFF2F4157), size: 20),
          onPressed: () => Navigator.pop(context, _note),
        ),
        title: Text(
          _isEditing ? 'Edit Catatan' : 'Catatan',
          style: const TextStyle(
            color: Color(0xFF2F4157),
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
        actions: [
          if (_isEditing)
            TextButton(
              onPressed: _saveEdit,
              child: const Text(
                'Simpan',
                style: TextStyle(
                  color: Color(0xFF2F4157),
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            )
          else
            IconButton(
              icon: const Icon(Icons.more_vert, color: Color(0xFF2F4157)),
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  backgroundColor: const Color(0xFFF4EFEB),
                  shape: const RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(20)),
                  ),
                  builder: (ctx) => SafeArea(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ListTile(
                          leading: const Icon(Icons.edit_outlined,
                              color: Color(0xFF2F4157)),
                          title: const Text('Edit Catatan'),
                          onTap: () {
                            Navigator.pop(ctx);
                            setState(() {
                              _isEditing = true;
                              _titleCtrl.text = _note['title'];
                              _contentCtrl.text = _note['description'];
                            });
                          },
                        ),
                        ListTile(
                          leading: const Icon(Icons.share_outlined,
                              color: Color(0xFF2F4157)),
                          title: const Text('Bagikan'),
                          onTap: () {
                            Navigator.pop(ctx);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text('Berbagi catatan...')),
                            );
                          },
                        ),
                        ListTile(
                          leading: const Icon(Icons.delete_outline,
                              color: Color(0xFFBE1622)),
                          title: const Text('Hapus Catatan',
                              style: TextStyle(color: Color(0xFFBE1622))),
                          onTap: () {
                            Navigator.pop(ctx);
                            Navigator.pop(context, '__deleted__');
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text('Catatan telah dihapus')),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: _isEditing ? _buildEditView() : _buildReadView(),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // ─── READ VIEW ──────────────────────────────────────────────────────────────
  Widget _buildReadView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildBadge(
          _note['badge'] ?? 'Catatan',
          _note['badgeBgColor'] ?? const Color(0xFFD6E5EF),
          _note['badgeTextColor'] ?? const Color(0xFF3B4951),
        ),
        const SizedBox(height: 16),
        Text(
          _note['title'] ?? '',
          style: const TextStyle(
            color: Color(0xFF2F4157),
            fontSize: 28,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            const Icon(Icons.access_time, size: 16, color: Color(0xFF64748B)),
            const SizedBox(width: 6),
            Text(
              _note['date'] ?? '',
              style: const TextStyle(
                color: Color(0xFF64748B),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 16),
            _buildBadge('Baik', const Color(0xFFD9E6DA), const Color(0xFF3E4A41),
                icon: Icons.sentiment_satisfied),
          ],
        ),

        const SizedBox(height: 24),
        const Divider(color: Color(0xFFE2E8F0)),
        const SizedBox(height: 24),

        Text(
          _note['description'] ?? '',
          style: const TextStyle(
            color: Colors.black87,
            fontSize: 16,
            fontWeight: FontWeight.w400,
            height: 1.5,
          ),
        ),

        const SizedBox(height: 32),

        const Text(
          'Referensi',
          style: TextStyle(
            color: Color(0xFF191C21),
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFF1F5F9)),
            boxShadow: [
              BoxShadow(
                color: const Color(0x0C005DA7),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Text(
            'Aplikasi: Notion, Forest, Reflectly, Headspace',
            style: TextStyle(
              color: Color(0xFF2F4157),
              fontSize: 14,
              fontWeight: FontWeight.w500,
              height: 1.5,
            ),
          ),
        ),

        const SizedBox(height: 32),

        const Text(
          'Checklist',
          style: TextStyle(
            color: Color(0xFF191C21),
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        _buildChecklistItem(0),
        const SizedBox(height: 8),
        _buildChecklistItem(1),
        const SizedBox(height: 8),
        _buildChecklistItem(2),
        const SizedBox(height: 8),
        _buildChecklistItem(3),

        const SizedBox(height: 32),

        const Text(
          'Lampiran (2)',
          style: TextStyle(
            color: Color(0xFF191C21),
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        _buildAttachmentItem(
          'dashboard-reference.png',
          '1.2 MB • PNG',
          Icons.image_outlined,
          const Color(0xFFD4E3FF),
          const Color(0xFF005DA7),
        ),
        const SizedBox(height: 12),
        _buildAttachmentItem(
          'user-flow-study.pdf',
          '2.4 MB • PDF',
          Icons.picture_as_pdf_outlined,
          const Color(0xFFFFDAD6),
          const Color(0xFFBA1A1A),
        ),

        const SizedBox(height: 40),
      ],
    );
  }

  // ─── EDIT VIEW ──────────────────────────────────────────────────────────────
  Widget _buildEditView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Judul',
          style: TextStyle(
              color: Color(0xFF577C8E),
              fontSize: 12,
              fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _titleCtrl,
          style: const TextStyle(
            color: Color(0xFF2F4157),
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
          decoration: InputDecoration(
            hintText: 'Judul catatan...',
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Isi Catatan',
          style: TextStyle(
              color: Color(0xFF577C8E),
              fontSize: 12,
              fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _contentCtrl,
          maxLines: 10,
          style: const TextStyle(
            color: Color(0xFF2F4157),
            fontSize: 15,
            height: 1.6,
          ),
          decoration: InputDecoration(
            hintText: 'Tulis isi catatan di sini...',
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => setState(() => _isEditing = false),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: const BorderSide(color: Color(0xFF2F4157)),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                child: const Text('Batal',
                    style: TextStyle(
                        color: Color(0xFF2F4157), fontWeight: FontWeight.w600)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: _saveEdit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2F4157),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                child: const Text('Simpan',
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w600)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 40),
      ],
    );
  }

  // ─── SHARED WIDGETS ─────────────────────────────────────────────────────────
  Widget _buildBadge(String label, Color bgColor, Color textColor,
      {IconData? icon}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: textColor),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              color: textColor,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChecklistItem(int index) {
    final item = _checklist[index];
    final bool isCompleted = item['done'];
    return GestureDetector(
      onTap: () {
        setState(() {
          _checklist[index]['done'] = !isCompleted;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE2E8F0)),
          boxShadow: [
            BoxShadow(
              color: const Color(0x05000000),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: Icon(
                isCompleted
                    ? Icons.check_circle
                    : Icons.radio_button_unchecked,
                key: ValueKey(isCompleted),
                color: isCompleted
                    ? const Color(0xFF4CAF50)
                    : const Color(0xFF94A3B8),
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              item['label'],
              style: TextStyle(
                color: isCompleted
                    ? const Color(0xFF94A3B8)
                    : const Color(0xFF191C21),
                fontSize: 14,
                fontWeight: FontWeight.w500,
                decoration:
                    isCompleted ? TextDecoration.lineThrough : null,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAttachmentItem(String title, String subtitle, IconData icon,
      Color iconBgColor, Color iconColor) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF8FAFC)),
        boxShadow: [
          BoxShadow(
            color: const Color(0x05000000),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor),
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
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Color(0xFF94A3B8),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.download_rounded, color: Color(0xFF94A3B8)),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Mengunduh $title...')),
              );
            },
          ),
        ],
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
