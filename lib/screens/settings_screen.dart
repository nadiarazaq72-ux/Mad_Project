import 'package:flutter/material.dart';
import 'profile_screen.dart';
import 'sign_in_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'edit_profile_screen.dart';
import 'change_password_screen.dart';
import 'about_app_screen.dart';
import 'help_faq_screen.dart';
import 'feedback_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notificationOn = true;
  bool darkModeOn = true;
  String selectedLanguage = "English";

  final List<String> languages = [
    "English", "Urdu", "Punjabi", "Sindhi", "Hindi", "Turkish", "Arabic", "Pashto", "French"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF030C1A),
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
              decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/background.jpg"),
                fit: BoxFit.cover,
                opacity: 0.2, // Thora opacity kam kiya hai taake text saaf dikhe
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Text("Settings", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        _section("Account"),
                        _tile(Icons.person_outline, "View Profile", onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfileScreen()))),
                        _tile(Icons.edit_outlined, "Edit Profile", onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const EditProfileScreen()))),

                        _section("Preference"),
                        _switchTile(Icons.notifications_none, "Notification", notificationOn, (v) => setState(() => notificationOn = v)),
                        _switchTile(Icons.dark_mode_outlined, "Dark mode", darkModeOn, (v) => setState(() => darkModeOn = v)),
                        _tile(Icons.language, "Language", trailingText: selectedLanguage, onTap: _showLanguagePicker),
                        _tile(Icons.delete_sweep_outlined, "Clear Cache", onTap: () => _showSnackBar("Cache cleared!")),

                        _section("Security"),
                        _tile(Icons.lock_reset, "Change Password", onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ChangePasswordScreen()))),
                        _tile(Icons.logout, "Logout", isLogout: true, onTap: () async {
                          final confirmed = await showDialog<bool>(
                            context: context,
                            builder: (ctx) => AlertDialog(
                              title: const Text('Logout?'),
                              content: const Text('Are you sure you want to logout?'),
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
                        }),
                        _tile(Icons.person_remove_outlined, "Delete Account", isLogout: true, onTap: _showDeleteDialog),

                        _section("Support & Feedback"), // <--- Section name thora update kiya hai
                        _tile(Icons.help_outline, "Help & Support", onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const HelpFaqScreen()))),

                        // ✅ YE RHA FEEDBACK KA OPTION
                        _tile(Icons.rate_review_outlined, "Give Feedback", onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const FeedbackScreen()));
                        }),

                        _tile(Icons.info_outline, "About the App", onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AboutAppScreen()))),
                        _tile(Icons.privacy_tip_outlined, "Privacy & Terms", onTap: () => _showLegalDialog("Privacy & Terms", "Your data is secured with Smart City encryption.")),

                        const SizedBox(height: 30),
                        const Text("Version 1.0.0", style: TextStyle(color: Colors.white24, fontSize: 12)),
                        const SizedBox(height: 20),
                      ],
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

  // --- Baki functions (Language Picker, Dialogs, tiles) wahi rahenge jo aapke paas hain ---
  void _showLanguagePicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF030C1A),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: languages.length,
          itemBuilder: (context, i) => ListTile(
            title: Text(languages[i], style: const TextStyle(color: Colors.white)),
            onTap: () {
              setState(() => selectedLanguage = languages[i]);
              Navigator.pop(context);
            },
            trailing: selectedLanguage == languages[i] ? const Icon(Icons.check, color: Color(0xFF2AB3C6)) : null,
          ),
        ),
      ),
    );
  }

  void _showLegalDialog(String title, String content) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF030C1A),
        title: Text(title, style: const TextStyle(color: Color(0xFF2AB3C6))),
        content: Text(content, style: const TextStyle(color: Colors.white70)),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text("OK", style: TextStyle(color: Colors.white38)))],
      ),
    );
  }

  void _showDeleteDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF030C1A),
        title: const Text("Delete Account?", style: TextStyle(color: Colors.white)),
        content: const Text("Are you sure?", style: TextStyle(color: Colors.white70)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Delete", style: TextStyle(color: Colors.redAccent))),
        ],
      ),
    );
  }

  Widget _section(String title) => Padding(
    padding: const EdgeInsets.only(top: 20, bottom: 10),
    child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2AB3C6), fontSize: 13)),
  );

  Widget _tile(IconData icon, String title, {bool isLogout = false, String? trailingText, VoidCallback? onTap}) => Container(
    margin: const EdgeInsets.only(bottom: 12),
    decoration: BoxDecoration(color: Colors.white.withOpacity(0.08), borderRadius: BorderRadius.circular(15)),
    child: ListTile(
      onTap: onTap,
      leading: Icon(icon, color: isLogout ? Colors.redAccent : Colors.white70, size: 20),
      title: Text(title, style: TextStyle(color: isLogout ? Colors.redAccent : Colors.white, fontSize: 15)),
      trailing: trailingText != null ? Text(trailingText, style: const TextStyle(color: Color(0xFF2AB3C6), fontWeight: FontWeight.bold)) : const Icon(Icons.arrow_forward_ios, size: 12, color: Colors.white24),
    ),
  );

  Widget _switchTile(IconData icon, String title, bool value, Function(bool) onChanged) => Container(
    margin: const EdgeInsets.only(bottom: 12),
    decoration: BoxDecoration(color: Colors.white.withOpacity(0.08), borderRadius: BorderRadius.circular(15)),
    child: ListTile(
      leading: Icon(icon, color: Colors.white70, size: 20),
      title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 15)),
      trailing: Switch(value: value, activeColor: const Color(0xFF2AB3C6), onChanged: onChanged),
    ),
  );

  void _showSnackBar(String msg) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
}