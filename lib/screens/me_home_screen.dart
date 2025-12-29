import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_profile.dart';
import '../services/user_service.dart';
import 'complaint_category_screen.dart';
import 'profile_screen.dart';
import 'my_complaints_screen.dart';
import 'dashboard_screen.dart';
import 'resolved_cases_screen.dart';
import 'activity_stats_screen.dart';

import '../admin_screens/admin_complaints_status.dart';

class MeHomeScreen extends StatefulWidget {
  const MeHomeScreen({super.key});

  @override
  State<MeHomeScreen> createState() => _MeHomeScreenState();
}

class _MeHomeScreenState extends State<MeHomeScreen> {
  UserProfile? _profile;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final p = await UserService.load();
    if (p != null) {
      setState(() => _profile = p);
      return;
    }
    final u = FirebaseAuth.instance.currentUser;
    if (u != null) {
      setState(() => _profile = UserProfile(email: u.email ?? '', name: u.displayName ?? u.email ?? 'User'));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF030C1A),
      body: Stack(
        children: [
          // 1. Background Image
          Positioned.fill(
            child: Opacity(
              opacity: 0.15,
              child: Image.asset(
                "assets/images/background.jpg",
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 2. Main Content
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: Row(
                    children: [
                      IconButton(
                          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (context) => const DashboardScreen()),
                            );
                          }
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'My Workspace',
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _profile?.name ?? 'Welcome',
                              style: const TextStyle(fontSize: 14, color: Colors.white70),
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen())),
                        child: CircleAvatar(
                          radius: 20,
                          backgroundColor: Colors.white10,
                          backgroundImage: _profile?.avatarBase64 != null ? MemoryImage(base64Decode(_profile!.avatarBase64!)) as ImageProvider : const AssetImage('assets/icons/Ellipse 1.png'),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // --- Scrollable Menu Container ---
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(20, 30, 20, 0), // Bottom padding removed for scroll
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.05),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(40),
                        topRight: Radius.circular(40),
                      ),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(left: 5, bottom: 20),
                            child: Text(
                              "Quick Actions",
                              style: TextStyle(color: Color(0xFF2AB3C6), fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1.1),
                            ),
                          ),

                          // 1. File a Complaint
                          _menuButton(
                            icon: Icons.add_circle_outline,
                            title: 'File New Complaint',
                            subtitle: 'Register a new city issue',
                            color: const Color(0xFF2AB3C6),
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const ComplaintCategoryScreen()));
                            },
                          ),

                          // 1b. My Complaints (local list)
                          _menuButton(
                            icon: Icons.list_alt,
                            title: 'My Complaints',
                            subtitle: 'View your submitted reports',
                            color: const Color(0xFF4FC3F7),
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const MyComplaintsScreen()));
                            },
                          ),

                          // 2. Pending Tasks (Yahan AdminComplaintsStatusScreen call hoga)
                          _menuButton(
                            icon: Icons.pending_actions,
                            title: 'Pending Complaints',
                            subtitle: 'Track issues in progress',
                            color: Colors.orangeAccent,
                            onTap: () {
                              // 🔹 FIXED: Class name changed to AdminComplaintsStatusScreen
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const AdminComplaintsStatusScreen()));
                            },
                          ),

                          // 3. Resolved Cases
                          _menuButton(
                            icon: Icons.check_circle_outline,
                            title: 'Resolved Cases',
                            subtitle: 'History of fixed issues',
                            color: Colors.greenAccent,
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const ResolvedCasesScreen()));
                            },
                          ),

                          // 4. Activity Stats
                          _menuButton(
                            icon: Icons.bar_chart,
                            title: 'My Activity',
                            subtitle: 'See your contribution stats',
                            color: Colors.purpleAccent,
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const ActivityStatsScreen()));
                            },
                          ),
                          const SizedBox(height: 30), // Bottom extra space for smooth scroll
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- Reusable Menu Button UI ---
  Widget _menuButton({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.03),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: Colors.white.withOpacity(0.08)),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(icon, color: color, size: 26),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 5),
                    Text(subtitle, style: const TextStyle(color: Colors.white38, fontSize: 12)),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, color: Colors.white.withOpacity(0.2), size: 14),
            ],
          ),
        ),
      ),
    );
  }
}