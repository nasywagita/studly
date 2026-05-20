import 'package:flutter/material.dart';

class AppState {
  AppState._();

  static String userName = '';
  static String userEmail = '';
  static String userProfilePic = 'https://placehold.co/116x116/png';

  // In-memory database: [{"name", "email", "password"}]
  static List<Map<String, String>> registeredUsers = [];

  // Index mood yang dipilih di hari ini (0-4), null = belum dipilih
  static int? selectedMoodIndex;

  static const List<String> moodLabels = [
    'Sangat Capek',
    'Sedih',
    'Biasa Saja',
    'Senang',
    'Semangat',
  ];

  static List<Map<String, dynamic>> sharedReflections = [
    {
      'date': '2 Mei 2026',
      'content': 'Tugas numpuk banget hari ini, rasanya capek tapi harus jalanin.',
      'iconBgColor': const Color(0xFFBEE5FC),
      'icon': Icons.sentiment_neutral,
      'iconColor': const Color(0xFF0369A1),
    },
    {
      'date': '1 Mei 2026',
      'content': 'Lumayan melelahkan, tapi aku bangga bisa selesaikan 1 tugas.',
      'iconBgColor': const Color(0xFFEAE8E4),
      'icon': Icons.sentiment_satisfied,
      'iconColor': const Color(0xFF854D0E),
    },
    {
      'date': '30 April 2026',
      'content': 'Overthinking malam ini cukup mengganggu tidurku.',
      'iconBgColor': const Color(0xFFFFDAD6),
      'icon': Icons.sentiment_dissatisfied,
      'iconColor': const Color(0xFF991B1B),
    },
  ];

  // Untuk mood tracker calendar (Key: date "1", "2", dll. Value: mood index 0-4)
  static Map<String, int> moodHistory = {};
}
