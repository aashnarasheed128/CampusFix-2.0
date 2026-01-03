import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'my_complaints_screen.dart';
import 'track_status_screen.dart';
import 'help_screen.dart';
import 'campus_map_screen.dart';
import 'anonymous_report_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F8),

      /// 🔵 APP BAR
      appBar: AppBar(
        backgroundColor: Colors.blue.shade700,
        title: const Text("CampusFix"),
        centerTitle: true,
        actions: [
          /// 👤 PROFILE
          IconButton(
            icon: const Icon(Icons.person_outline),
            tooltip: "Profile",
            onPressed: () {
              Navigator.pushNamed(context, '/profile');
            },
          ),

          /// 🚪 LOGOUT
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: "Logout",
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/',
                (_) => false,
              );
            },
          ),
        ],
      ),

      /// 🔵 BODY
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Welcome 👋",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              user?.email ?? "",
              style: const TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 30),

            /// 🔹 ROW 1
            Row(
              children: [
                Expanded(
                  child: featureCard(
                    icon: Icons.report_problem,
                    title: "Report Issue",
                    onTap: () {
                      Navigator.pushNamed(context, '/report');
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: featureCard(
                    icon: Icons.track_changes,
                    title: "Track Status",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const TrackStatusScreen(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            /// 🔹 ROW 2
            Row(
              children: [
                Expanded(
                  child: featureCard(
                    icon: Icons.history,
                    title: "My Complaints",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const MyComplaintsScreen(),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: featureCard(
                    icon: Icons.help_outline,
                    title: "Help Desk",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const HelpScreen(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            /// 🔹 ROW 3 (NEW 🔥)
            Row(
              children: [
                Expanded(
                  child: featureCard(
                    icon: Icons.map,
                    title: "Campus Map",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const CampusMapScreen(),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: featureCard(
                    icon: Icons.visibility_off, // 🕶️ Anonymous icon
                    title: "Anonymous Report",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AnonymousReportScreen(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// 🌟 PREMIUM GRADIENT FEATURE CARD
  static Widget featureCard({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        height: 130,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.blue.shade600,
              Colors.blue.shade800,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.blue.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 38, color: Colors.white),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
