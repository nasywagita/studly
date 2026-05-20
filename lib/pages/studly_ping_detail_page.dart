import 'package:flutter/material.dart';

class StudlyPingDetailPage extends StatefulWidget {
  const StudlyPingDetailPage({super.key});

  @override
  State<StudlyPingDetailPage> createState() => _StudlyPingDetailPageState();
}

class _StudlyPingDetailPageState extends State<StudlyPingDetailPage> {
  bool _isReminderOn = true;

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
              // Title and Badge
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Expanded(
                    child: Text(
                      'APB Prototype',
                      style: TextStyle(
                        color: Color(0xFF2F4157),
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFDDEE0),
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: const Text(
                      '1 Hari Lagi',
                      style: TextStyle(
                        color: Color(0xFFBE1622),
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              
              // Subtitle Date
              const Text(
                'Besok, 4 Mei 2026',
                style: TextStyle(
                  color: Color(0xFFBE1622),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Details Card
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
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
                    _buildDetailRow(
                      label: 'Tenggat Waktu',
                      child: const Text(
                        'Kamis, 30 April 2026',
                        style: TextStyle(
                          color: Color(0xFF2B4055),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const Divider(color: Color(0xFFF4EFEB), height: 1),
                    _buildDetailRow(
                      label: 'Pengingat',
                      child: Switch(
                        value: _isReminderOn,
                        onChanged: (val) {
                          setState(() {
                            _isReminderOn = val;
                          });
                        },
                        activeColor: Colors.white,
                        activeTrackColor: const Color(0xFF34C759),
                      ),
                    ),
                    const Divider(color: Color(0xFFF4EFEB), height: 1),
                    _buildDetailRow(
                      label: 'Waktu Pengingat',
                      child: const Text(
                        '10.00',
                        style: TextStyle(
                          color: Color(0xFF2B4055),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const Divider(color: Color(0xFFF4EFEB), height: 1),
                    _buildDetailRow(
                      label: 'Kategori',
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFDB7A7A),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text(
                          'Proyek',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const Divider(color: Color(0xFFF4EFEB), height: 1),
                    _buildDetailRow(
                      label: 'Status',
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFF88AEC7),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 6,
                              height: 6,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            const Text(
                              'Dalam Proses',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Ping telah dibalas!')),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2F4157),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: const Text(
                        'Balas Ping',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFDAD6),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Ping telah dihapus')),
                        );
                      },
                      icon: const Icon(Icons.delete_outline, color: Color(0xFFBE1622)),
                      padding: const EdgeInsets.all(16),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow({required String label, required Widget child}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF2B4055),
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
          child,
        ],
      ),
    );
  }
}
