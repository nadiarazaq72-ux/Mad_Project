import 'package:flutter/material.dart';
import 'admin_complaints_list.dart';
import 'admin_analytics_screen.dart';
import 'admin_settings_screen.dart';
import 'admin_reports_screen.dart';
import 'feedback_summary_screen.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF030C1A),
      body: Stack(
        children: [
          Positioned.fill(
            child: Opacity(
              opacity: 0.1,
              child: Image.asset("assets/images/background.jpg", fit: BoxFit.cover),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  const Text("Welcome Admin,", style: TextStyle(color: Colors.white38, fontSize: 14)),
                  const Text("Control Center", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 25),

                  Expanded(
                    child: GridView.count(
                      physics: const BouncingScrollPhysics(),
                      crossAxisCount: 2,
                      crossAxisSpacing: 12, // Spacing kam ki hy
                      mainAxisSpacing: 12,    // Spacing kam ki hy
                      childAspectRatio: 1.1, // Is se boxes thore "flat" aur chote ho jayenge
                      children: [
                        _buildMenuCard(context, "Complaints", Icons.assignment_late_outlined, const Color(0xFF2AB3C6), () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const AdminComplaintsList()));
                        }),

                        _buildMenuCard(context, "Analytics", Icons.bar_chart_rounded, Colors.orangeAccent, () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const AdminAnalyticsScreen()));
                        }),

                        _buildMenuCard(context, "User Feedback", Icons.rate_review_outlined, Colors.greenAccent, () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const FeedbackSummaryScreen()));
                        }),

                        _buildMenuCard(context, "Reports", Icons.file_download_outlined, Colors.pinkAccent, () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const AdminReportsScreen()));
                        }),

                        _buildMenuCard(context, "Settings", Icons.settings_outlined, Colors.purpleAccent, () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const AdminSettingsScreen()));
                        }),
                      ],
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

  Widget _buildMenuCard(BuildContext context, String title, IconData icon, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.white10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 28, color: color), // Icon size thora chota kiya
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.w600, fontSize: 13)),
          ],
        ),
      ),
    );
  }
}