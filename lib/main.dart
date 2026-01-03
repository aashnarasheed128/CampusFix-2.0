import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/home_screen.dart';
import 'screens/complaints_screen.dart';
import 'screens/report_issue_screen.dart';
import 'screens/help_screen.dart';
import 'screens/track_status_screen.dart';
import 'screens/my_complaints_screen.dart';
import 'screens/admin_home_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/edit_profile_screen.dart';
import 'screens/campus_map_screen.dart';
import 'screens/anonymous_report_screen.dart'; // ✅ Correct import

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/home': (context) => const HomeScreen(),
        '/report': (context) => const ReportIssueScreen(),
        '/complaints': (context) => const ComplaintsScreen(),
        '/help': (context) => const HelpScreen(),
        '/track': (context) => const TrackStatusScreen(),
        '/mycomplaints': (context) => const MyComplaintsScreen(),
        '/admin': (context) => const AdminHomeScreen(),
        '/splash': (context) => const SplashScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/editProfile': (context) => const EditProfileScreen(),
        '/campus-map': (context) => const CampusMapScreen(),
        '/anonymous-report': (context) => const AnonymousReportScreen(), // ✅ Route works
      },
    );
  }
}
