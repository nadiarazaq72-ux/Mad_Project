import 'package:flutter/material.dart';
import 'status_update_screen.dart';

class ComplaintsStatusScreen extends StatelessWidget {
  const ComplaintsStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF030C1A),
      body: Stack(
        children: [
          // Background Decor
          Positioned.fill(
            child: Opacity(
              opacity: 0.1,
              child: Image.asset(
                "assets/images/background.jpg",
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Main Content
          SafeArea(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                const SizedBox(height: 10),
                // Header
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Text(
                      'Submission Status',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ],
                ),

                const SizedBox(height: 50),

                // Success Icon
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2AB3C6).withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.check_circle_rounded, color: Color(0xFF2AB3C6), size: 80),
                  ),
                ),

                const SizedBox(height: 25),

                const Text(
                  "Complaint Submitted Successfully!",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                const SizedBox(height: 10),
                const Center(
                  child: Text(
                    "Our team will review it shortly.",
                    style: TextStyle(color: Colors.white38, fontSize: 14),
                  ),
                ),

                const SizedBox(height: 40),

                // Summary Card (Map ki jagah - Safer & Cleaner)
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white10),
                  ),
                  child: Column(
                    children: [
                      _buildInfoRow(Icons.confirmation_number_outlined, "Ticket ID", "#SC-1024"),
                      const Divider(color: Colors.white10, height: 30),
                      _buildInfoRow(Icons.access_time_rounded, "Expected time", "24-48 Hours"),
                    ],
                  ),
                ),

                const SizedBox(height: 50),

                // Buttons
                _buildActionButton(
                  context,
                  "VIEW LIVE STATUS",
                  isGradient: true,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const StatusUpdateScreen())),
                ),
                const SizedBox(height: 15),
                _buildActionButton(
                  context,
                  "BACK TO HOME",
                  isGradient: false,
                  onTap: () => Navigator.pop(context),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String title, String value) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF2AB3C6), size: 20),
        const SizedBox(width: 15),
        Text(title, style: const TextStyle(color: Colors.white70, fontSize: 14)),
        const Spacer(),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildActionButton(BuildContext context, String title, {required bool isGradient, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 52,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: isGradient
              ? const LinearGradient(colors: [Color(0xFF2AB3C6), Color(0xFF11A6CF)])
              : null,
          color: isGradient ? null : Colors.white.withOpacity(0.05),
          border: isGradient ? null : Border.all(color: Colors.white10),
        ),
        child: Text(
          title,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
        ),
      ),
    );
  }
}