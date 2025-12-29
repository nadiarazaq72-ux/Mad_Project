import 'package:flutter/material.dart';
// Zaroori imports taake buttons kaam karein
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:convert';
import '../models/user_profile.dart';
import '../services/user_service.dart';
import 'sign_in_screen.dart';
import 'edit_profile_screen.dart';
import 'change_password_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Typing controllers (In boxes mein aap type kar sakti hain)
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  String? _avatarBase64;
  bool _loadingProfile = true;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final p = await UserService.load();
    if (p != null) {
      _nameController.text = p.name;
      _emailController.text = p.email;
      _phoneController.text = p.phone ?? '';
      _avatarBase64 = p.avatarBase64;
    } else {
      final u = FirebaseAuth.instance.currentUser;
      if (u != null) {
        _emailController.text = u.email ?? '';
      }
    }
    setState(() => _loadingProfile = false);
  }

  Future<void> _pickAvatar() async {
    final XFile? file = await ImagePicker().pickImage(source: ImageSource.gallery, maxWidth: 800, maxHeight: 800);
    if (file == null) return;
    final bytes = await file.readAsBytes();
    _avatarBase64 = base64Encode(bytes);
    setState(() {});
  }

  Future<void> _saveProfile() async {
    final email = _emailController.text.trim();
    if (email.isEmpty) return;
    final profile = UserProfile(
      email: email,
      name: _nameController.text.trim(),
      phone: _phoneController.text.trim().isEmpty ? null : _phoneController.text.trim(),
      avatarBase64: _avatarBase64,
    );
    await UserService.save(profile);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profile saved locally')));
  }

  @override
  Widget build(BuildContext context) {
    if (_loadingProfile) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      backgroundColor: const Color(0xFF030C1A),
      body: Stack(
        children: [
          // 1. Background Building Image
          Container(
            width: double.infinity,
            height: double.infinity,
              decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/background.jpg"),
                fit: BoxFit.cover,
                opacity: 0.35,
              ),
            ),
          ),

          // 2. Main Content
          SafeArea(
            child: Column(
              children: [
                // Header (Back Arrow + Title)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Text(
                        "My Profile",
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        const SizedBox(height: 20),

                        // 3. Profile Image (Aapki Image)
                        Center(
                          child: GestureDetector(
                            onTap: _pickAvatar,
                            child: Container(
                              padding: const EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white.withOpacity(0.5), width: 2),
                              ),
                              child: CircleAvatar(
                                radius: 55,
                                backgroundColor: Colors.white10,
                                backgroundImage: _avatarBase64 != null
                                    ? MemoryImage(base64Decode(_avatarBase64!)) as ImageProvider
                                    : const AssetImage("assets/icons/Ellipse 1.png"),
                                child: _avatarBase64 == null ? const Icon(Icons.camera_alt, color: Colors.white70) : null,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 35),

                        // --- Data Typing Boxes (Click to Type) ---
                        _typingBox(Icons.person_outline, "Full Name", "Enter your name...", _nameController),
                        _typingBox(Icons.email_outlined, "Email", "Enter your email...", _emailController),
                        _typingBox(Icons.phone_android, "Phone", "Enter phone number...", _phoneController),
                        _typingBox(Icons.location_on_outlined, "Location", "Enter location...", _locationController),

                        const SizedBox(height: 10),
                        const Divider(color: Colors.white12, thickness: 1),
                        const SizedBox(height: 10),

                        // --- Action Buttons (Exactly what you asked) ---

                        _actionBox(Icons.edit_note, "Edit Profile", const Color(0xFF2AB3C6), () async {
                          await Navigator.push(context, MaterialPageRoute(builder: (context) => const EditProfileScreen()));
                          await _loadProfile();
                        }),

                        _actionBox(Icons.lock_reset, "Change Password", Colors.orangeAccent, () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const ChangePasswordScreen()));
                        }),

                        _actionBox(Icons.logout, "Logout", Colors.redAccent, () async {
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

                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _saveProfile,
                            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2AB3C6), padding: const EdgeInsets.symmetric(vertical: 14)),
                            child: const Text('Save Profile', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          ),
                        ),
                        const SizedBox(height: 30),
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

  // Typing Rectangle Widget
  Widget _typingBox(IconData icon, String label, String hint, TextEditingController controller) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF2AB3C6), size: 22),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(color: Colors.white38, fontSize: 10)),
                TextField(
                  controller: controller,
                  style: const TextStyle(color: Colors.white, fontSize: 15),
                  decoration: InputDecoration(
                    hintText: hint,
                    hintStyle: const TextStyle(color: Colors.white24, fontSize: 14),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(vertical: 5),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Action Buttons Rectangle Widget
  Widget _actionBox(IconData icon, String title, Color color, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: color, size: 22),
        title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
        trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white12, size: 12),
      ),
    );
  }
}