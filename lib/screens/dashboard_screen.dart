import 'package:flutter/material.dart';
import 'me_home_screen.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';
import 'contact_us_screen.dart';
import 'scan_qr_screen.dart';
import 'notification_screen.dart';
import 'complaint_category_screen.dart';
import 'emergency_sos_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage("assets/images/background.jpg"),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.6),
              BlendMode.darken,
            ),
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  const Text(
                    'Smart City\nDashboard',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 25),

                  // SOS Button
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const EmergencySOSScreen())
                      );
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      decoration: BoxDecoration(
                        color: Colors.redAccent,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(color: Colors.red.withOpacity(0.4), blurRadius: 10)
                        ],
                      ),
                      child: Column(
                        children: const [
                          Icon(Icons.emergency, color: Colors.white, size: 40),
                          SizedBox(height: 5),
                          Text(
                            'EMERGENCY SOS',
                            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),

                  // Menu Items
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        _menuItem(context, Icons.home, 'Home',
                            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const MeHomeScreen()))),
                        const Divider(height: 1),
                        _menuItem(context, Icons.report, 'My Complaints',
                            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ComplaintCategoryScreen()))),
                        const Divider(height: 1),
                        _menuItem(context, Icons.qr_code, 'Scan QR',
                            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ScanQRScreen()))),
                        const Divider(height: 1),
                        _menuItem(context, Icons.person, 'Profile',
                            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfileScreen()))),
                        const Divider(height: 1),
                        _menuItem(context, Icons.settings, 'Settings',
                            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingsScreen()))),
                        const Divider(height: 1),
                        _menuItem(context, Icons.phone, 'Contact Us',
                            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ContactUsScreen()))),
                        const Divider(height: 1),
                        _menuItem(context, Icons.notifications, 'Notification',
                            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const NotificationsScreen()))),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _menuItem(BuildContext context, IconData icon, String title, {VoidCallback? onTap}) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: const Color(0xFF1A2980)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
    );
  }
}