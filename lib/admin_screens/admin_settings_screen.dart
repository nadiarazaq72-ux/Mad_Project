import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../screens/sign_in_screen.dart';

class AdminSettingsScreen extends StatefulWidget {
  const AdminSettingsScreen({super.key});

  @override
  State<AdminSettingsScreen> createState() => _AdminSettingsScreenState();
}

class _AdminSettingsScreenState extends State<AdminSettingsScreen> {

  bool isTwoStep = true;
  bool isBiometric = false;
  bool isNotifications = true;
  bool isAutoArchive = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF030C1A),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Text("SETTINGS", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 2)),
                ],
              ),
              const SizedBox(height: 40),

              _sectionLabel("Security"),
              // 🔹 Ab har switch apni value update karega
              _settingsToggle("Two-Step Verification", Icons.shield_outlined, isTwoStep, (v) {
                setState(() => isTwoStep = v);
              }),
              _settingsToggle("Biometric Access", Icons.fingerprint, isBiometric, (v) {
                setState(() => isBiometric = v);
              }),

              const SizedBox(height: 30),

              _sectionLabel("System"),
              _settingsToggle("Push Notifications", Icons.notifications_none, isNotifications, (v) {
                setState(() => isNotifications = v);
              }),
              _settingsToggle("Auto-Archive Resolved", Icons.archive_outlined, isAutoArchive, (v) {
                setState(() => isAutoArchive = v);
              }),

              const Spacer(),

              // Logout Button
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () async {
                    final confirmed = await showDialog<bool>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: const Text('Logout?'),
                        content: const Text('Log out of admin session?'),
                        actions: [
                          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
                          TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Logout', style: TextStyle(color: Colors.redAccent))),
                        ],
                      ),
                    ) ?? false;
                    if (!confirmed) return;
                    await FirebaseAuth.instance.signOut();
                    if (!mounted) return;
                    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const SignInScreen()), (route) => false);
                  },
                  icon: const Icon(Icons.logout, color: Colors.redAccent),
                  label: const Text("LOGOUT ADMIN SESSION", style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    side: const BorderSide(color: Colors.redAccent),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 5, bottom: 15),
      child: Text(text.toUpperCase(), style: const TextStyle(color: Color(0xFF2AB3C6), fontSize: 12, fontWeight: FontWeight.bold)),
    );
  }

  // 🔹 Widget mein Function (onChanged) add kiya hai
  Widget _settingsToggle(String title, IconData icon, bool currentValue, Function(bool) onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF2AB3C6), size: 22),
        title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 15)),
        trailing: Switch(
          value: currentValue,
          onChanged: onChanged,
          activeColor: const Color(0xFF2AB3C6),
          activeTrackColor: const Color(0xFF2AB3C6).withOpacity(0.2),
        ),
      ),
    );
  }
}