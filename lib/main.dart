import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'pages/landing_page.dart';
import 'pages/signup_page.dart';
import 'pages/login_page.dart';
import 'pages/home_page.dart';
import 'pages/studly_ping_page.dart';
import 'pages/studly_ping_detail_page.dart';
import 'pages/flow_page.dart';
import 'pages/flow_detail_page.dart';
import 'pages/flow_add_task_page.dart';
import 'pages/journal_page.dart';
import 'pages/journal_detail_page.dart';
import 'pages/care_page.dart';
import 'pages/care_mood_tracker_page.dart';
import 'pages/care_healthy_tips_page.dart';
import 'pages/care_tips_sehat_detail_page.dart';
import 'pages/care_reflection_page.dart';
import 'pages/care_new_reflection_page.dart';
import 'pages/care_self_care_page.dart';
import 'pages/profile_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.interTextTheme(),
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2F4157)),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LandingPage(),
        '/signup': (context) => const SignUpPage(),
        '/login': (context) => const LoginPage(),
        '/home': (context) => const HomePage(),
        '/ping': (context) => const StudlyPingPage(),
        '/ping_detail': (context) => const StudlyPingDetailPage(),
        '/flow': (context) => const FlowPage(),
        '/flow_detail': (context) => const FlowDetailPage(),
        '/flow_add_task': (context) => const FlowAddTaskPage(),
        '/journal': (context) => const JournalPage(),
        '/journal_detail': (context) => const JournalDetailPage(),
        '/care': (context) => const CarePage(),
        '/care_mood_tracker': (context) => const CareMoodTrackerPage(),
        '/care_healthy_tips': (context) => const CareHealthyTipsPage(),
        '/care_healthy_tips_detail': (context) => const CareTipsSehatDetailPage(),
        '/care_reflection': (context) => const CareReflectionPage(),
        '/care_new_reflection': (context) => const CareNewReflectionPage(),
        '/care_self_care': (context) => const CareSelfCarePage(),
        '/profile': (context) => const ProfilePage(),
      },








    );
  }
}
